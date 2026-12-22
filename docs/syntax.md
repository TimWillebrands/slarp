# Syntax

A program is a list of forms in parentheses. `;` starts a comment. Order does not
matter: a function may use one that is defined further down. Only data types must
come before the types that contain them.

## Top level

| Form | Does |
| --- | --- |
| `(defn name [a b] body)` | Defines a function |
| `(sig name (Fn [Int Int] Int))` | Gives its type. [Optional](functions.md#types-are-inferred) |
| `(def name 0)` | Mutable global. Starts as an `Int`, `Byte` or `Bool` literal |
| `(def name (static T n))` | Room for `n` values of `T`, zeroed. `name` is a `(Ptr T)` |
| `(deftype Name ...)` | [Struct or sum type](data-types.md) |
| `(register name (Fn [Int] Int) "c_name")` | [C function](c.md). Without a string it has the same name |
| `(include "file.slarp")` | Reads that file here |
| `(defmodule Name ...)` | [Module](modules.md): puts `Name.` in front of what is defined inside |
| `(use Name)` | Lets you leave that prefix out, in this file or this module |
| `(private name)` | In a module: only the module can name it |
| `(defmacro name [a b] body)` | [Macro](macros.md): a function that runs in the compiler, on code |
| `(defndynamic name [a b] body)` | A function that macros can call |
| `(do ...)` | The top-level forms inside it. [For macros](macros.md#at-the-top-level) |

`main` takes nothing and returns the exit code, an `Int`. It can also
[take arguments](c.md#command-line-arguments).

An included file is looked for next to the file that includes it, then in `std/`. Each
file is read once, however often it is included. A dot in a name such as `String.append`
says which [module](modules.md) it is in.

## Types

| Type | Values |
| --- | --- |
| `Int` | 64-bit signed: `42` `-1` |
| `Byte` | 0 to 255: `\a` `\space` `\newline` `\tab` `\return` |
| `Bool` | `true` `false` |
| `Unit` | `()`, for functions with nothing to say |
| `(Array T)` | `[1 2 3]` `[]` |
| `(Ref T)` | `&x`, a [borrowed](ownership.md#borrow) value |
| `(Fn [A B] R)` | `(fn [a b] ...)`, or the name of a function |
| `(Ptr T)` | [Raw memory](c.md#raw-memory). `"text\n"` is a `(Ptr Byte)` that ends in a 0 byte |

In a string, `\n`, `\t`, `\"` and `\\` are escapes. A literal has at most 18 digits.

`(Byte.to-int b)` and `(Int.to-byte n)` convert. The second keeps the low 8 bits.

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
| `+` `-` `*` `/` `mod` | `Int` |
| `=` `/=` `<` `<=` `>` `>=` | Two `Int`, two `Byte` or two `Bool` |
| `and` `or` `not` | `Bool` |

`/` rounds towards zero, so `(/ -7 2)` is `-3` and `(mod -7 2)` is `-1`. Overflow and
division by zero are not checked. Dividing by zero is undefined: test for it first.

## Names

A name is anything without whitespace, brackets, quotes or `;`. The names of built-in
forms and operators are taken: if you define `mod`, `(mod a b)` still means the built-in.
Other names can be shadowed by a local.

A name cannot start with `'`, `` ` `` or `%`: in front of a form these are
[for macros](macros.md#templates). What a name with or without a dot refers to is in
[Modules](modules.md#what-a-name-means).
