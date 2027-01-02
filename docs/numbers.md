# Numbers

Use `Int` for a count and `Float64` for a fraction. If you need a fractional
answer from two integers, convert both **before** dividing. Once `(/ 181 2)`
has given you `90`, a cast cannot bring back the half.

```clojure
(include "std.slarp")

(defn main []
  (let [grams [90u16 91u16]
        total (Array.reduce &grams 0 (fn [sum g] (+ sum (cast Int @g))))
        count (Array.length &grams)]
    (do (print-int (/ total count)) (println "")
        (print-float (/ (cast Float64 total) (cast Float64 count))) (println "")
        0)))
```

```text
90
90.5
```

The two weights fit in `UInt16`. The sum starts at `0`, an `Int`. The call to
`(cast Int @g)` widens each weight before adding it. `Array.length` also returns
an `Int`.

## Choose a type

A whole number such as `42` is an `Int`. A decimal point or exponent gives
`Float64`, as in `0.5` or `5e-1`. A suffix chooses the type explicitly.

| Bits | Signed | Unsigned | Floating point |
| --- | --- | --- | --- |
| 8 | `Int8` `-128i8` | `UInt8` `255u8` | |
| 16 | `Int16` `-10i16` | `UInt16` `65535u16` | |
| 32 | `Int32` `42i32` | `UInt32` `42u32` | `Float32` `1.5f32` |
| 64 | `Int64` `42i64` | `UInt64` `42u64` | `Float64` `1e-3f64` |

`Int64` and `Int` name the same type. So do `UInt8` and `Byte`. Error messages
use `Int` and `Byte`. For [C functions](c.md#call-a-c-function), use `Int32`
for a C `int`, `Float32` for `float` and `Float64` for `double`.

- `0xFF` is an `Int` written in hexadecimal: `0x`, then 1 to 16 digits in either case. The digits
  give its bits, so `0xffffffffffffffff` is `-1`. It takes no minus sign and no suffix: write
  `(cast UInt16 0xB800)` for another width.
- An unsuffixed integer has at most 18 digits. With a suffix you can write
  `-9223372036854775808i64`, `9223372036854775807i64` or `18446744073709551615u64`.
- A `Float32` or `Float64` literal is the nearest value of its type, however many digits
  you write. A number halfway between two values becomes the one whose last bit is 0, as in C.
- An integer literal must fit its type. Unsigned literals cannot have a minus sign.
- Write a digit on each side of the decimal point and at least one after the
  exponent's optional sign. Both `2f32` and `2.0e+0f32` give the same value.

## Match the operands

Arithmetic and comparisons take two operands of the same type. A literal has a type too:
`1` is an `Int`.

```clojure
(defn main [] (do (+ 2u16 1) 0))
```

```text
x.slarp:1: error: expected UInt16, got Int
```

Write `(+ 2u16 1u16)` to keep the result in `UInt16`. To get a wider result,
widen the operands first, as in `(+ (cast Int 2u16) 1)`. The form `(the T x)`
checks that `x` already has type `T`. Use `(cast T x)` to convert it.

A [generic function](functions.md#generic-functions) can leave the width open.
Here `square` works on a `UInt16` and then on a `Float64`. Each call returns
the same type it received.

```clojure
(include "std.slarp")

(defn square [x] (* x x))

(defn main []
  (let [n 3u16 half 0.5f32]
    (do (print-int (cast Int (square n))) (println "")
        (print-float (square (+ (cast Float64 n) (cast Float64 half)))) (println "")
        (print-uint 18446744073709551615u64) (println "")
        0)))
```

```text
9
12.25
18446744073709551615
```

## Overflow, limits and conversions

The compiler checks integer literals when it reads them.

```clojure
(defn main [] (do 256u8 0))
```

```text
x.slarp:1: error: integer literal out of range for Byte
```

An expression can still overflow. Integer addition, subtraction and multiplication
wrap at the width of the operands. A cast can also change the value.

| Expression | Result | Why |
| --- | --- | --- |
| `(+ 255u8 1u8)` | `0u8` | The sum wraps after 255 |
| `(cast UInt8 300)` | `44u8` | Narrowing keeps the low bits |
| `(cast UInt8 -1i8)` | `255u8` | At equal integer widths the bits stay the same |
| `(cast Int -1i8)` | `-1` | Widening a signed integer extends its sign |
| `(cast Int 255u8)` | `255` | Widening an unsigned integer adds leading zeroes |
| `(cast Int -3.75)` | `-3` | A float rounds towards zero |
| `(cast UInt8 300.5)` | `255u8` | A float outside the integer range stops at the nearest limit |

Casting NaN to an integer gives zero. Converting to a float rounds to the
target precision. For example, adding `1f32` to `16777216f32` gives
`16777216f32` again. A `Float64` can distinguish 16777216 from 16777217.

`(Byte.to-int b)` and `(Int.to-byte n)` do the same conversions as
`(cast Int b)` and `(cast Byte n)`.

A [vector](vectors.md) holds 2 to 16 numbers of one type, for a loop that works on many of them.

See [Operators](syntax.md#operators) for division, remainder and comparisons
with NaN, and [Output](library.md#output-to-stdout-and-stderr) for printing numbers.
