# Shaders

A shader is a program for the graphics processor. In Slarp it is an ordinary function, in the same file and with the same types as the rest of your
program. The compiler makes the code for the graphics processor of it, and also compiles it for the processor of the computer. So a test can call it.

This page uses [modules](../modules/README.md): `gpu/device.slarp` has everything on it.

```clojure
(include "std.slarp")
(include "gpu/device.slarp")
(use Gpu)

(deftype Frame [time Float32 wind Vec3])

; An ordinary function: the program, a test and a shader can all call it.
(sig wind-at (Fn [Frame Vec3] Vec3))
(defn wind-at [frame at] (* (sin (+ (.time frame) (.x at))) (.wind frame)))

(defkernel bend-plants! [64 1 1] [frame (Ptr Frame) plants (Ptr Vec3) count Int strength Float32]
  (let [i (id-x)]
    (when (< i count)
      (let [plant (Pointer.get plants i)]
        (Pointer.set! plants i (+ plant (* strength (wind-at (Pointer.get frame 0) plant))))))))

(defn main []
  (let [device (Gpu.open) frame (memory! device Frame 1) plants (memory! device Vec3 1000)]
    (do (Pointer.set! (.here &frame) 0 (Frame.init 0f32 (vec3 1f32 0f32 0.5f32)))
        (for [i 0 1000] (Pointer.set! (.here &plants) i (vec3 (cast Float32 i) 0f32 0f32)))
        (start! device)
        (dispatch! device bend-plants! [16 1 1] (.there &frame) (.there &plants) 1000 2f32)
        (finish! device)
        (print-int (cast Int (* 100f32 (.x (Pointer.get (.here &plants) 1)))))
        (println "")
        0)))
```

```text
268
```

1. `defkernel` makes a compute shader. `[64 1 1]` is the size of a group, and then come the arguments with their types.
2. `Gpu.open` finds the graphics processor. If there is none that Slarp can use, the shaders run on the processor of the computer, which is slow.
3. `memory!` gives memory that both sides can use. It has two addresses: `.here` for your program and `.there` for a shader.
4. `dispatch!` starts 16 groups of 64 calls. It checks the arguments by their types, as a call does.
5. `finish!` waits until everything since `start!` is done.

[Vectors, lanes or a shader](concurrency.md#vectors-lanes-or-a-shader) helps you choose between the three, with measurements.

[`examples/path-tracer.slarp`](../examples/path-tracer.slarp) is a longer program, that makes a picture on the graphics processor or without it.

The modules are trusted code: nothing checks where a pointer in a shader points. [Safe code](safe-code.md) cannot define or start a shader.
It can use the vectors and [the functions of numbers](#numbers). To let a plugin do more, [offer](safe-code.md#what-it-can-call) a function that starts the shader for it.

## Where it runs

| System | Through | Needs |
| --- | --- | --- |
| macOS | Metal | macOS 13 or later |
| Linux, Windows | Vulkan | A driver with Vulkan 1.3, and `libvulkan.so.1` or `vulkan-1.dll` |
| A Raspberry Pi 4 | | [Only the code for the chip](#raspberry-pi-4) |
| All others, and a computer without such a driver | | Nothing: the shaders run on one processor of the computer. [SlarpOS](os.md) and a program for `pi4` cannot include `device.slarp` |

Your program does not need a compiler or a file for its shaders. Their code is in the program, and `slarp com --target` works for shaders too.
`(device-name device)` says what was found, and `(is-cpu device)` whether that is only the processor. `(open-cpu)` takes the processor in any case.

`slarp com x.slarp --gpu FORMAT` makes shaders of another kind than the target uses. `slarp shaders x.slarp -o FOLDER` writes only their code, so
that another program can load it. See [Commands](commands.md#shaders).

## What a shader can do

It can use numbers, structs, sum types and `match`, `let`, `if`, `while` and `for`, generic functions, macros and modules, and call any function that also
does only these things. Not all of Slarp fits in a shader:

| Not in a shader | Instead |
| --- | --- |
| Arrays, text, and anything else that owns memory | `(Ptr T)` to memory of the device |
| A function as a value, also `fn` | Call a function by its name, or write a macro |
| A function that calls itself | A loop |
| `Float64` and [vectors of 16 bytes](vectors.md) | `Float32`, `Vec4` |
| C functions, `asm` | [The functions of `Gpu`](#numbers) |
| A global that something changes | An argument. A `def` of a number that nothing changes is fine |

The compiler refuses these, also deep inside a function that the shader calls. The error then names the way there:

```clojure
(include "std.slarp")
(include "gpu/device.slarp")
(use Gpu)
(def steps 0)
(defn count-step [x] (do (set! steps (+ steps 1)) x))
(defkernel start [64 1 1] [xs (Ptr Int)] (Pointer.set! xs (id-x) (count-step 1)))
(defn main [] (do (start.kernel) 0))
```

```text
x.slarp:5: error: a shader cannot read a global that something changes: steps, in count-step from x.slarp:6, in start from x.slarp:6, in start.entry from x.slarp:6
```

All messages are in [Errors](errors.md#shaders).

An `Int` has 64 bits in a shader too, and gives the same results. An `Int32` or `UInt32` is quicker, most of all on a Raspberry Pi.

## Vectors and matrices

[`vec.slarp`](../modules/vec.slarp) has `Vec2`, `Vec3` and `Vec4`, made with `vec2`, `vec3` and `vec4`, and `Mat3` and `Mat4`. They are ordinary structs of
`Float32`, one number after the other: a `Vec3` takes 12 bytes, in your program and in the shader.

```clojure
(include "std.slarp")
(include "vec.slarp")

(defn main []
  (let [a (vec3 1f32 2f32 3f32) turn (Mat4.turn (vec3 0f32 0f32 1f32) 1.5707964f32)]
    (do (println-show (+ a (* 2f32 a)))
        (println-show (.zyx a))
        (println-show (Vec3.dot a (vec3 1f32 0f32 1f32)))
        (println-show (.y (* turn (vec4 1f32 0f32 0f32 1f32))))
        0)))
```

```text
(Vec3 3.0 6.0 9.0)
(Vec3 3.0 2.0 1.0)
4.0
1.0
```

| What | How |
| --- | --- |
| Operators | `+`, `-`, `*` and `/` of two vectors, and of a vector and a `Float32` in either order. `*` of two matrices, and of a matrix and a vector |
| Fields | `(.x v)`, and two to four together, as in `(.xz v)` or `(.rgb v)` |
| For each type | `dot`, `length`, `distance`, `normalize`, `mix`, `reflect`, `min`, `max`, `clamp`, `abs`, `floor`, `fract`, `splat` |
| `Vec3` | `cross`, `refract`, and `(Vec3.with v 1f32)` for a `Vec4` |
| `Mat4` | `identity`, `move`, `scale`, `turn`, `look-at`, `perspective`, `inverse`, `transpose` |

A matrix has its columns one after the other. `Mat4.perspective` gives the depth 1 to what is near and 0 to what is infinitely far: that is what
[the picture for the depth](#triangles) expects.

Your own types can have [operators](data-types.md#operators) in the same way, and those of [Raylib](raylib-api.md), [Jolt](jolt.md#operators) and [Filament](filament.md#find-a-call) have them.

## Numbers

These functions of `Gpu` are one or a few instructions in a shader, and also work outside one:

| What | Functions |
| --- | --- |
| Round | `floor` `ceil` `round` `trunc` `fract` |
| Compare | `min` `max` `clamp` `saturate` `abs` `sign` `step` `smoothstep` `mix` `wrap` |
| Powers | `sqrt` `inverse-sqrt` `pow` `exp` `exp2` `log` `log2` |
| Angles | `sin` `cos` `tan` `asin` `acos` `atan` `atan2` |
| Bits | `count-bits` `reverse-bits` `to-half` `of-half` |
| Other | `(fma a b c)`: `a * b + c`, rounded once. A Raspberry Pi 4 has no such instruction and rounds twice |
| | `(precise x)`: `x`, with each step that leads to it in this shader [rounded by itself](#rounding) |

## Groups

A dispatch has groups, and a group has members. Each member is one call of the shader, and all of them can run at once. A group has at most 1024 members.

| Function | Gives |
| --- | --- |
| `id-x` `id-y` `id-z` | Which member this is, of all in the dispatch |
| `group-x` `group-y` `group-z`, `groups-x` ... | Which group this is, and how many there are |
| `in-group-x` ..., `index-in-group` | Which member of its group this is, and that as one number |
| `(barrier!)` | Waits until all members of the group are here. What they wrote before it, all can read after it |
| `(atomic-add! p n)` | Adds to a `UInt32` in memory in one step, and gives what it was |
| `atomic-least!` `atomic-most!` `atomic-and!` `atomic-or!` `atomic-xor!` `atomic-exchange!` `atomic-compare!` | The same for other operations. `atomic-min!` and `atomic-max!` are for an `Int32` |

The [atomics of `Pointer`](memory.md#atomics) are for the processor, and a shader cannot use them.

A `static` is memory of the group in a shader: each group has its own. At the start anything can be in it, also what another group left, so write it before
you read it.

```clojure
(include "std.slarp")
(include "gpu/device.slarp")
(use Gpu)

(def seen (static Int 4))

; Each member writes the sum of what its group has.
(defkernel sums! [4 1 1] [in (Ptr Int) out (Ptr Int)]
  (let [sum 0]
    (do (Pointer.set! seen (in-group-x) (Pointer.get in (id-x)))
        (barrier!)
        (for [i 0 4] (set! sum (+ sum (Pointer.get seen i))))
        (Pointer.set! out (id-x) sum))))

(defn main []
  (let [device (Gpu.open) in (memory! device Int 8) out (memory! device Int 8)]
    (do (for [i 0 8] (Pointer.set! (.here &in) i i))
        (start! device)
        (dispatch! device sums! [2 1 1] (.there &in) (.there &out))
        (finish! device)
        (println-show &(Array.append-raw [] (.here &out) 8))
        0)))
```

```text
[6 6 6 6 22 22 22 22]
```

### Memory of one call

With `(on-gpu name "own")`, each call of a shader has a `static` for itself, also in a vertex or fragment shader. That is the place for a small list, such as the
stack of a walk through a tree:

```clojure
(include "std.slarp")
(include "gpu/device.slarp")
(use Gpu)

(def stack (static Int32 32))
(on-gpu stack "own")

; Halve what is even, and make 3n + 1 of what is odd, until it is 1. What is halfway? Each call keeps its own way.
(defkernel climb! [4 1 1] [out (Ptr Int32)]
  (let [n (cast Int32 (+ 1 (id-x))) depth 0i32]
    (do (while (and (> n 1i32) (< depth 32i32))
          (do (Pointer.set! stack (cast Int depth) n) (set! depth (+ depth 1i32))
              (set! n (if (= (bit-and n 1i32) 0i32) (/ n 2i32) (+ 1i32 (* 3i32 n))))))
        (Pointer.set! out (id-x) (if (= depth 0i32) 0i32 (Pointer.get stack (cast Int (/ depth 2i32))))))))

(defn main []
  (let [device (Gpu.open) out (memory! device Int32 8)]
    (do (start! device) (dispatch! device climb! [2 1 1] (.there &out)) (finish! device)
        (println-show &(Array.append-raw [] (.here &out) 8))
        0)))
```

```text
[0 2 16 2 8 16 40 4]
```

- As with other `static`s, anything can be in it at the start.
- Keep it small. A graphics processor has little fast memory for each call, and what does not fit there goes to ordinary memory.
- [On the processor](#test-a-shader) all calls of a group share it. So do not read something after a `(barrier!)` that you put there before it.

### Read four numbers at once

`(load-four p)` gives the four `UInt32`s at `p` as a `Whole4`, with the fields `x`, `y`, `z` and `w`. The address has to be a multiple of 16. A graphics processor then goes to memory once, where four times
`Pointer.get` can be four times. `(Float32.of-bits (cast Int (.x w)))` makes a `Float32` of one. It helps most in a shader that reads from places far
apart, such as a search through a tree.

### More than one dispatch

Dispatches between `start!` and `finish!` can overlap. Put `(wait! device)` between two of them if the second one reads what the first one wrote.

## Textures

| Function | What |
| --- | --- |
| `(new-picture device bytes 512 512 1 1)` | A picture of 512 by 512, with a depth of 1 and one level. A pixel has four numbers: of a byte each (`bytes`, from 0 to 1), of 16 bits (`halves`) or a `Float32` (`floats`). With `wholes` it has four `UInt32`s, one level and a depth of 1, and you can [draw](#triangles) in it but not smooth it |
| `(new-sampler device true true)` | How a texture is read: smooth, and repeating after its edge |
| `(fill-picture! device picture 0 memory)`, `read-picture!` | Copies level 0 from memory, and back. Not between `start!` and `finish!` |

Give a shader `(.texture picture)` as a `Texture`, to read, or `(.image picture)` as an `Image`, to read and write by pixel. With a depth above 1 these
are `.volume` and `.volume-image`. In the shader:

| Function | What |
| --- | --- |
| `(sample t s at)` | The colour at a place from 0 to 1. Only in a fragment shader, which picks the level itself |
| `(sample-level t s at level)`, `(sample-slopes t s at dx dy)` | The same in any shader |
| `(texel t x y level)`, `(texture-size t level)` | One pixel, and how large it is |
| `(texel-whole t x y level)` | One pixel of a picture of `wholes`, as a `Whole4`. The shader takes that picture as a `WholeTexture`: give it `(.whole-texture picture)` |
| `(load image x y)`, `(store! image x y colour)` | One pixel of an image |
| `(sample-volume t s at level)`, `volume-texel`, `load-volume`, `store-volume!` | The same with a depth |

A shader can also get a `Texture` from memory, so a struct in memory can say which textures an object has.

## Triangles

`defvertex` makes the shader that puts each corner in its place, and `deffragment` the one that gives each pixel its colour. What goes from one to the other
is a struct that you define. Its first field is a `Vec4` for the place: x and y from -1 to 1 with y up, the depth, and what these are divided by.

```clojure
(include "std.slarp")
(include "gpu/device.slarp")
(use Gpu)

(deftype Corner [place Vec4 across Float32])

(defvertex corner-of Corner [size Float32]
  (let [i (vertex-index)]
    (Corner.init (vec4 (if (= i 1) size (- 0f32 size)) (if (= i 2) size (- 0f32 size)) 0.5f32 1f32) (cast Float32 i))))

(deffragment paint [c Corner] Vec4 [colour Vec3] (Vec3.with colour 1f32))

(defn main []
  (let [device (Gpu.open) into (new-picture device floats 8 4 1 1) depth (new-picture device depths 8 4 1 1) pixels (memory! device Vec4 32)]
    (do (start! device)
        (start-drawing! device &[into] (Maybe.Just depth) (vec4 0f32 0f32 0f32 1f32))
        (draw! device [3 1 solid] (corner-of 1f32) (paint (vec3 1f32 0.5f32 0f32)))
        (end-drawing! device)
        (finish! device)
        (read-picture! device into 0 pixels)
        (for [y 0 4] (do (for [x 0 8] (print (if (> (.x (Pointer.get (.here &pixels) (+ x (* y 8)))) 0f32) "#" ".")))
                         (println "")))
        0)))
```

```text
#.......
###.....
#####...
#######.
```

- `[3 1 solid]` is three corners, one time. With `blended` the colour goes over what is there, by its fourth number, and with `added` it is added.
- A pixel is drawn if its depth is not smaller than what the picture for the depth has. So 1 is near, and 0 is far. Without that picture, give `(Maybe.Nothing)`.
- `(instance-index)` says which of the times this is. There are no buffers for corners: read them from memory, by `(vertex-index)`.
- In a fragment shader, the place is that of the pixel, and each `Float32` is the mean of the three corners there. A whole number is that of the first corner.
  `(is-front)`, `(primitive-index)`, `(discard!)`, `(across-x v)` and `(across-y v)` only work there. `(primitive-index)` is the number of the triangle in the draw.
- To draw in more pictures at once, let the fragment shader give a struct with a `Vec4` for each. For a picture of `wholes` that is a `Whole4`.

The modules open no window. Show the picture with another program or library, or write it to a file with `modules/png.slarp`.

## Rays

`(can-trace-rays device)` says whether it can. `(new-mesh device corners numbers true)` takes the corners and three numbers for each triangle, and
`(new-scene device &[(Instance.init mesh place 7u32 255u32)])` puts meshes in a scene. The shader gets that as a `(Ptr Scene)`.

```clojure
(include "std.slarp")
(include "gpu/device.slarp")
(use Gpu)

; Of these triangles, a ray only stops at the half that is near the first corner: as a leaf with a hole in its texture.
(defkernel trace! [8 8 1] [scene (Ptr Scene) out (Ptr Float32)]
  (let [from (vec3 (* 0.1f32 (cast Float32 (id-x))) (* 0.1f32 (cast Float32 (id-y))) 5f32)]
    (do (ray-start! scene from (vec3 0f32 0f32 -1f32) 0.001f32 1000f32 255u32 0u32)
        (while (ray-next!)
          (let [hit (ray-candidate)] (when (< (+ (.u hit) (.v hit)) 0.5f32) (ray-accept!))))
        (Pointer.set! out (+ (id-x) (* 8 (id-y))) (if (ray-hit) (.distance (ray-nearest)) 0f32)))))
```

`ray-next!` stops at each triangle of a mesh that is not solid (`false` for `new-mesh`), and the shader says whether it counts. `(is-blocked scene from way 0.001f32 10f32)` only
says whether something solid is in between.

## Large pictures

[`picture/gpu.slarp`](../modules/picture/gpu.slarp) scales, blurs and greys pictures with a few short shaders. What comes out is the same as from
[`picture.slarp`](../modules/README.md), byte for byte, as they only use whole numbers.

```clojure
(include "std.slarp")
(include "picture/gpu.slarp")

(defn main []
  (let [device (Gpu.open) photo (Picture.made 600 400 3 (fn [i] (mod (/ (* i i) 977) 256)))
        soft (GpuPicture.blurred &(GpuPicture.of device &photo) 6.0)
        small (GpuPicture.picture &(GpuPicture.scaled &soft 300 200 Picture.lanczos))]
    (do (println (if (String.= (Picture.bytes &small) (Picture.bytes &(Picture.scaled &(Picture.blurred &photo 6.0) 300 200 Picture.lanczos))) "the same" "not the same"))
        0)))
```

```text
the same
```

These are milliseconds on an M4 Pro, where `Picture` uses all 14 processors with [lanes](concurrency.md#lanes). The numbers of the
graphics processor count the copy there and back, and those between brackets are for a picture that is there already:

| Job | 600 x 400 | 3000 x 2000 | 6000 x 4000 |
| --- | --- | --- | --- |
| Half as wide | 1.4 → 0.7 (0.6) | 18 → 4.9 (2.7) | 71 → 16 (7.8) |
| Out of focus | 2.9 → 0.8 (0.7) | 38 → 8.1 (4.7) | 185 → 28 (14) |
| In grey | 0.4 → 0.3 (0.2) | 2.0 → 2.8 (0.7) | 7.3 → 11 (2.0) |

- A job that does little for each pixel, such as grey, takes longer for a large picture: the copies cost more than the work. Do such a step between two others.
- Without a graphics processor it works too, but takes 3 to 5 times as long as `Picture`. Ask `Gpu.is-cpu` which one to use.
- A shader has no `Float64`. So `Picture.mixed` and the filters of `sound.slarp` stay on the processor.

[`speed-gpu.slarp`](../modules/tests/speed-gpu.slarp) measures it on your computer.

## Test a shader

`(run! bend-plants! [16 1 1] frame plants 1000 2f32)` runs the shader on the processor of the computer, without a device. So does everything with `(open-cpu)`,
also drawing and rays. Use either one in [`slarp test`](commands.md#test), next to calls of the functions that the shader uses.

The two sides do not always say the same:

| What | In a shader |
| --- | --- |
| The last digits of a `Float32` | They can differ for the functions above, and on a Raspberry Pi 4 also for a division. A driver can be less exact: Mesa's own `acos` is off by 0.00005 |
| `a * b + c` | A driver can do it in one step that is rounded once, at one place and not at the next. See [below](#rounding) |
| `sin`, `cos` and `tan` of a large number | A Raspberry Pi 4 loses the angle: at 10000 the answer is off by up to 0.001, and at 10 million nothing is left of it |
| `(sample t s at)` | The level fits the size on the screen. On the processor it is always level 0 |
| A check that fails, such as a division by 0 in [safe code](safe-code.md) or a `cond` without an answer | That call of the shader ends there. The program does not stop, and nobody hears of it |
| An address that is wrong | Anything can happen, also to the rest of the screen |
| `(cast Int x)` of a float that does not fit, `(pow x y)` with an x below 0 or with both 0 | Any number |
| Two members that write to one place without an atomic | Any of the two. [The check for data races](concurrency.md) looks at the threads of the processor, and not at this |
| A loop without an end | The driver stops the shader after some seconds, or the computer hangs |

### Rounding

Most of the time nobody sees whether a sum was rounded once or twice. A hash is different: the last digit of each step decides what comes out. Noise asks for the hash of a corner
from each cell around it, and when the driver rounds in another way for one of those, the cells do not agree and you see a straight edge. Ask for `precise` there:

```clojure
(include "std.slarp")
(include "gpu/device.slarp")
(use Gpu)

(sig chance (Fn [Vec2] Float32))
(defn chance [p]
  (let [q (Vec2.fract (* p (vec2 123.34f32 456.21f32)))
        q (+ q (Vec2.dot q (+ q 45.32f32)))]
    (precise (fract (* (.x q) (.y q))))))

(sig corner (Fn [Int] Vec2))
(defn corner [i] (vec2 (cast Float32 i) 7f32))
(defkernel chances [8 1 1] [out (Ptr Float32)] (Pointer.set! out (id-x) (chance (corner (id-x)))))

(defn main []
  (let [device (Gpu.open) out (memory! device Float32 64) same 0]
    (do (start! device) (dispatch! device chances [8 1 1] (.there &out)) (finish! device)
        (for [i 0 64] (when (= (Pointer.get (.here &out) i) (chance (corner i))) (set! same (+ same 1))))
        (println-show same)
        0)))
```

```text
64
```

It goes back through sums, products, conditions and the functions above, also those of a function that called this one, and stops at what came from memory. With only `+`, `-`, `*`,
`fract` and the like, the answer is then the same as on the processor. A shader in which every step is rounded by itself can be some percent slower, so it is not the default.

## Raspberry Pi 4

Slarp has its own back end for the V3D, the graphics processor of a Raspberry Pi 4: `slarp shaders x.slarp --gpu v3d` writes the instructions of the chip.
There is no driver for SlarpOS yet, so nothing starts them on a Pi. What there is:

- Compute shaders with everything above, except textures, rays and triangles. A group has at most 256 members.
- A V3D that is not there: `modules/gpu/v3d.slarp` does what the chip does, instruction by instruction, and stops at the first one that breaks a rule of the chip. A program that you
  compile with `--gpu v3d` has it as its device. The tests compare it with the processor, and its reading of the instructions with that of Mesa.
- No test on a real Pi. So nobody knows yet how fast the code is, or what the chip does that its documents and Mesa do not say.

If members of one thread stop at a check while others wait at a `barrier!` inside a loop, the group can wait forever on this chip.

## Without the modules

The modules are Slarp code, and need only this from the compiler:

| Form | What |
| --- | --- |
| `(Shader.compute f 64 1 1)` | A `(Ptr Byte)` to the code of `f`, a `(Fn [(Ptr Arguments)] Unit)`. The arguments are a struct of your own of at most 128 bytes |
| `(Shader.vertex f)`, `(Shader.fragment f)` | The same for a `(Fn [(Ptr Arguments) (Ptr Out)] Unit)` with at most 80 bytes, and a `(Fn [(Ptr Arguments) (Ptr In) (Ptr Out)] Unit)` with at most 48 |
| `(on-gpu f "sqrt")` | A shader uses this instruction where `f` is called. The body of `f` is for the processor. [`builtins.slarp`](../src/native/gpu/builtins.slarp) has all names |
| `(on-gpu x "own")` | [Each call](#memory-of-one-call) has the `static` `x` for itself |

A type of your own can have the name `Shader`. If it has a field `compute`, `vertex` or `fragment`, that name is for the field, and the modules do not work.

What is at that address is in [Back end](back-end.md#shaders). `Gpu.code-size`, `Gpu.code-bytes`, `(Gpu.member code i)` for the size `i` of a group, and the other
functions of [`gpu.slarp`](../modules/gpu.slarp) read it, for a program that has its own way to a graphics processor.

## Not supported

- Buffers of indices or corners for triangles, lines and points, stencils, several samples for a pixel, and other shaders than these three.
- Work that a shader starts itself, more than one queue, and choosing between two graphics processors.
- A device in [a lane or another thread](concurrency.md#vectors-lanes-or-a-shader). The first thread of the program has it, and waits in `finish!`.
- Showing a picture in a window. [Raylib](raylib.md) and [Filament](filament.md) do that with shaders of their own.
- WebGPU: in a [WebAssembly module](webassembly.md) shaders run on the processor.
- Mesa's driver that uses the processor (`llvmpipe`) crashes in `new-mesh` if it has vectors of 128 bits, as on every ARM processor, since Mesa 25.2 or earlier.
  Set `LP_NATIVE_VECTOR_WIDTH=256` for it.
