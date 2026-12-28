# raylib and R3D for Slarp

Choose one include in a program at the repository root.

| Include | Modules |
| --- | --- |
| [`(include "raylib/raylib.slarp")`](raylib.slarp) | `Raylib` for desktop graphics, input, audio, math, camera control and rlgl |
| [`(include "raylib/r3d.slarp")`](r3d.slarp) | `R3D` and `Raylib`, sharing raylib types and a graphics context |

Paths are relative to the file doing the include. For example, a program in
`examples/` can use `(include "../raylib/r3d.slarp")`.

These bindings target [R3D v0.11.0](https://github.com/Bigfoot71/r3d/tree/v0.11.0)
and the [raylib 5.5](https://github.com/raysan5/raylib/tree/5.5) revision it pins.
Use the matching shared libraries. A different version can have a different struct
layout even if it exports the same names.

## Run

Start in the repository root with [Slarp set up](../README.md#get-started).
The build needs Git, CMake, pkg-config, a C and C++ toolchain and the desktop
OpenGL development files. On Linux, GLFW also needs its X11 development packages.
The first build downloads the pinned sources, including Assimp, under `build/`.
It installs nothing system-wide.

```sh
./slarp raylib/build.slarp
./slarp test raylib/test.slarp
./slarp raylib/example.slarp
```

[The example](example.slarp) orbits a lit cube. Escape closes it. Add `once`
to render one hidden frame, check the centre pixel and exit. It still needs
a working display and an OpenGL context. The tests run without a display or
an audio device.

For raylib alone, run `./slarp raylib/build.slarp raylib`. The build keeps
raylib's own model loaders enabled alongside R3D's Assimp importers.

Save this as `hello.slarp` in the root, then run `./slarp hello.slarp`.

```clojure
(include "raylib/raylib.slarp")
(use Raylib)

(defn main []
  (do (assert (Raylib.load-default) "build raylib first")
      (InitWindow 640i32 360i32 "Slarp")
      (SetTargetFPS 60i32)
      (while (not (WindowShouldClose))
        (do (BeginDrawing)
            (ClearBackground (DARKBLUE))
            (DrawCircleV (GetMousePosition) 20f32 (GOLD))
            (EndDrawing)))
      (CloseWindow)
      0))
```

`Raylib.load-default` opens raylib in `build/native/lib` relative to the working
directory. `R3D.load-default` opens both libraries in order. With other locations,
call `(Raylib.load "path/to/libraylib.dylib")` and then `(R3D.load "path/to/libr3d.dylib")`
(use `.so` on Linux). Load once, before starting callbacks. A loader prints
the dynamic loader error and returns false if the library or an expected
function is missing. Handles stay open for the process lifetime.

## Read the API

```sh
./slarp sigs raylib/raylib.slarp
./slarp sigs raylib/r3d.slarp
./slarp eval raylib/r3d.slarp '(R3D.CAMERA_BASE)'
```

Use the names in [raylib.h](https://github.com/raysan5/raylib/blob/5.5/src/raylib.h)
under `Raylib`. The functions in raymath.h, rcamera.h and rlgl.h are in
that module too. Replace the `R3D_` prefix from the
[R3D headers](https://github.com/Bigfoot71/r3d/tree/v0.11.0/include/r3d)
with `R3D.`. For example, `R3D_DrawMesh` becomes `R3D.DrawMesh`.
Both libraries have a `DrawMesh`, so use a prefix where names overlap.

| Header | Slarp |
| --- | --- |
| `int`, enum | `Int32`, as in `640i32` and `Raylib.KEY_SPACE` |
| `unsigned int`, layer masks, handles such as `R3D_Light` | `UInt32`, as in `(bit-or R3D.LAYER_01 R3D.LAYER_02)` |
| `float`, `double` | `Float32` and `Float64`, as in `2.5f32` and `2.5` |
| `Camera`, `Quaternion` | `Raylib.Camera3D`, `Raylib.Vector4` |
| `Texture2D`, `TextureCubemap`, `RenderTexture2D` | `Raylib.Texture`, `Raylib.Texture`, `Raylib.RenderTexture` |
| `R3D_BoundingBox`, `R3D_MeshName` | `Raylib.BoundingBox`, `(Raylib.Fixed32 Byte)` |
| Inline array such as `float params[4]` | `(Raylib.Fixed4 Float32)` with fields `v0` to `v3` |
| `char *`, `void *`, opaque handles and callbacks | `(Ptr Byte)` |
| `RED`, `R3D_CAMERA_BASE` | `(Raylib.RED)`, `(R3D.CAMERA_BASE)` return fresh values |

The other aggregate defaults are `R3D.MATERIAL_BASE`, `R3D.DECAL_BASE`,
`R3D.ENVIRONMENT_BASE` and `R3D.PROCEDURAL_SKY_BASE`. To edit the current
environment, take a snapshot, use field setters and send it back.

```clojure
(let [env (R3D.environment)]
  (do (R3D.EnvBloom.set-mode! (R3D.Environment.bloom &env) R3D.BLOOM_ADDITIVE)
      (R3D.set-environment! env)))
```

## Pointers and lifetimes

These are trusted bindings. A struct is a shallow value. Copying an image,
mesh or sound also copies its handles. Call the matching unload function once
per owned resource, before closing its context. Leave borrowed handles and
library-owned buffers alone. A pointer to a Slarp array stays valid only while
the array is alive and its storage stays in place. Keep it alive for as long
as C retains the pointer. String literals are zero-terminated. Slarp byte
arrays need a trailing `0u8` when used as C strings.

For an in-place operation, put the value in an array and pass its storage.
This also works for an output parameter.

```clojure
(let [cells [(Raylib.GenImageColor 2i32 2i32 (Raylib.BLUE))]
      image (Array.unsafe-raw &cells)]
  (do (Raylib.ImageResize image 64i32 64i32)
      (Raylib.UnloadImage (Pointer.get image 0))))
```

## Formatting and callbacks

`Raylib.TextFormat` and `Raylib.TraceLog` take a literal message or a C format
string followed by promoted arguments. Use `Format.Word` for integer arguments,
`Format.Real` for a double and `Format.Text` for a pointer. Match the format
string to the arguments as in C. For a runtime list pass a reference to an
array of `Raylib.Format` to `TextFormatV` or `TraceLogV`. The formatted text
uses raylib's rotating buffers. Copy it to retain it.

```clojure
(Raylib.TraceLog Raylib.LOG_INFO "frame %d in %.2f ms"
                 (Raylib.Format.Word 12) (Raylib.Format.Real 16.67))
```

Use [export](../docs/c.md#export-a-function) and give `Raylib.callback` the
exported linker name. The signature must match the C callback. For example,
after `(export save-text "save_text")`, pass `(Raylib.callback save_text)`
to `Raylib.SetSaveFileTextCallback`. Use `(Pointer.null)` to clear it.
Audio callbacks run on the audio thread. Avoid allocation and unsynchronised
access to shared state there.

`R3D_AnimationNodeCallback` receives an animation state by value. For this
one callback use `(R3D.animation-node-callback adapter_name exported_name)`
at the top level and pass `(Raylib.callback adapter_name)`. The second
parameter of the exported function is a temporary `(Ptr R3D.AnimationState)`.
[The tests](test.slarp) exercise both callback forms.

## Regenerate

After the full build, `./slarp raylib/generate.slarp` uses Clang's JSON AST
and preprocessor output to regenerate `raylib.slarp`, `r3d.slarp` and both
`*-abi.slarp` files in `raylib/`. It checks 890 raylib-family functions, 442 R3D functions
and 92 struct sizes. The loaders resolve every symbol. Run the tests and
the single-frame example after regeneration.

The bindings use Slarp's native arm64 backend on macOS and Linux with
glibc 2.34 or newer. [Slarp and C pass structs differently](../docs/c.md).
The generated adapters receive references, copy indirect arguments and
place arguments and results in the registers or stack slots each side
expects. This depends on Slarp's eight-piece register limit. Recheck the
adapters if that calling convention changes. SlarpOS, WebAssembly and
`slarp asm` cannot use these bindings.

The generated declarations are adaptations of the two upstream APIs.
See the [upstream notices](NOTICE.md).
