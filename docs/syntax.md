# Syntax

A program is a list of forms in parentheses. `;` starts a comment. The compiler skips a first line
that starts with `#!`, so a program can be a script, and
[one more line](scripts.md#without-slarp-in-your-path) that is for `sh`. A function may use one that is defined
further down. Only data types must
come before the types that contain them.

## Top level

| Form | Does |
| --- | --- |
| `(defn name [a b] body)` | Defines a function |
| `(sig name (Fn [Int Int] Int))` | Gives its type. [Optional](functions.md#types-are-inferred) |
| `(def name 0)` | Mutable global. Starts with a number, character or `Bool` literal |
| `(def name (static T n))` | Room for `n` values of `T`, zeroed. `name` is a `(Ptr T)` |
| `(def name (static T n 4096))` | The same, at an address that is a multiple of 4096. Any power of two works, but macOS never aligns to more than 16384, and a larger number gives no error there |
| `(deftype Name ...)` | [Struct or sum type](data-types.md) |
| `(deftype (Name a b) ...)` | [Generic](data-types.md#generic-types) struct or sum type |
| `(implement drop Name function)` | Calls the function when a value of that type [is dropped](ownership.md#run-code-when-a-value-is-dropped) |
| `(implement + Name function)` | Lets [an operator](data-types.md#operators) work on that type. Also `-`, `*`, `/` and `mod`, and `swizzle` for [several fields at once](data-types.md#a-field-by-its-name) |
| `(register name (Fn [Int] Int) "c_name")` | [C function](c.md). Without a string it has the same name, [without the module](modules.md#c-functions) |
| `(asm "text")` | [Assembler outside any function](memory.md#outside-a-function) |
| `(on-gpu name "sqrt")` | A [shader](gpu.md#without-the-modules) has an instruction for this function. With `"own"`, each call has [this `static`](gpu.md#memory-of-one-call) for itself |
| `(export name "c_name")` | [Lets C call](c.md#export-a-function) the function. Without a string by the same name, without the module |
| `(include "file.slarp")` | Reads that file here |
| `(include-safe "file.slarp")` | The same, for a file you do not trust: [it cannot reach memory, files or programs](safe-code.md) |
| `(defmodule Name ...)` | [Module](modules.md): puts `Name.` in front of what is defined inside |
| `(use Name)` | Lets you leave that prefix out, in this file or this module |
| `(private name)` | In a module: only the module can name it |
| `(opaque Name)` | In a module: others can name this type, and [only the module can make one or look inside](modules.md#opaque-types) |
| `(sealed)` | In a module: [nothing outside its brackets adds to it](modules.md#sealed) |
| `(offer name)` | Lets [safe code](safe-code.md#what-it-can-call) call that function, though it reaches the outside world |
| `(concurrent name)` | Says that a function, a type or a `static` is fine on [several threads](concurrency.md#what-the-compiler-believes) at once |
| `(defmacro name [a b] body)` | [Macro](macros.md): a function that runs in the compiler, on code |
| `(defndynamic name [a b] body)` | A function that macros can call |
| `(do ...)` | The top-level forms inside it. [For macros](macros.md#at-the-top-level) |

`main` takes nothing and returns the exit code, an `Int`. It can also
[take arguments](c.md#command-line-arguments).

Slarp looks for an included file next to the file that includes it, then in `std/`, and then in `modules/`. It reads each
file once, however often it is included. In a name such as `String.append`, the part before the dot
is the [module](modules.md).

## Types

| Type | Values |
| --- | --- |
| [Numbers](#numbers) | `42` `-1i16` `1.5` `3e-4f32` |
| `Byte` | 0 to 255: `\a` `\space` `\newline` `\tab` `\return` |
| `Bool` | `true` `false` |
| `Unit` | `()`, for functions that have nothing to return |
| [Vectors](vectors.md#the-types), such as `Float32x4` | `(Float32x4.init 1f32 2f32 3f32 4f32)`, `(Bytex16.splat \a)` |
| `(Array T)` | `[1 2 3]` `[]` |
| `(Ref T)` | `&x`, a [borrowed](ownership.md#borrow) value |
| `(Fn [A B] R)` | `(fn [a b] ...)`, or the name of a function |
| `(Ptr T)` | [Raw memory](memory.md#raw-memory). `"text\n"` is a `(Ptr Byte)` that ends in a 0 byte |

In a string, `\n`, `\r`, `\t`, `\"` and `\\` are escapes. So is `\e`, the byte 27 that starts the codes of a terminal, as in `"\e[31mred\e[0m"`.

## Numbers

`42` is an `Int` and `1.5` a `Float64`. Use a suffix to pick a width, as in
`42u16` or `1.5f32`. Arithmetic keeps that type. Use `(cast Float64 n)` to
convert an integer before dividing if you want a fractional result.

See [Numbers](numbers.md) for all the suffixes, conversions and overflow rules.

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
| `(replace! place value)` | What was in that [field or element of a local](ownership.md#take-something-out), where `value` is now |
| `(and a b)` `(or a b)` | `Bool`. `b` is only evaluated if needed |
| `(match x ...)` `(match-ref r ...)` | [The case that fits](data-types.md#match) |
| `(the T x)` | `x`, which must be a `T` |
| `(show &x)` | [The value of `x` as text](data-types.md#show), an `(Array Byte)` |
| `(str "a" n &x)` | [All of these as one text](data-types.md#str) |
| `(cast T x)` | The number `x` [converted to numeric type `T`](numbers.md#overflow-limits-and-conversions), or each lane of a [vector](vectors.md#other-lanes) |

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

All take two arguments, except `not` and `bit-not`.

| Operators | On |
| --- | --- |
| `+` `-` `*` `/` | Two numbers of the same type |
| `mod` | Two integers of the same type |
| `bit-and` `bit-or` `bit-xor` `bit-shift-left` `bit-shift-right` | Two integers of the same type |
| `bit-not` | One integer |
| `=` `/=` `<` `<=` `>` `>=` | Two numbers of the same type or two `Bool` values |
| `and` `or` `not` | `Bool` |

Arithmetic keeps the operand type. Integer addition, subtraction and multiplication
wrap at its width. Integer division rounds towards zero, so `(/ -7 2)` is `-3` and
`(mod -7 2)` is `-1`. An integer divided by zero [stops the program](errors.md#when-it-runs), and a float does not.
Avoid dividing the smallest signed integer by `-1`: [safe code](safe-code.md) stops the program there, but
in other code the result is not defined.

`+`, `-`, `*`, `/` and the `bit-` operators also work on [vectors](vectors.md#operators), lane by lane.

The `bit-` operators work on the bits of an integer of any width, and keep its type.
`bit-shift-right` copies the sign of a signed integer into the bits that come free, and
puts zeroes there for an unsigned one. The number of places is counted modulo the width:
shifting an `Int` by 64 shifts it by 0, and shifting it by -1 shifts it by 63. Masks read best in
[hexadecimal](numbers.md#choose-a-type).

```clojure
(include "std.slarp")

(def readable 0x4)
(def writable 0x2)

(defn main []
  (let [mode (bit-or readable writable) color 0xFF8800]
    (do (print-int (bit-and mode writable)) (print " ")              ; is that bit set?
        (print-int (bit-and mode (bit-not writable))) (print " ")    ; without it
        (print-int (bit-and (bit-shift-right color 8) 0xFF)) (print " ") ; the middle byte
        (print-int (bit-shift-left 1 10))
        (println "")
        0)))
```

```text
2 4 136 1024
```

Floats use IEEE 754 single or double precision. `(/ 3.0 2.0)` gives `1.5`,
`(/ 1.0 0.0)` gives infinity and `(/ 0.0 0.0)` gives NaN. Of the comparisons,
only `/=` is true when either operand is NaN.

## Names

A name is anything without whitespace, brackets, quotes or `;`. You cannot redefine built-in
forms and operators: if you define `mod`, `(mod a b)` still means the built-in.
The exceptions are [`show`](data-types.md#show) and [`str`](data-types.md#str): if you
define one, or a local has that name, it means yours. A local can shadow any other name.

A name cannot start with `'`, `` ` `` or `%`, because these have a meaning
[in macros](macros.md#templates). A name cannot start with a dot either, because `slarp eval` and `slarp test` use such names for the functions
that they add to a program. `(.x v)` is [field `x` of `v`](data-types.md#a-field-by-its-name), and a word of a command can start with a dot too, as in `(sh ls .git)`. For what a name refers to, with or without a dot in it, see
[Modules](modules.md#what-a-name-means).
