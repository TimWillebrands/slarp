<h1>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/slarp-night.png">
    <img src="docs/slarp-day.png" width="100%" alt="Slarp">
  </picture>
</h1>

A small, statically typed Lisp that compiles to machine code without another compiler. It is written in Slarp, and
[boots as an OS](slarpos/README.md) that compiles itself. Its central idea comes from
[Carp](https://github.com/carp-lang/Carp): the compiler works out through ownership and borrowing when to free memory, so
there is no garbage collector.

## A taste

```clojure
(include "std.slarp")

(deftype Shape Dot (Circle [Int]) (Square [Int]))

(defn area [shape]                       ; types are inferred
  (match-ref shape                       ; and every variant has to be covered
    (Shape.Circle r) (* 3 (* @r @r))
    (Shape.Square side) (* @side @side)
    (Shape.Dot) 0))

(defn larger-than [n] (fn [shape] (> (area shape) n)))

(defn main []
  (let [shapes [(Shape.Circle 2) (Shape.Dot) (Shape.Square 5)]
        large (Array.filter &shapes (larger-than 10))]
    (do (Array.each &large (fn [shape] (do (print-int (area shape)) (println ""))))
        0)))                             ; shapes, large and the closure are freed here
```

```text
12
25
```

Slarp also has generic functions and data types, references in data without lifetime
annotations, compact sum types, modules, macros, bit operators, [vectors](docs/vectors.md) and raw addresses. Its small
standard library [runs other programs](docs/library.md#running-programs) without a shell.

## The whole machine

One function can run on all processors, and on the graphics processor:

```clojure
(include "std.slarp")
(include "threads.slarp")
(include "gpu/device.slarp")

; How many steps it is from n to 1, if you halve an even number and take 3n + 1 of an odd one.
(sig steps (Fn [Int] Int))
(defn steps [n]
  (let [x n count 0]
    (do (while (> x 1)
          (do (set! x (if (= (mod x 2) 0) (/ x 2) (+ (* 3 x) 1)))
              (set! count (+ count 1))))
        count)))

(Gpu.defkernel steps! [64 1 1] [out (Ptr Int)]  ; a shader that calls it, in groups of 64
  (Pointer.set! out (Gpu.id-x) (steps (Gpu.id-x))))

(defn most [counts] (Array.reduce &counts 0 (fn [top n] (Int.max top @n))))

(defn main []
  (let [device (Gpu.open) out (Gpu.memory! device Int 640000)]
    (do (println-show (most (Lanes.make 640000 steps)))         ; on all processors
        (Gpu.start! device)
        (Gpu.dispatch! device steps! [10000 1 1] (.there &out)) ; on the graphics processor
        (Gpu.finish! device)
        (println-show (most (Array.append-raw [] (.here &out) 640000)))
        0)))
```

```text
508
508
```

On an M4 Pro, one processor needs 163 ms for these numbers, all 14 together 12.5 ms, and the graphics processor 1.4 ms.

- **[Lanes and threads](docs/concurrency.md)** use all processors. A program with a data race does not compile.
- **[Shaders](docs/gpu.md)** need no other language and no other compiler. Slarp writes them for Metal and Vulkan, and for the chip of a Raspberry Pi 4.
  Without a graphics processor they run on the processor.

[Vectors, lanes or a shader](docs/concurrency.md#vectors-lanes-or-a-shader) says which one to use, with more measurements.

## Get started

You need macOS with Apple silicon, or Linux on an x86-64 or a 64-bit ARM processor. Slarp also [runs on Windows](docs/start.md#on-windows). To build it you need
[Node.js](https://nodejs.org) 22 or later, and nothing else: no LLVM, no C compiler, no assembler and no linker. The repository has the compiler as a small WebAssembly
module, the same for every system. Let that make the first `./slarp`, once per clone:

```sh
git clone https://github.com/TimWillebrands/slarp.git && cd slarp
node bootstrap/slarp.mjs
```

Do that again if `./nob.slarp` [fails after a `git pull`](docs/compiler.md#bootstrapping).

After that Slarp builds itself, with [`nob.slarp`](nob.slarp), a build script in the style of
[nob.h](https://github.com/tsoding/nob.h):

```sh
./nob.slarp            # build ./slarp and check that it reproduces itself
./nob.slarp test       # run the tests
./nob.slarp mutants    # check that the tests notice broken checker rules
./nob.slarp docs-test  # check the examples in the documentation
./nob.slarp lean       # check the proof, compare compiler and model (needs elan)
./nob.slarp native-test  # compare programs with and without the steps that make them faster
./nob.slarp wasm-test  # compare programs as WebAssembly with the same ones here (needs Node.js)
./nob.slarp gpu-test   # compare shaders with the functions that they are made from
./nob.slarp os-test    # build SlarpOS and try it in the emulator (needs qemu)
./nob.slarp windows-test  # make slarp.exe and try it (needs Wine)
```

Run a program with it:

```sh
./slarp examples/primes.slarp 60                # as a script
./slarp com examples/primes.slarp -o primes     # or as an executable
./slarp com examples/primes.slarp --target windows-x64    # or for another system
./slarpos/build.slarp run                       # or a whole system, in QEMU
```

A program that starts with `#!/usr/bin/env slarp` runs by its own name, if a symlink to `slarp` is in
your `PATH`. [Start](docs/start.md) goes through this step by step.

## What is where

| Path | What |
| --- | --- |
| `src/` | The compiler, written in Slarp: `compiler/` makes simple instructions of a program, the IR, and `native/` makes machine code of those. `slarp.slarp` is the command around them |
| `runtime/` | The Slarp code that connects a program to its system: on Linux the calls of the kernel, on macOS nearly nothing |
| `bootstrap/` | The compiler, compiled: a WebAssembly module, made by an earlier version of itself, and the script that runs it |
| `nob.slarp` | The build script, also in Slarp |
| `formal/` | Lean model of the ownership rules for the core of the language, with [a proof](docs/ownership.md#is-it-true) that a program that passes them never uses freed memory or frees twice. A second model has threads, with a proof that there is no data race |
| `std/` | The standard library, also in Slarp |
| [`raylib/`](raylib/README.md) | Desktop graphics and audio with the `Raylib` and `R3D` modules |
| [`filament/`](filament/README.md) | 3D scenes with materials and light: the renderer Filament as the `Filament` module |
| [`jolt/`](jolt/README.md) | Things that fall and collide: Jolt Physics as the `Jolt` module |
| `modules/` | [Modules to share](modules/README.md) between programs, that are not in `std/`: ciphers, a network, JSON, pictures, sound, shaders |
| `docs/` | The documentation |
| `examples/` | Small programs |
| `bench/` | [Tasks for a coding agent](bench/README.md), to measure whether a change of the compiler or the documentation helps it |
| `apps/` | Larger programs. [`tic80`](apps/tic80/README.md) plays TIC-80 cartridges, and has interpreters for WebAssembly and Lua. [`tailnet`](apps/tailnet/README.md) puts a machine on a Tailscale network |
| `slarpos/` | [SlarpOS](slarpos/README.md): an operating system for the Raspberry Pi 4, kernel and apps in Slarp |

## Documentation

| You want to | Read |
| --- | --- |
| Get started | [Start](docs/start.md) |
| Write Slarp now, as a human or an agent | [Cheat sheet](docs/cheatsheet.md) |
| Choose a numeric type or convert between types | [Numbers](docs/numbers.md) |
| Make a loop quicker | [Vectors, lanes or a shader](docs/concurrency.md#vectors-lanes-or-a-shader), and then one of the next three |
| Work on many numbers at once, with SIMD | [Vectors](docs/vectors.md) |
| Use all processors, or do two things at once | [Threads and lanes](docs/concurrency.md) |
| Run a function on the graphics processor | [Shaders](docs/gpu.md) |
| Know how something works | [Syntax](docs/syntax.md), [Ownership](docs/ownership.md), [Data types](docs/data-types.md), [Functions](docs/functions.md), [Modules](docs/modules.md), [Macros](docs/macros.md) |
| Run code that you do not trust, such as a plugin | [Safe code](docs/safe-code.md) |
| Call C, or be called by it | [C](docs/c.md) |
| Write a kernel or a driver | [Without an operating system](docs/freestanding.md), [Raw memory and instructions](docs/memory.md) |
| Call Slarp from a browser or Node.js | [WebAssembly](docs/webassembly.md) |
| Draw on the desktop or play sound | [Raylib](docs/raylib.md), [R3D](docs/r3d.md), [Binding reference](docs/raylib-api.md) |
| Draw a 3D scene, or let things fall and collide | [Filament](docs/filament.md), [Jolt](docs/jolt.md) |
| See where Slarp is going | [An operating system](docs/os.md) |
| Format a file, find what can be simpler, or get colours in an editor | [Style](docs/style.md) |
| Look something up | [Commands](docs/commands.md), [Library](docs/library.md), [Errors](docs/errors.md) |
| Change the language | [Compiler](docs/compiler.md), which says what is in [Front end](docs/front-end.md), [Diagnostics](docs/diagnostics.md) and [Back end](docs/back-end.md) |

Read these pages at [timwillebrands.github.io/slarp](https://timwillebrands.github.io/slarp/). CI
compiles and runs their examples.

## License

[The Slarp Covenant of the Ninefold Carp](LICENSE). Mind section 5.
