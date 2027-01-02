# The lantern

Draw flat shapes, text and glass, or a 3D scene with light that bounces. The lantern is a renderer in Slarp, with its shaders. Nothing has to be built or
downloaded for it. For a window with buttons, start at [Viskom](viskom.md), which draws with it.

| You want to draw | Include | On |
| --- | --- | --- |
| Flat shapes in a file, in a test or on SlarpOS | `canvas.slarp` and `canvas/brush.slarp` | The processor |
| Flat shapes, quickly | `canvas.slarp` and `lantern/board.slarp` | The graphics processor |
| A 3D scene, also with flat shapes over it | `lantern/lantern.slarp` | The graphics processor |

The graphics processor goes through Metal on a Mac, and through Vulkan 1.3 on Linux and Windows. In this repository only Metal was tried yet.

## Draw flat shapes

`Canvas` makes the shapes, in the order from behind to before. This needs no graphics processor and no window:

```clojure
(include "std.slarp")
(include "canvas.slarp")
(include "canvas/brush.slarp")

(defn card []
  (do (Canvas.round! 20.0 20.0 160.0 60.0 12.0 &(Canvas.ink 0xF4ECD6 1.0))
      (Canvas.frame! 20.0 20.0 160.0 60.0 12.0 2.0 &(Canvas.ink 0x2B2118 1.0))
      (Canvas.circle! 50.0 50.0 14.0 &(Canvas.ink 0xC0392B 1.0))))

(defn colour-at [pixels x y]
  (let [i (* 4 (+ x (* 200 y)))] (Array.map &[0 1 2] (fn [k] (cast Int @(Array.nth pixels (+ i @k)))))))

(defn main []
  (do (Brush.open!)
      (Canvas.begin!) (card) (Canvas.send!)
      (Brush.draw! 200 100 0xFF004E98)
      (let [pixels (Brush.bytes)]
        (do (println-show &(colour-at &pixels 5 5)) (println-show &(colour-at &pixels 50 50)) (println-show &(colour-at &pixels 120 50))))
      0))
```

```text
[0 78 152]
[192 57 43]
[244 236 214]
```

Those are the colour behind everything, the circle and the card. To look at it, include `picture.slarp` and write a file:
`(write-file "card.png" &(Picture.png &(Picture.of-bytes 200 100 4 (Brush.bytes))))`.

Colours are `0xRRGGBB` and how much there is of them, 0 to 1. Places and sizes are `Float64`, in pixels from the left and from the top.

| Call | What |
| --- | --- |
| `box!` `round!` `frame!` `panel!` | A box, one with round corners, a border, and a box with a border and a shadow |
| `line!` `dashed!` `chain!` `filled!` | A line, one of dashes, one through points, and the area within points |
| `circle!` `ring!` `arc!` | A disc, and a line around it or a part of that |
| `ramp!` `gradient!` | A box that goes from one colour to another, or through more of them |
| `picture!` `part!` `tiled!` `patch!` | A picture of `Images.open`, a part of it, repeated, and stretched without its corners |
| `text!` `lines!` `wide` `high` | A line of text, text in a width, and how large those are. `(Words.style (Font.open "my.ttf") 22)` is a font of 22 pixels |
| `glass!` `drops!` | A pane of glass that bends and blurs what is behind it, and two that melt together |
| `move!` `scale!` `turn!` `clip!` `fade!` | For what comes next, until the `restore!` of an earlier `save!` |

`./slarp look modules/canvas.slarp 'Canvas.*'` prints all of them with their types.

### On the graphics processor

The same function `card`, with other lines around it:

```clojure
(include "std.slarp")
(include "canvas.slarp")
(include "lantern/board.slarp")

(defn card [] (Canvas.round! 20.0 20.0 160.0 60.0 12.0 &(Canvas.ink 0xF4ECD6 1.0)))

(defn main []
  (if (not (Board.open!)) (do (eprint (Device.why)) (eprint "\n") 1)
    (do (Sink.to! (Pointer.of Flat.take!))
        (Canvas.begin!) (card) (Canvas.send!)
        (Board.draw! 200 100 0xFF004E98)
        (Device.wait-idle!)
        (let [out (Basis.Bytes.make 16)]
          (do (Device.read-texture Board.picture out)
              (print-int (Basis.Bytes.length out)) (println "")))
        0)))
```

It prints 80000, as there are 4 bytes for each pixel. `Device.read-texture` is for a file or a test. In a window, give its surface to `Device.open-window!` after
`Board.open!`, and every `Board.draw!` shows there. `modules/viskom/app.slarp` does that, with a window of SDL.

### Without a graphics processor

`Brush` runs the same functions for the shapes as the shader does, one pixel after the other. So the picture is the same, except for the last digit of a colour.
It is slow. It also compiles for `--target slarpos`, but nothing on SlarpOS uses it yet.

## Draw a 3D scene

`./slarp examples/lantern.slarp` draws some cubes in the sun, and writes `world.png`. Start from a copy of it. It goes like this:

1. **Open.** `(Lantern.make)` gives a lantern, and `(Lantern.open! &l "")` is false if there is no graphics processor that it can use. Then `(Device.why)` says why.
2. **Build.** `(Lantern.command! &l what &numbers &blocks)` adds something, and gives its number. `numbers` is an array of `Int`. `blocks` has two for each block of
   memory: its address and its size in bytes.
3. **Draw.** The command `Scene.DRAW` draws a frame, and gives the number of a texture with the picture. Light gathers over some frames, so the first ones have noise.
4. **Show.** As with `Board`: read the texture, or give it to a window.

| Command | Numbers | Blocks |
| --- | --- | --- |
| `TEXTURE` | width, height, 1 for colours and 0 for other data | the pixels, of 4 bytes |
| `MATERIAL` | its kind, and two textures or 0 | the block of that kind |
| `GEOMETRY` | flags, and the size of a texture with holes or 0 | positions, normals, places in the texture, 3 that may be empty, and which 3 points make each triangle |
| `MESH` | | Makes one mesh of every `GEOMETRY` since the last one |
| `INSTANCES` | mesh, how many, 1, and how it turns to the camera | a material for each geometry, and 12 `Float32` for where each of them is |
| `TRANSFORMS` | the number of those instances, and 1 if they jump there | where they are now |
| `REMOVE` `FREE-MESH` `CLEAR` | which, or nothing for `CLEAR` | |
| `LIGHTS` | | a block `PointLight` for each lamp |
| `HOUR` `SKY` | | the blocks `Hour` and `Sky`: the sun, the haze, the clouds and how the picture is developed |
| `DRAW` | the size to render, the size of the picture, and 0 | the camera, as 15 `Float32` |

- The camera is its place, its right, up and forward, how many degrees it sees from top to bottom, the time, and the time since the last frame.
- A block is a type of `modules/lantern/blocks.slarp`. `(Blocks.Hour.put! address sun_energy 2.0)` sets a field. Without one, it is 0, and that is rarely what you want: a
  contrast or an exposure of 0 is a black picture.
- Material 6 is the simple one, `StandardMaterial`. `modules/lantern/shaders/materials.slarp` has the others, such as grass, cobbles and water.
- The memory of a block has to stay until the command is done.

Rays go through the hardware for them if there is any, and otherwise through a hierarchy of the lantern itself, which is slower. Numbers after the 0 of `DRAW`
choose quicker and less good looking ways. The comment at `draw!` in `modules/lantern/lantern.slarp` has them.

For a program of some size, `modules/lantern/library.slarp` makes a library of the lantern, so a change of your program does not compile it again. See
[Load a part when you need it](c.md#load-a-part-when-you-need-it).

To find what is wrong with a picture, `(Scene.start-capture! (Lantern.State.scene &l) "level.bal")` writes every command to a file. `modules/lantern/replay.slarp`
draws such a file without your program, and says how long each part takes.

## Put your functions in a module

The files of the lantern use short names, such as `max`, `floor` and `nothing`. A function of your program with such a name, outside a module, takes its place
[in those files too](modules.md#what-a-name-means). You get an error in a file that you did not write, or another picture. So put what you write in a module of your own, as
`examples/lantern.slarp` does.

## Tests

`modules/tests/canvas/` and `modules/tests/lantern/` test what needs no graphics processor. `./nob.slarp os-test modules` runs them,
with those of the other modules. Nothing tests the shaders of the lantern by itself: draw `examples/lantern.slarp` after a change, and look at it.
