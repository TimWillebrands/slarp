# Jolt for Slarp

| Guide | Include from the repository root |
| --- | --- |
| [Jolt](../docs/jolt.md) — a ball that falls on a floor | `(include "jolt/jolt.slarp")` |

The guide has the types, the names, who frees what and callbacks.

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
Expect 1351 functions and `ok: 84 struct sizes`. What it cannot take from the header is in [jolt-values.slarp](jolt-values.slarp).
Rerun the tests and the example above.

[Slarp and C pass structs differently](../docs/c.md). The adapters here are for arm64. SlarpOS, WebAssembly and `slarp asm`
cannot use these bindings. On macOS, C packs small arguments on the stack closer together than `Pointer.call` does.
The generator stops if a function has such arguments. Today none has.

See the [upstream notices](NOTICE.md).
