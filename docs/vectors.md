# Vectors

A vector is a value of 16 bytes that holds a few numbers, its lanes. One instruction works on all lanes at
once. Use vectors in a loop over many numbers, such as samples, pixels or the bytes of a text.

```clojure
(include "std.slarp")

(defn dot [xs ys]
  (let [sums (Float32x4.splat 0f32) i 0 n (Array.length xs)]
    (do (while (<= (+ i 4) n)                             ; four at a time
          (do (set! sums (+ sums (* (Float32x4.load xs i) (Float32x4.load ys i))))
              (set! i (+ i 4))))
        (let [sum (Float32x4.sum sums)]
          (do (while (< i n)                              ; and what is left, one by one
                (do (set! sum (+ sum (* @(Array.nth xs i) @(Array.nth ys i))))
                    (set! i (+ i 1))))
              sum)))))

(defn main []
  (do (println-show (dot &[1f32 2f32 3f32 4f32 5f32] &[1f32 1f32 1f32 1f32 10f32]))
      (println-show (Float32x4.init 1f32 2f32 3f32 4f32))
      0))
```

```text
60.0
(Float32x4 1.0 2.0 3.0 4.0)
```

There is nothing else to learn about them as values. A vector is copied like a number, can be in an array, a struct or a closure, and
goes in and out of functions. In a struct it [does not start where C would put it](data-types.md#layout). The types are inferred here too: `dot` is a `(Fn [(Ref (Array Float32)) (Ref (Array Float32))] Float32)`.

Slarp never makes vectors of a loop by itself. What you write is what runs.

## The types

The name says what a lane is and how many there are.

| Lanes | Signed | Unsigned | Floating point | Mask |
| --- | --- | --- | --- | --- |
| 16 | `Int8x16` | `UInt8x16`, `Bytex16` | | `Boolx16` |
| 8 | `Int16x8` | `UInt16x8` | | `Boolx8` |
| 4 | `Int32x4` | `UInt32x4` | `Float32x4` | `Boolx4` |
| 2 | `Int64x2`, `Intx2` | `UInt64x2` | `Float64x2` | `Boolx2` |

`Bytex16` and `UInt8x16` are two names of one type, as `Byte` and `UInt8` are. So are `Intx2` and `Int64x2`. Errors use the first of each two.

## Operators

`+`, `-` and `*` work on each lane, and wrap as [they do for one number](numbers.md#limits-and-conversions). `/` is there for floats.
`bit-and`, `bit-or`, `bit-xor` and `bit-not` work on integers and on masks. `bit-shift-left` and `bit-shift-right` take a vector of integers and one
`Int`, the number of places for all lanes.

Both sides are vectors of the same type. A number does not become a vector by itself: `splat` puts it in all lanes.

```clojure
(defn main [] (do (* (Float32x4.splat 1.5f32) 2) 0))
```

```text
x.slarp:1: error: expected Float32x4, got Int
```

[`slarp check`](errors.md#what-the-compiler-knows) adds `fix: (Float32x4.splat 2.0f32)`. A [generic function](functions.md#generic-functions) works
for vectors too: `(defn square [x] (* x x))`.

## Functions

The rest are functions in the module of the type, such as `Float32x4.sqrt`. `V` is the vector here, `L` a lane.

| Function | Gives | For |
| --- | --- | --- |
| `(V.init a b ...)` | One value for each lane, the first lane first | All |
| `(V.splat x)` | `x` in every lane | All |
| `(V.load xs i)` | The elements of the array from `i` on. `xs` is a `(Ref (Array L))` | Numbers |
| `(V.store! xs i v)` | `()`. Writes the lanes in the array from `i` on | Numbers |
| `(V.lane v 2)` | That lane. The first is 0 | All |
| `(V.set-lane v 2 x)` | `v` with `x` in that lane | Numbers |
| `(V.shuffle a b 0 4 1 5)` | The lanes with these numbers. Those of `b` count on where `a` ends | Numbers |
| `(V.eq a b)` and `ne` `lt` `le` `gt` `ge` | [A mask](#compare-and-choose) | Numbers |
| `(V.select mask a b)` | The lane of `a` where the mask is true, else that of `b` | Numbers |
| `(V.min a b)`, `(V.max a b)` | `(if (< a b) a b)` for each lane, and for `max` with `>`. So if one of the two is NaN, you get `b` | Numbers |
| `(V.abs v)` | Without the sign. The smallest integer stays what it is | With a sign, floats |
| `(V.sqrt v)` | The square roots | Floats |
| `(V.sum v)` | All lanes together, as an `L`. Integers wrap | Numbers |
| `(V.low v)`, `(V.high v)` | The first or second half of the lanes, [twice as wide](#other-lanes) | Up to 32 bits |
| `(V.narrow a b)` | The lanes of two vectors, half as wide | Up to 32 bits |
| `(V.to-bytes v)`, `(V.from-bytes b)` | The same 16 bytes as a `Bytex16`, and back | Numbers but `Bytex16` |

`slarp look x.slarp 'Float32x4.*'` lists them with their types. Your own go in the same module: after
`(defmodule Float32x4 (defn dot [a b] (sum (* a b))))` there is a `Float32x4.dot`.

- `load` and `store!` check their index. If one of the lanes is outside the array,
  [the program stops](errors.md#when-it-runs), as with `Array.nth`. A raw pointer to a vector works with `Pointer.get`, at any address.
- The number of a lane is part of the instruction, so it is a literal. For one that you only know later, `store!` the vector in an array.
- `sum` of four floats is `(+ (+ a c) (+ b d))`, on every processor. That can differ in the last digits from adding them in order.

## Compare and choose

`=` and `<` give one `Bool`, and an `if` wants one. Two vectors have an answer for each lane. That is a mask, and the functions that make one have other
names.

```clojure
(include "std.slarp")

; Where is the first c in s? The length of s if there is none.
(defn find [s c]
  (let [wanted (Bytex16.splat c) i 0 n (Array.length s) at 16]
    (do (while (and (= at 16) (<= (+ i 16) n))
          (do (set! at (Boolx16.first (Bytex16.eq (Bytex16.load s i) wanted)))
              (set! i (+ i at))))
        (while (and (< i n) (/= @(Array.nth s i) c)) (set! i (+ i 1)))
        i)))

(defn main []
  (let [v (Int32x4.init 5i32 -3i32 8i32 -1i32) none (Int32x4.splat 0i32) low (Int32x4.lt v none)]
    (do (println-show low)
        (println-show (Boolx4.any low))
        (println-show (Int32x4.select low none v))
        (println-show (find &(String.from-cstr "a text of more than sixteen bytes, with a comma") \,))
        0)))
```

```text
(Boolx4 false true false true)
true
(Int32x4 5 0 8 0)
33
```

| Function | Gives |
| --- | --- |
| `(Boolx4.any m)`, `(Boolx4.all m)` | One `Bool`: is a lane true, are all of them |
| `(Boolx4.first m)` | The number of the first lane that is true, or 4 if there is none |

A mask also has `init`, `splat` and `lane`, and the operators `bit-and`, `bit-or`, `bit-xor` and `bit-not`. All vectors with the same number of lanes
have the same mask: what `Float32x4.lt` gives fits in `Int32x4.select`.

## Other lanes

`(cast Int32x4 v)` converts each lane as [`cast` does for one number](numbers.md#limits-and-conversions). The number of lanes stays the same, so it goes between `Float32x4`,
`Int32x4` and `UInt32x4`, for example. For lanes of another width there are `low`, `high` and `narrow`.

```clojure
(include "std.slarp")

(sig middle (Fn [UInt16x8 UInt16x8] UInt16x8))
(defn middle [x y] (bit-shift-right (+ x y) 1))

; The average of two rows of pixels, without a sum that does not fit in a byte.
(defn average [a b]
  (Bytex16.narrow (middle (Bytex16.low a) (Bytex16.low b))
                  (middle (Bytex16.high a) (Bytex16.high b))))

(defn main []
  (let [v (average (Bytex16.splat 250u8) (Bytex16.splat 100u8))]
    (do (println-show (Bytex16.lane v 0))
        (println-show (cast Int32x4 (Float32x4.init 1.9f32 -1.9f32 1e20f32 0f32)))
        0)))
```

```text
175
(Int32x4 1 -1 2147483647 0)
```

`narrow` keeps the low bits of an integer, as a cast does. `middle` has a `sig` because of the shift: for an `x` of which nothing is known, `(bit-shift-right x 1)` is
about an `Int`, as `1` is one.

## On each processor

All results are the same everywhere, to the last bit but for which NaN you get. Where a processor lacks an instruction, Slarp writes a few others.

| Processor | Needs |
| --- | --- |
| ARM, 64 bits | Nothing: every one of them has vectors. In a kernel, [turn the registers on](freestanding.md#floats-and-vectors) first, and mind the address |
| x86-64 | SSE4.2, the level that is called x86-64-v2. Only for a program that uses vectors. `slarp` itself is one, and `std/` has none |
| [WebAssembly](webassembly.md) | An engine with vectors of 128 bits, as every browser has since 2023 |

On an M4 Pro, `dot` above takes a quarter of the time of a loop with `Array.nth`, and `find` a ninth. Measure yours: a loop that waits for memory or for the
result of the step before gains less.

## What there is not

- Vectors of 32 or 64 bytes, and vectors whose size depends on the processor. A value has one size, also in a struct or a file.
- Shuffles by lanes that are only known when the program runs, additions that stop at the limit, and `(+ (* a b) c)` that rounds once.
- Vectors in a call of C. An [exported](c.md#export-a-function) function cannot take one. Nothing refuses one in a `register`, but Slarp does not promise that C finds it
  where it looks. Pass a pointer: `(Pointer.to &v)`, or `(Array.unsafe-raw &xs)` for the array that you load from.
- `(def x (Float32x4.init ...))`: a `def` takes a literal. `(def x (static Float32x4 4))` is memory for four of them.
