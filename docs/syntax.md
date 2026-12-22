# Syntax

A program is a list of forms in parentheses. `;` starts a comment. Order does not
matter: a function may use one that is defined further down. Only data types must
come before the types that contain them.

## Top level

| Form | Does |
| --- | --- |
| `(defn name [a b] body)` | Defines a function |
| `(sig name (Fn [Int Int] Int))` | Gives its type. [Optional](functions.md#types-are-inferred) |
| `(def name 0)` | Mutable global. Starts with a number, character or `Bool` literal |
| `(def name (static T n))` | Room for `n` values of `T`, zeroed. `name` is a `(Ptr T)` |
| `(deftype Name ...)` | [Struct or sum type](data-types.md) |
| `(register name (Fn [Int] Int) "c_name")` | [C function](c.md). Without a string it has the same name |
| `(include "file.slarp")` | Reads that file here |

`main` takes nothing and returns the exit code, an `Int`. It can also
[take arguments](c.md#command-line-arguments).

An included file is looked for next to the file that includes it, then in `std/`. Each
file is read once, however often it is included. There are no namespaces: a dot in a
name such as `String.append` is only a habit.

## Types

| Type | Values |
| --- | --- |
| [Numbers](#numbers) | `42` `-1i16` `1.5` `3e-4f32` |
| `Byte` | 0 to 255: `\a` `\space` `\newline` `\tab` `\return` |
| `Bool` | `true` `false` |
| `Unit` | `()`, for functions with nothing to say |
| `(Array T)` | `[1 2 3]` `[]` |
| `(Ref T)` | `&x`, a [borrowed](ownership.md#borrow) value |
| `(Fn [A B] R)` | `(fn [a b] ...)`, or the name of a function |
| `(Ptr T)` | [Raw memory](c.md#raw-memory). `"text\n"` is a `(Ptr Byte)` that ends in a 0 byte |

In a string, `\n`, `\t`, `\"` and `\\` are escapes.

## Numbers

Whole numbers default to `Int`. A decimal point or exponent gives `Float64`.
A suffix picks the type, also when the number has no decimal point.

| Bits | Signed | Unsigned | Floating point |
| --- | --- | --- | --- |
| 8 | `Int8` `-128i8` | `UInt8` `255u8` | |
| 16 | `Int16` `-10i16` | `UInt16` `65535u16` | |
| 32 | `Int32` `42i32` | `UInt32` `42u32` | `Float32` `1.5f32` |
| 64 | `Int64` `42i64` | `UInt64` `42u64` | `Float64` `1e-3f64` |

`Int64` is another name for `Int`, and `UInt8` for `Byte`. A plain integer has at most
18 digits. Use `i64` or `u64` for larger literals, up to `9223372036854775807i64` or
`18446744073709551615u64`. An integer literal must fit its type. Write a digit on
both sides of a decimal point, and at least one after an exponent's optional sign.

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

`(cast T x)` converts a number to another numeric type. `(the T x)` checks that
`x` already has that type. There are no implicit conversions.

- A narrower integer keeps the low bits. At equal widths the bits stay the same.
  A wider integer extends the sign of a signed source and adds zeroes for an unsigned one.
  `(Byte.to-int b)` and `(Int.to-byte n)` still work.
- Converting to a float rounds to the target precision.
- A float converted to an integer rounds towards zero and stops at the limits of
  the target type. NaN gives zero. So `(cast UInt8 300.5)` is `255u8`, while
  `(cast UInt8 300)` is `44u8`.

## Control flow

Everything is an expression, and every body is one expression.

| Form | Value |
| --- | --- |
| `(do a b c)` | `c` |
| `(let [x 1 y (+ x 1)] body)` | `body`. Later names see earlier ones |
| `(if test a b)` | `a` or `b`, of the same type |
| `(cond test a test b default)` | The first whose test is true |
| `(when test body)` | `()` |
| `(while test body)` | `()` |
| `(set! name value)` | `()`. Changes a local from `let`, or a global |
| `(and a b)` `(or a b)` | `Bool`. `b` is only evaluated if needed |
| `(match x ...)` `(match-ref r ...)` | [The case that fits](data-types.md#match) |
| `(the T x)` | `x`, which must be a `T` |

```clojure
(include "std.slarp")

(defn collatz [start]
  (let [n start steps 0]
    (do (while (/= n 1)
          (do (set! n (if (= (mod n 2) 0) (/ n 2) (+ (* 3 n) 1)))
              (set! steps (+ steps 1))))
        steps)))

(defn main [] (do (print-int (collatz 27)) (println " steps") 0))
```

```text
111 steps
```

## Operators

All take two arguments, except `not`.

| Operators | On |
| --- | --- |
| `+` `-` `*` `/` | Two numbers of the same type |
| `mod` | Two integers of the same type |
| `=` `/=` `<` `<=` `>` `>=` | Two numbers of the same type or two `Bool` values |
| `and` `or` `not` | `Bool` |

Arithmetic keeps the operand type. Integer addition, subtraction and multiplication
wrap at its width. Integer division rounds towards zero, so `(/ -7 2)` is `-3` and
`(mod -7 2)` is `-1`. Avoid a zero divisor and dividing the smallest signed integer
by `-1`. The compiler does not check these cases.

Floats use IEEE 754 single or double precision. `(/ 3.0 2.0)` gives `1.5`,
`(/ 1.0 0.0)` gives infinity and `(/ 0.0 0.0)` gives NaN. Of the comparisons,
only `/=` is true when either operand is NaN.

## Names

A name is anything without whitespace, brackets, quotes or `;`. The names of built-in
forms and operators are taken: if you define `mod`, `(mod a b)` still means the built-in.
Other names can be shadowed by a local.
