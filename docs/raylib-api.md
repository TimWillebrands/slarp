# Raylib and R3D binding reference

## Load the libraries

| From a file in the repository root | Call once, before using native functions |
| --- | --- |
| `(include "raylib/raylib.slarp")` | `(Raylib.load-default)` |
| `(include "raylib/r3d.slarp")` | `(R3D.load-default)` loads both libraries |

`include` resolves paths from the source file. In `examples/`, for instance,
use `(include "../raylib/r3d.slarp")`. The loaders look for `build/native/lib`
from the **working directory**. If a library or symbol is missing, the loader
prints the error and returns false. Stop there and check the [build](raylib.md#build-once).

For another location, call `(Raylib.load "path/to/libraylib.dylib")`, then
`(R3D.load "path/to/libr3d.dylib")` if needed. Use `.so` on Linux. Check each
result. Use the pinned versions because matching names alone cannot guarantee
matching struct layouts. Loaded libraries stay open until the process exits.

## Find a call

```sh
./slarp sigs raylib/raylib.slarp
./slarp sigs raylib/r3d.slarp
./slarp eval raylib/r3d.slarp '(R3D.CAMERA_BASE)'
```

Prefix [raylib](https://github.com/raysan5/raylib/blob/5.5/src/raylib.h),
raymath, rcamera and rlgl names with `Raylib.`. Replace `R3D_` in the
[R3D headers](https://github.com/Bigfoot71/r3d/tree/v0.11.0/include/r3d)
with `R3D.`. For example, `R3D_DrawMesh` becomes `R3D.DrawMesh`.
The `sigs` command lists definitions in that file. Run it on each module
to see both versions of `DrawMesh`.

| C | Slarp |
| --- | --- |
| `int`, enum | `Int32`, as in `640i32` or `Raylib.KEY_SPACE` |
| `unsigned int`, layer masks, light and probe IDs | `UInt32`, as in `(bit-or R3D.LAYER_01 R3D.LAYER_02)` |
| `float`, `double` | `Float32` and `Float64`, as in `2.5f32` and `2.5` |
| `Camera`, `Quaternion` | `Raylib.Camera3D`, `Raylib.Vector4` |
| `Texture2D`, `TextureCubemap` | `Raylib.Texture` |
| `RenderTexture2D`, `R3D_BoundingBox` | `Raylib.RenderTexture`, `Raylib.BoundingBox` |
| `float params[4]`, `R3D_MeshName` | `(Raylib.Fixed4 Float32)`, `(Raylib.Fixed32 Byte)` with fields starting at `v0` |
| `char *`, `void *`, opaque pointers and callbacks | `(Ptr Byte)` |

Call `(Raylib.RED)` or `(R3D.CAMERA_BASE)` for a fresh value. The same
goes for `R3D.MATERIAL_BASE`, `R3D.DECAL_BASE`, `R3D.PROCEDURAL_SKY_BASE`
and [`R3D.ENVIRONMENT_BASE`](r3d.md#change-one-setting).

## Operators

These do what they do in C++, where `raymath.h` has them too:

| What | How |
| --- | --- |
| `Vector2`, `Vector3`, `Vector4` | `+`, `-`, `*` and `/` of two, and of one and a `Float32` in either order: `(+ place (* speed (Raylib.GetFrameTime)))` |
| `Matrix` | `+`, `-` and `*` of two. `(* a b)` does `a` first |
| `Vector2` or `Vector3`, and a `Matrix` | `(* v m)` moves the vector |

Those of vectors do not call Raylib. To move 100,000 points a step took 0.2 ms on an M4 Pro, and 2.4 ms with functions such as `Vector3Add`.
A `Quaternion` is a `Vector4`, and `*` of two goes field by field. For one rotation after another, use `QuaternionMultiply`.

## Flags and IDs

Gesture flags are unsigned. Compare `(cast UInt32 (Raylib.GetGestureDetected))`
with `Raylib.GESTURE_TAP`. Keep light and probe IDs separate. A probe ID
can also be a valid ID for an unrelated light.

## Resources and pointers

These are trusted bindings. Copying an image, mesh or sound copies its handles.
Unload each resource you own once, before closing its context. Leave borrowed
handles and library-owned buffers alone.

For an in-place call, pass the storage of a one-element array. Read the updated
value back before unloading it. Keep the array alive and its storage fixed
while C holds the pointer. String literals already end in zero. Append
`0u8` to a byte array used as a C string.

```clojure
(include "raylib/raylib.slarp")
(use Raylib)

(defn main []
  (do (assert (Raylib.load-default) "build raylib first")
      (let [cells [(GenImageColor 2i32 2i32 (BLUE))]
            image (Array.unsafe-raw &cells)]
        (do (ImageResize image 64i32 64i32)
            (println-show (Image.width &(Pointer.get image 0)))
            (UnloadImage (Pointer.get image 0))))
      0))
```

This prints `64` without opening a window.

## Formatting and callbacks

`Raylib.TextFormat` and `Raylib.TraceLog` treat a lone message literally.
For C format strings, match each conversion to a promoted argument, such as
`(Raylib.Format.Word 12)` for `%d`, `(Raylib.Format.Real 16.67)` for `%.2f`
or `(Raylib.Format.Text "cm")` for `%s`. For a runtime list, pass a reference
to an array of `Raylib.Format` to `TextFormatV` or `TraceLogV`. Copy formatted
text you want to keep. Raylib reuses its buffers.

[Export](c.md#export-a-function) a function with the C signature. After
`(export save-text "save_text")`, pass `(Raylib.callback save_text)` to
`Raylib.SetSaveFileTextCallback`. Clear it with `(Pointer.null)`. Audio callbacks
run on the audio thread. Say `(concurrent (interrupt fill))` of such a function: then the compiler refuses
[a data race](concurrency.md#interrupts) in it, and also allocating, printing and waiting for a lock. A `Ring` brings sound to it.

`R3D_AnimationNodeCallback` passes a struct by value. Write
`(R3D.animation-node-callback adapter_name exported_name)` at the top level
and pass `(Raylib.callback adapter_name)`. The exported function receives a
temporary `(Ptr R3D.AnimationState)` as its second argument. See both callback
examples in `raylib/test.slarp`.
