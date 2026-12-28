# R3D

Raylib owns the window and input. R3D draws the 3D scene into that window.
You can draw a Raylib overlay on top.

## Run the cube

Follow the [build prerequisites](raylib.md#build-once) and use the combined
build. From the repository root, run the tests and the example.

```sh
./slarp raylib/build.slarp
./slarp test raylib/test.slarp
./slarp raylib/example.slarp
```

The tests need no display or audio device. The example orbits a lit orange
cube until you press Escape. For one hidden frame, run
`./slarp raylib/example.slarp once`. It still needs a display and OpenGL.
It prints the centre pixel and exits successfully if red exceeds blue.

## Draw the scene

In a program at the root, one include brings in both modules. This is the
drawing part of `raylib/example.slarp`, with the frame rate over the mesh.

```clojure
(include "raylib/r3d.slarp")
(use Raylib)

(defn frame [camera mesh material]
  (do (BeginDrawing)
      (ClearBackground (BLACK))
      (R3D.Begin camera)
      (R3D.DrawMesh mesh material (Vector3Zero) 1f32)
      (R3D.End)
      (DrawFPS 16i32 16i32)
      (EndDrawing)))
```

1. **Open.** Check `(R3D.load-default)` before any native call. It loads
   both libraries. After `InitWindow` and a successful `(IsWindowReady)`, call
   `(R3D.Init (GetScreenWidth) (GetScreenHeight))`. If it returns false,
   close the window and stop.
2. **Prepare once.** Bind `mesh` to `(R3D.GenMeshCube 2f32 2f32 2f32)`,
   `material` to `(R3D.GetDefaultMaterial)` and `light` to
   `(R3D.CreateLight R3D.LIGHT_DIR)`. Set its direction with
   `(R3D.SetLightDirection light (Vector3.init -1f32 -2f32 -3f32))`
   and call `(R3D.EnableLight light)`.
3. **Draw each frame.** Call `(frame camera mesh material)` with a
   `Raylib.Camera3D` looking at the origin. For an `R3D.Camera`, use
   `R3D.BeginEx` in place of `R3D.Begin`.
   Draw text after `R3D.End` so it stays on top.
4. **Close.** Call `(R3D.DestroyLight light)` and `(R3D.UnloadMesh mesh)`
   while the context is alive. Then call `(R3D.Close)` and `(CloseWindow)`.

Both modules define `DrawMesh`. Keep the `R3D.` prefix for an `R3D.Mesh`.
The [binding reference](raylib-api.md) covers handles and shared types.

## Change one setting

After `R3D.Init`, edit a snapshot of the current environment to preserve
the other settings. Call `(enable-bloom)` once before the loop.

```clojure
(include "raylib/r3d.slarp")

(defn enable-bloom []
  (let [env (R3D.environment)]
    (do (R3D.EnvBloom.set-mode! (R3D.Environment.bloom &env) R3D.BLOOM_ADDITIVE)
        (R3D.set-environment! env))))
```

`(R3D.ENVIRONMENT_BASE)` builds a fresh environment. Its SSGI
`normalRejection` is currently `1.0`. R3D 0.11.0 starts with `0.0`.
