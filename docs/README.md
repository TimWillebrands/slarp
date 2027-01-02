# Slarp docs <img src="slop-carp.svg" alt="" width="56" align="middle">

`slarp docs` prints this page, and what the pages have on anything: it is the `man` of Slarp. You do not have to know which page something is on.

```sh
slarp docs 'read a file' map         # any words. This is what an agent needs, after the cheat sheet
slarp docs ownership.md#copy         # a link of these pages
slarp look '*sort*' 'Map.*'          # the functions of the library, with their type, comment and place
```

Learn

- [Start](start.md): install, run a program, take the tour
- [Cheat sheet](cheatsheet.md): the whole language on one page, and common mistakes

Language

- [Syntax](syntax.md): top-level forms, literals, control flow, operators
- [Numbers](numbers.md): integer widths, floats, casts and overflow
- [Vectors](vectors.md): one instruction on 16 bytes of numbers (SIMD), masks, lanes
- [Ownership](ownership.md): who frees what, moves, borrows, copies
- [Data types](data-types.md): structs, sum types, generic types, `match`, memory layout
- [Functions](functions.md): inference, generics, closures
- [Threads and lanes](concurrency.md): all processors of the machine, locks, channels, atomics, and no data races. Also when to use vectors, lanes or a shader
- [Modules](modules.md): `defmodule`, `use`, `private`, `sealed`, and what a name means
- [Macros](macros.md): code that writes code, in the compiler
- [Safe code](safe-code.md): run code that you do not trust, such as a plugin

C and systems

- [C](c.md): call it, be called by it, make a shared library
- [Raw memory and instructions](memory.md): pointers, registers of a device, `asm`, your own allocator
- [Without an operating system](freestanding.md): what a kernel or a driver needs, and what is not there yet
- [WebAssembly](webassembly.md): a module for a browser, Node.js or another program

Graphics, audio and physics

- [Shaders](gpu.md): functions that run on the graphics processor, for compute, triangles and rays
- [Raylib](raylib.md): open a window, draw at the mouse and play a sound
- [R3D](r3d.md): light a mesh and draw text over the scene
- [Binding reference](raylib-api.md): look up a call, pass pointers and manage resources
- [Filament](filament.md): draw a 3D scene with materials and light, in a window or without one
- [Jolt](jolt.md): let things fall, collide and come to rest

Look up

- [Commands](commands.md): every command of `slarp`, exit codes, targets
- [Style](style.md): the layout of `slarp fmt`, what `slarp lint` finds, and colours for Neovim, Vim and VS Code
- [Library](library.md): every function in `std/`
- [Modules](../modules/README.md): JSON, XML, patterns, pictures, sound, ciphers and a network, in `modules/`
- [Scripts](scripts.md): files, folders and other programs, instead of `sh`
- [Errors](errors.md): every compiler message, its cause and the fix

Change Slarp

- [Compiler](compiler.md): its parts, how to add something, what to run after a change, bootstrapping
- [Front end](front-end.md): from source to the IR: types, ownership, macros, limits
- [Diagnostics](diagnostics.md): how `check`, `sigs`, `look`, `eval`, `test`, `fmt` and `lint` know what they say
- [Back end](back-end.md): from the IR to a program: registers, instructions, files, the runtime

Plans

- [An operating system](os.md): the design of the system that Slarp is meant for, what [`slarpos/`](../slarpos) has of it, and the open questions
