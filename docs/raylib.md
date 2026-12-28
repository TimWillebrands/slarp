# Raylib

Draw a gold circle that follows the mouse. Hold the left button to turn it red.

## Build once

Start with [Slarp](start.md#run-your-first-program) in the repository root.
Use native arm64 macOS or arm64 Linux with glibc 2.34 or newer. You need Git,
CMake, pkg-config, C and C++ compilers and OpenGL development files. On Linux
you also need the X11 development packages for GLFW.

Pick one build. The first run downloads the sources into `build/` and
puts the shared libraries in `build/native/lib`.

| For | Run |
| --- | --- |
| Raylib 5.5 | `./slarp raylib/build.slarp raylib` |
| Raylib 5.5 and [R3D](r3d.md) 0.11.0 | `./slarp raylib/build.slarp` |

## Draw a frame

Save this as `mouse.slarp` in the repository root. Run `./slarp mouse.slarp`
with a display. Escape closes the window.

```clojure
(include "raylib/raylib.slarp")
(use Raylib)

(defn frame []
  (let [ink (if (IsMouseButtonDown MOUSE_BUTTON_LEFT) (RED) (GOLD))]
    (do (BeginDrawing)
        (ClearBackground (DARKBLUE))
        (DrawCircleV (GetMousePosition) 20f32 ink)
        (EndDrawing))))

(defn main []
  (do (assert (Raylib.load-default) "build raylib first")
      (InitWindow 640i32 360i32 "Follow the mouse")
      (assert (IsWindowReady) "window unavailable")
      (SetTargetFPS 60i32)
      (while (not (WindowShouldClose)) (frame))
      (CloseWindow)
      0))
```

`(use Raylib)` lets you drop the prefix in this file. Window dimensions are
`Int32` and the radius is `Float32`. Colours such as `(GOLD)` are calls.

## Play a sound

To add a click, put a short `click.wav` in the working directory.

1. Before the loop, call `(InitAudioDevice)`. If `(IsAudioDeviceReady)`
   is true, bind `click` to `(LoadSound "click.wav")` for the whole loop.
2. If `(IsSoundValid click)`, play it with `(PlaySound click)` when
   `(IsMouseButtonPressed MOUSE_BUTTON_LEFT)` is true. That fires once per
   press. `IsMouseButtonDown` stays true every frame you hold the button.
3. After the loop, unload the valid sound with `(UnloadSound click)`
   before `(CloseAudioDevice)`.

See the [binding reference](raylib-api.md) for loading errors and ownership.
