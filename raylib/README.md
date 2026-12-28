# Raylib and R3D for Slarp

| Guide | Include from the repository root |
| --- | --- |
| [Raylib](../docs/raylib.md) — a window, mouse input and sound | `(include "raylib/raylib.slarp")` |
| [R3D](../docs/r3d.md) — a lit cube with a Raylib overlay | `(include "raylib/r3d.slarp")` includes both |

See the [binding reference](../docs/raylib-api.md) for types, loading, pointers and callbacks.

## Run the example

With the [build prerequisites](../docs/raylib.md#build-once), run these from the repository root.

```sh
./slarp raylib/build.slarp
./slarp test raylib/test.slarp
./slarp raylib/example.slarp once
```

[The build](build.slarp) uses [R3D v0.11.0](https://github.com/Bigfoot71/r3d/tree/v0.11.0)
and its pinned raylib 5.5. It keeps raylib's model loaders alongside R3D's Assimp importers.
[The tests](test.slarp) run without a display. [The example](example.slarp) needs
OpenGL and a display even for one hidden frame. Omit `once` to watch the cube.

## Regenerate

Start with a clean copy of the four generated files. The generator writes them
before the layout checks finish. After the full build, run
`./slarp raylib/generate.slarp` with Clang available. It reads the public headers
and emits [raylib.slarp](raylib.slarp), [r3d.slarp](r3d.slarp) and both
`*-abi.slarp` files here. Expect 890 raylib functions, 442 R3D functions and
`ok: 92 struct sizes`. Rerun the tests and the example above.

[Slarp and C pass structs differently](../docs/c.md). The arm64 adapters depend
on Slarp's eight-piece register limit. Recheck them if the calling convention
changes. SlarpOS, WebAssembly and `slarp asm` cannot use these bindings.

See the [upstream notices](NOTICE.md).
