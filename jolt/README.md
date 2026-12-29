# Jolt for Slarp

| Guide | Include from the repository root |
| --- | --- |
| [Jolt](../docs/jolt.md): a ball that falls on a floor | `(include "jolt/jolt.slarp")` |

The guide explains the types, the names, who frees what and callbacks.

## Run the example

With the [build prerequisites](../docs/jolt.md#build-once), run these from the repository root. None of them needs a display.

```sh
./slarp jolt/build.slarp
./slarp test jolt/test.slarp
./slarp jolt/example.slarp
```

[The build](build.slarp) takes one commit of [JoltC](https://github.com/amerkoleci/joltc) and Jolt Physics 5.7.0.
[The example](example.slarp) prints the height of a ball until it sleeps, and exits with 0 if it lies on the floor.

## Regenerate

After the build, run `./slarp jolt/generate.slarp` with Clang available. It reads `joltc.h` and writes [jolt.slarp](jolt.slarp).
Expect 1351 functions and `ok: 84 struct sizes`. [jolt-values.slarp](jolt-values.slarp) has the parts that the generator cannot take from the header.
Rerun the tests and the example above.

The bindings give C the address of a struct with [`Pointer.to`](../docs/memory.md#raw-memory), so they work on every system that Slarp makes programs
for and that can load a library. SlarpOS and WebAssembly cannot load one. Two things differ between systems:

- On arm64 macOS, C packs small arguments on the stack closer together than `Pointer.call` does. The generator stops if a function has such arguments. Today none has.
- `DrawUnitSphere` takes a struct by value. On an x86-64 that goes on the stack, but not on Windows. The program checks at run time which system it is on.

| System | Tests and example ran on |
| --- | --- |
| macOS, arm64 | A Mac |
| macOS, x86-64 | The same Mac, with Rosetta |
| Linux, arm64 and x86-64 | Debian 13 in a container, for x86-64 emulated |
| Windows, x86-64 | Wine 10, with the library that MinGW made. Building on Windows itself, with Visual Studio, was not tried |

See the [upstream notices](NOTICE.md).
