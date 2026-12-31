# Jolt

Drop a ball on a floor and print where it comes to rest. [Jolt](https://github.com/jrouwe/JoltPhysics) works out
how things move and hit each other. It draws nothing: use [Raylib](raylib.md) or [Filament](filament.md) for that.

## Build once

Start with [Slarp](start.md#run-your-first-program) in the repository root. Use macOS or Linux, on an arm64 or an x86-64.
You need Git, CMake and a C++ compiler.

```sh
./slarp jolt/build.slarp
```

The first run downloads the sources into `build/`, and puts the shared library in `build/native/lib`. On a Mac the library is for both processors.
For Windows, run `./slarp jolt/build.slarp windows-x64` on macOS or Linux, with MinGW-w64 for x86-64 installed. That makes `joltc.dll`, which needs no other
file. An x86-64 processor needs SSE 4.2, which all of them have since 2011.

The library is Jolt 5.7.0 with [JoltC](https://github.com/amerkoleci/joltc), which gives it functions for C.

## Drop a ball

Save this as `ball.slarp` in the repository root, and run `./slarp ball.slarp`.

```clojure
(include "jolt/jolt.slarp")
(use Jolt)

; One layer for all, in which everything can hit everything.
(defn system []
  (let [layers (BroadPhaseLayerInterfaceTable.Create 1u32 1u32) pairs (ObjectLayerPairFilterTable.Create 1u32)]
    (do (BroadPhaseLayerInterfaceTable.MapObjectToBroadPhaseLayer layers 0u32 0u8)
        (ObjectLayerPairFilterTable.EnableCollision pairs 0u32 0u32)
        (PhysicsSystem.Create &(PhysicsSystemSettings.init 64u32 0u32 64u32 64u32 0u32 layers pairs
                                 (ObjectVsBroadPhaseLayerFilterTable.Create layers 1u32 pairs 1u32))))))

(defn add [bodies shape y motion]
  (let [settings (BodyCreationSettings.Create3 shape &(Vec3.init 0f32 y 0f32) &(Quat.init 0f32 0f32 0f32 1f32) motion 0u32)
        id (BodyInterface.CreateAndAddBody bodies settings Activation.Activate)]
    (do (BodyCreationSettings.Destroy settings) (Shape.Destroy shape) id)))

(defn main []
  (do (assert (Jolt.load-default) "build Jolt first")
      (RegisterDefaultAllocator) (CreateFactory) (RegisterTypes)
      (let [world (system) bodies (PhysicsSystem.GetBodyInterface world)
            memory (TempAllocator.CreateDefault) jobs (JobSystemThreadPool.Create &(JobSystemThreadPoolConfig.zero))
            floor (add bodies (Jolt.as Jolt.Shape (BoxShape.Create &(Vec3.init 9f32 1f32 9f32) DEFAULT_CONVEX_RADIUS)) -1f32 MotionType.Static)
            ball (add bodies (Jolt.as Jolt.Shape (SphereShape.Create 0.5f32)) 5f32 MotionType.Dynamic)]
        (do (while (BodyInterface.IsActive bodies ball)
              (assert (= (PhysicsSystem.Update world (/ 1f32 60f32) 1i32 memory jobs) PhysicsUpdateError.None) "update"))
            (print-float (cast Float64 @(Vec3.y &(BodyInterface.GetPosition bodies ball))))
            (println "")))
      0))
```

It prints a height just under `0.5`, the radius of the ball. Jolt lets bodies sink into each other by up to 2 cm,
so that they stay in contact.

1. **Start.** Check `(Jolt.load-default)` before any other call. Then call `RegisterDefaultAllocator`,
   `CreateFactory` and `RegisterTypes`, in that order, once.
2. **Choose layers.** Each body is in an object layer. The filters say which layers can hit each other. Put the bodies that never
   move in a separate layer, as [the example](../jolt/example.slarp) does, so that Jolt does not compare them with each other.
3. **Step.** Call `PhysicsSystem.Update` with the same small time each step, whatever the frame rate is.
   A body that lies still goes to sleep. `IsActive` is then false.

## Compile for another system

The same program compiles for each system: `./slarp com ball.slarp --target windows-x64`, or `linux-x64`, `linux`, `macos-universal`.
`load-default` looks for `build/native/lib` from the working directory. Put the library next to your program, and call `(Jolt.load "libs/joltc.dll")` with its path
instead. Both return false if they cannot load the library.

## Find a call

```sh
./slarp sigs jolt/jolt.slarp
./slarp look jolt/jolt.slarp 'Jolt.BodyInterface.*'
```

Take the name from `joltc.h`. `JPH_BodyInterface_GetPosition` is `Jolt.BodyInterface.GetPosition`, and
`JPH_MotionType_Dynamic` is `Jolt.MotionType.Dynamic`.

| C | Slarp |
| --- | --- |
| `JPH_Body *` and other handles | `(Ptr Jolt.Body)` |
| `const JPH_Vec3 *` and other structs to read | `(Ref Jolt.Vec3)`, as in `&(Vec3.init 0f32 1f32 0f32)` |
| `JPH_Vec3 *result`, when it is the only result | The function returns a `Jolt.Vec3` |
| More than one result | A `Ref` for each. Pass `&at` for a local `at` that starts as `(Vec3.zero)` |
| `JPH_BodyID`, `JPH_ObjectLayer` | `UInt32` |
| `JPH_BroadPhaseLayer` | `Byte` |
| `float`, `int`, enum | `Float32`, `Int32` |
| `void *`, callbacks | `(Ptr Byte)`. Pass `(Pointer.null)` for none |

`X.zero` makes a struct of zeros. Some structs also have `X.Init`, which fills in the defaults of Jolt.

A `BoxShape` is a `Shape`, but its pointer has another type. `(Jolt.as Jolt.Shape box)` is the cast.
Nothing checks that the cast is right.

## Operators

| What | How |
| --- | --- |
| `Vec3`, `Vec4` | `+`, `-`, `*` and `/` of two, and of one and a `Float32` in either order: `(+ place (* speed step))` |
| `Quat` | `(* a b)` turns by `b` first and then by `a`. `(* q v)` turns a `Vec3`, and `(* q k)` is for a `Float32` |
| `Mat4` | `(* a b)` does `b` first. `(* m v)` moves a `Vec3` |

Those of vectors do not call Jolt. To move 100,000 points a step took 0.2 ms on an M4 Pro, and 3.8 ms with functions such as `Vec3.Add`.

## Who frees what

These are trusted bindings: Slarp frees nothing of Jolt, and does not notice if you use something after you destroyed it.

- Call `Destroy` for everything that you `Create`. A shape counts its users, so you can call `Destroy` on it once a body has it.
- Remove a body with `BodyInterface.RemoveAndDestroyBody`. Jolt can use its number again for a new body.
- `PhysicsSystem.Destroy` does not destroy the layers and filters, whatever `joltc.h` says. Destroy them after it.

The program above ends right away, and leaves this to the operating system. [The example](../jolt/example.slarp) frees everything.

## Callbacks

[Export](c.md#export-a-function) a function with the C signature and pass `(Pointer.of touched)`. Collect the functions of a
listener in its struct, such as `ContactListener_Procs`, with `(Pointer.null)` for those you leave out.
Give that to `ContactListener.SetProcs`, which copies it.

Jolt has one such table for each type of listener or filter, and not one for each listener. A second `SetProcs` also changes the
listeners that you have, so call it between steps. To tell listeners apart, give each `Create` a different pointer: every callback gets it as its first argument.

A contact listener runs on the threads of the job system, more than one at a time. Say `(concurrent (entry touched))`
of such a function: then the compiler refuses [a data race](concurrency.md#what-the-compiler-believes) in it. What such a function writes to for one call, such as
the `ContactSettings`, it takes as a `(Ptr ...)` and not as a `(Ref ...)`. Avoid allocation there. `jolt/test.slarp` has a contact listener, a collector and a debug renderer.
