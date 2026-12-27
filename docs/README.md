# Slarp docs <img src="slop-carp.svg" alt="" width="56" align="middle">

Learn

- [Start](start.md): install, run a program, take the tour
- [Cheat sheet](cheatsheet.md): the whole language on one page, and what trips people and agents up

Language

- [Syntax](syntax.md): top-level forms, literals, control flow, operators
- [Numbers](numbers.md): integer widths, floats, casts and overflow
- [Ownership](ownership.md): who frees what, moves, borrows, copies
- [Data types](data-types.md): structs, sum types, generic types, `match`, memory layout
- [Functions](functions.md): inference, generics, closures
- [Modules](modules.md): `defmodule`, `use`, `private`, `sealed`, and what a name means
- [Macros](macros.md): code that writes code, in the compiler
- [Library](library.md): every function in `std/`
- [C and raw memory](c.md): calling C, being called by it, pointers, instructions, your own allocator
- [Safe code](safe-code.md): run code that you do not trust, such as a plugin
- [Without an operating system](freestanding.md): what a kernel or a driver needs, and what is not there yet
- [WebAssembly](webassembly.md): a module for a browser, Node.js or another program

Plans

- [An operating system](os.md): the design of the system that Slarp is meant for, how much of it [`slarpos/`](../slarpos) has, and the open questions

Look up

- [Errors](errors.md): every compiler message, its cause and the fix
- [Compiler](compiler.md): how it works, how to change it, bootstrapping
