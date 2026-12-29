# Filament for Slarp

| Guide | Include from the repository root |
| --- | --- |
| [Filament](../docs/filament.md): a sky, a cube and materials | `(include "filament/filament.slarp")` |
| [A window of Raylib](../docs/filament.md#show-a-cube-in-a-window) to draw in | `(include "filament/window.slarp")` |

The guide explains the types, the names and who frees what.

## Run the example

With the [build prerequisites](../docs/filament.md#build-once), run these from the repository root.

```sh
./slarp filament/build.slarp
./slarp test filament/test.slarp
./slarp filament/example.slarp once
```

[The tests](test.slarp) need no graphics card. [The example](example.slarp) does, also for one frame without a window.
Omit `once` to watch the cube. That needs a display and `./slarp raylib/build.slarp raylib`.

## How the bindings work

Slarp can call C, but Filament is C++. So [the generator](generate.slarp) reads the headers of Filament and writes two files:

| File | What |
| --- | --- |
| [filament.slarp](filament.slarp) | The module `Filament` |
| [filament-abi.slarp](filament-abi.slarp) | A C function around each method, as text in a string. [The build](build.slarp) compiles it into one library with the release of Filament |

[filament-values.slarp](filament-values.slarp) has the parts that the generator cannot take from the headers, such as `BufferDescriptor.copy` and rotations.

## Regenerate

After the build, run `./slarp filament/generate.slarp` with Clang available, then the build again, the tests and the example.
Expect 1174 functions. The generator stops at functions with the same name if it has no suffix for them. Add one to `names`.
C++ checks the layout of each struct and the value of each constant when it compiles the library.

[Slarp and C pass structs differently](../docs/c.md). The adapters here are for arm64. SlarpOS, WebAssembly and `slarp asm`
cannot use these bindings.

See the [upstream notices](NOTICE.md).
