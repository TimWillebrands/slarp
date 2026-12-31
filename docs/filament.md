# Filament

Draw a sky without a window and look at its colour. [Filament](https://github.com/google/filament) draws 3D scenes with
materials and light that follow physics. It opens no window and moves nothing: use [Raylib](raylib.md) for a window
and [Jolt](jolt.md) for motion.

## Build once

Start with [Slarp](start.md#run-your-first-program) in the repository root. Use native arm64 macOS or arm64 Linux.
You need `curl` and `clang++` with C++20.

| On | Install |
| --- | --- |
| macOS | The command line tools of Xcode |
| Ubuntu 24.04 | `clang libc++-dev libc++abi-dev libx11-dev`, and a driver for Vulkan or OpenGL to draw with |

```sh
./slarp filament/build.slarp
```

The first run downloads release 1.82.0 of Filament and checks that it is the right file. Then it makes one shared
library in `build/native/lib`, and compiles the material of the example.

## Draw a sky

Save this as `sky.slarp` in the repository root, and run `./slarp sky.slarp`.

```clojure
(include "filament/filament.slarp")
(use Filament)

(def pixels (static Byte 16384)) ; 64 by 64, 4 bytes each

(defn main []
  (do (assert (Filament.load-default) "build Filament first")
      (let [engine (-> (Engine.Builder.new) (Engine.Builder.build))
            chain (Engine.createSwapChain-headless engine 64u32 64u32 SwapChain.CONFIG_READABLE)
            renderer (Engine.createRenderer engine) view (Engine.createView engine) scene (Engine.createScene engine)
            eye (EntityManager.create (EntityManager.get)) camera (Engine.createCamera engine eye)
            sky (-> (Skybox.Builder.new) (Skybox.Builder.color (Float4.init 1f32 0.5f32 0f32 1f32)) (Skybox.Builder.build engine))]
        (do (Scene.setSkybox scene sky)
            (View.setScene view scene)
            (View.setCamera view camera)
            (View.setViewport view (Viewport.init 0i32 0i32 64u32 64u32))
            (while (not (Renderer.beginFrame renderer chain 0u64)) ())
            (Renderer.render renderer view)
            (Renderer.readPixels renderer 0u32 0u32 64u32 64u32
              (PixelBufferDescriptor.of (BufferDescriptor.borrow pixels 16384) PixelDataFormat.RGBA PixelDataType.UBYTE))
            (Renderer.endFrame renderer)
            (Engine.flushAndWait engine)
            (println-show &(Array.map &[0 1 2] (fn [i] (cast Int (Pointer.get pixels @i)))))
            (Engine.destroy engine)))
      0))
```

It prints red, green and blue, something like `[234 200 60]`. These are not the numbers of the orange in the program: Filament treats the
colours of a scene as light, and converts them to screen colours. `View.setColorGrading` changes that conversion.
Filament writes messages about the graphics card to stderr.

1. **Load.** Check `(Filament.load-default)` before any other call.
2. **Make an engine.** The engine makes everything else. It is null if there is no graphics card that Filament can use.
3. **Describe a scene.** An entity is only a number. Give it a shape with `RenderableManager.Builder`, light with
   `LightManager.Builder` or a place with `TransformManager`, and add it to the scene.
4. **Draw each frame.** Call `Renderer.render` only when `Renderer.beginFrame` is true. If it is false, the screen is behind, and you skip the frame.

## Show a cube in a window

```sh
./slarp raylib/build.slarp raylib
./slarp filament/example.slarp
```

[The example](../filament/example.slarp) turns a red cube in the sun until you press Escape. `./slarp filament/example.slarp once`
needs no window and no Raylib: it draws one frame, prints two pixels and exits with 0 if their colours are right.

To draw in a window of your own program, include `filament/window.slarp`. Give
`(FilamentWindow.surface (Raylib.GetWindowHandle) width height)` to `Engine.createSwapChain`. From then on Filament draws all
of that window. Leave out `BeginDrawing` and `EndDrawing`, and call `Raylib.PollInputEvents` yourself.

## Make a material

A material is a program for the graphics card. Compile it first, with the `matc` of the same release:

```sh
build/filament-dist/filament/bin/matc -a all -p desktop -o paint.filamat paint.mat
```

Start from [`filament/example.mat`](../filament/example.mat). Read the result with `read-file`, and give it to
`Material.Builder.package`. Set its parameters with a function for their type, such as
`(MaterialInstance.setParameter-Float32 red "roughness" 0.5f32)`.
The [guide to materials](https://google.github.io/filament/Materials.html) explains the language.

## Find a call

```sh
./slarp sigs filament/filament.slarp
./slarp look filament/filament.slarp 'Filament.Texture.*'
```

Take the name from the C++ headers, without `filament::`, `filament::gltfio::`, `filament::math::` or `utils::`.
`engine->createScene()` is `(Engine.createScene engine)`.

| C++ | Slarp |
| --- | --- |
| `Engine *`, `Engine &` | `(Ptr Filament.Engine)` |
| `Entity`, `float3`, `mat4f`, `View::BloomOptions` | The struct itself: `Entity`, `Float3`, `Mat4f`, `BloomOptions` |
| `Options o;` | `(BloomOptions.defaults)`, or `X.zero` for one of zeros |
| `new LinearToneMapper()`, `delete` | `(LinearToneMapper.new)`, `(LinearToneMapper.delete mapper)` |
| `Texture::InternalFormat::RGBA8` | `TextureFormat.RGBA8`, the name of the enum itself. The end of `filament.slarp` lists such other names |
| `size_t`, `uint8_t`, `float`, `double` | `Int`, `Byte`, `Float32`, `Float64` |
| `std::chrono` | `Int`, in nanoseconds |
| Callbacks, `void *` | `(Ptr Byte)`. Pass `(Pointer.null)` for none |
| A parameter with a default | There are no defaults here. Pass every parameter |
| A method that changes a struct | It returns the changed struct |

Functions that share a name in C++ get a suffix here: the type that differs, as in `Engine.destroy-Scene` and
`setParameter-Float3`, with an `s` for an array of them, or a word, as in `Camera.setProjection-fov` and
`Texture.setImage-region`. `look` with `Filament.Camera.setProjection*` shows them all.

`Float2` to `Float4` and `Double2` to `Double4` have `+`, `-`, `*` and `/`, for two of them and with a number in either order. `(* a b)` of two `Mat4f`
does `b` first, as in C++, and `(* m v)` is for a `Float4`.

A `LinearToneMapper` is a `ToneMapper`, but its pointer has another type. `(Filament.as Filament.ToneMapper mapper)` is the
cast. Nothing checks that the cast is right.

## Who frees what

These are trusted bindings. Slarp frees a `Builder`, also when you never call `build`. You free the rest.

- Free each object that the engine made with the `Engine.destroy-…` for its type. Free an object before the objects that it uses:
  an entity, then its material instance, then the material. `Engine.destroy` comes last. It also frees what you forgot.
- Filament reads a buffer later, on another thread. `(BufferDescriptor.copy &array)` gives it a copy that it frees.
  `(BufferDescriptor.borrow pointer size)` copies nothing: keep that memory where it is until `Engine.flushAndWait`.
- Call `Engine.flushAndWait` before you use the pixels of `Renderer.readPixels`.

If Filament notices a mistake, it prints the reason and ends the program. An example is destroying a material that still has an instance.

## Not supported

The end of [`filament.slarp`](../filament/filament.slarp) lists the methods that need a C++ class that Slarp cannot make, such as `Engine::getJobSystem`.
The bindings do load glTF, with `AssetLoader` and `ResourceLoader`. They do not have `matc` as a library, or the viewer of Filament.
