# What the compiler rejects

These are tests: `./nob.slarp test` runs every program here. The compiler has to reject most of them,
with exactly this message on this line. It has to accept a few, because a rule may not be stricter
than needed.

Every block of Slarp is a whole program, followed by its error. A block with `___` in it is a
frame: each row of the table after it is a program of its own, with `___` replaced by the
first column. The error is on that line.

A row is `program` and `error` in backticks, or `program` and the word accepted, with single
spaces inside the bars and no other backticks. No other line may have a bar. Blocks are of
`clojure` or `text`, and a `text` block comes right after its program. What does not have exactly
this form stops the tests.

What comes after a line `; plugin.slarp` is not in the program, but in a file by that name. For an error in it, the
lines count from there.

## Forms

What the reader and the top level do not take. Only the first line may start with `#!`.

```clojure
___
```

| Program | Error |
| --- | --- |
| `1` | `bad top-level form` |
| `#!` | accepted |
| `(nope)` | `unknown top-level form: nope` |
| `(def x (f))` | `def needs a literal or (static T n)` |
| `(def x (static Int 0))` | `bad static` |
| `(def x (static Int 4 4096))` | accepted |
| `(def x (static Int 4 1))` | accepted |
| `(def x (static Int 4 4294967296))` | accepted |
| `(def x (static Int 4 8589934592))` | `bad static` |
| `(def x (static Int 4 24))` | `bad static` |
| `(def x (static Int 4 0))` | `bad static` |
| `(def x (static Int 4 -8))` | `bad static` |
| `(def x (static Int 4 8 8))` | `def needs a literal or (static T n)` |
| `(def n 8) (def x (static Int 4 n))` | `def needs a literal or (static T n)` |
| `(defmacro page [] 4096) (def x (static Int 4 (page)))` | accepted |
| `(sig f Int)` | `expected (Fn [args] ret)` |
| `(sig f (Fn [Unit] Int))` | `bad type` |
| `(sig f (Fn [] (Ptr Unit)))` | `bad type` |
| `(sig f (Fn [] Int))` | `sig without defn: f` |
| `(def f 1) (defn f [] 1)` | `already defined: f` |
| `(defn .f [] 1) (defn main [] 0)` | `a name cannot start with a dot: .f` |
| `(defn main [] (.f))` | `a name cannot start with a dot: .f` |
| `(def x 1) (defn main [] .x)` | `a name cannot start with a dot: .x` |
| `(defn f. [] 0) (defn main [] (f.))` | accepted |
| `(defn f [x] x) (defn f [y] y)` | `already defined: f` |
| `(defn bit-not [x] 99) (defn main [] (bit-not 6))` | `already defined: bit-not` |
| `(defn mod [a b] 1) (defn main [] (mod 5 6))` | `already defined: mod` |
| `(def true 0) (defn main [] 0)` | `already defined: true` |
| `(register not (Fn [Int] Int) "labs") (defn main [] 0)` | `already defined: not` |
| `(defmodule Pointer (defn at [x y] 99)) (defn main [] (Pointer.at 5 6))` | `already defined: Pointer.at` |
| `(defmodule M (defn not [x] 5)) (defn main [] (M.not 6))` | accepted |
| `(defn f x 1)` | `bad parameters` |
| `(sig f (Fn [] Int)) (defn f [x] 1)` | `parameters do not match sig` |
| `(sig f (Fn [] Int)) (defn f [] 1) (defn f [] 1)` | `already defined: f` |
| `(sig f (Fn [] (Ptr Byte))) (defn f [] "\q")` | `unknown string escape` |
| `(sig f (Fn [] (Ptr Byte))) (defn f [] "\n\t\e\"\\")` | accepted |

```clojure

"abc
```

```text
x.slarp:2: error: unclosed string
```

```clojure
#!/usr/bin/env slarp
(nope)
```

```text
x.slarp:2: error: unknown top-level form: nope
```

```clojure
(def x 1)
#!/usr/bin/env slarp
```

```text
x.slarp:2: error: bad top-level form
```

```clojure
#!/usr/bin/env slarp
(def x 1)
```

```clojure
(def x 1)
(def x 2)
```

```text
x.slarp:2: error: already defined: x
```

## Expressions

```clojure
(register f (Fn [Int] Unit)) (def g 1) (def s (static Int 4)) (sig main (Fn [Int] Int))
(defn main [p] ___)
```

| Program | Error |
| --- | --- |
| `true` | `expected Int, got Bool` |
| `"s"` | `expected Int, got (Ptr Byte)` |
| `()` | `expected Int, got Unit` |
| `nope` | `unbound symbol: nope` |
| `f` | `expected Int, got (Fn [Int] Unit)` |
| `(nope 1)` | `unknown function: nope` |
| `(g)` | `unknown function: g` |
| `((f) 1)` | `wrong number of arguments: f` |
| `(1 2)` | `expected a function, got Int` |
| `(p 2)` | `expected a function, got Int` |
| `(() 2)` | `expected a function, got Unit` |
| `[1]` | `expected Int, got (Array Int)` |
| `[]` | `expected Int, got (Array _)` |
| `(do (f) 1)` | `wrong number of arguments: f` |
| `(do (f \a) 1)` | `expected Int, got Byte` |
| `(+ 1 2 3)` | `wrong number of arguments: +` |
| `(+ 1 \a)` | `expected Int, got Byte` |
| `(if 1 2 3)` | `expected Bool, got Int` |
| `(if true 2 \a)` | `expected Int, got Byte` |
| `(cond true 2)` | `cond needs a default` |
| `(do (while 1 ()) 1)` | `expected Bool, got Int` |
| `(do (and true 1) 1)` | `expected Bool, got Int` |
| `(do (= "a" "b") 1)` | `cannot compare (Ptr Byte)` |
| `(do (= 1 \a) 1)` | `expected Int, got Byte` |
| `(do (let [x 1] (set! x true)) 1)` | `expected Int, got Bool` |
| `(let [x] 1)` | `bad let bindings` |
| `(let [x (f 1)] 1)` | `cannot bind Unit` |
| `(do (let [x 1] x) x)` | `unbound symbol: x` |
| `(do (set! p 1) 1)` | `cannot set!: p` |
| `(do (set! s 1) 1)` | `cannot set!: s` |
| `(do (set! g true) 1)` | `expected Int, got Bool` |
| `(Pointer.get 1 2)` | `expected a pointer, got Int` |
| `(do (Pointer.set! s 0 true) 1)` | `expected Int, got Bool` |
| `1234567890123456789` | `integer literal too large` |
| `12ab` | `bad number` |
| `\bogus` | `unknown character name` |

## What the compiler knows

Below an error comes what the compiler knows about it, on lines that start with two spaces.
[`docs/errors.md`](../docs/errors.md#what-the-compiler-knows) says what they are. Everywhere else in this file only the first
line of an error is given, and then the tests do not look at the rest, unless there is a `hint:`. Here it has to be exactly this.

### Names

One letter wrong, the right name in another module, or a name cut short.

```clojure
(defn main [] (let [xs [1 2]] (Array.len &xs)))
```

```text
x.slarp:1: error: unknown function: Array.len
  in: (Array.len &xs)
  near: Array.length (Fn [(Ref (Array a))] Int)
```

```clojure
(deftype Point [x Int y Int])
(defn main [] (Point.innit 1 2))
```

```text
x.slarp:2: error: unknown function: Point.innit
  in: (Point.innit 1 2)
  near: Point.init (Fn [Int Int] Point)
```

```clojure
(defmodule Shop (defn total [a b] (+ a b)))
(defn main [] (total 1 2))
```

```text
x.slarp:2: error: unknown function: total
  in: (total 1 2)
  near: Shop.total (Fn [a a] a)
slarp: there may be errors in more functions than these
```

```clojure
(defn main [] (let [total 1] (+ totla 1)))
```

```text
x.slarp:1: error: unbound symbol: totla
  in: (+ totla 1)
  near: total Int
```

The name of a type, and what a type does not have.

```clojure
(deftype Point [x Int y Int])
(defn main [] (let [p (Point 1 2)] 0))
```

```text
x.slarp:2: error: unknown function: Point
  in: (Point 1 2)
  near: Point.init (Fn [Int Int] Point)
```

```clojure
(deftype Point [x Int y Int])
(defn main [] (let [p (Point.init 1 2)] @(Point.z &p)))
```

```text
x.slarp:2: error: unknown function: Point.z
  in: (Point.z &p)
  Point has init x y
```

```clojure
(def limit 5)
(defn main [] (limit 1))
```

```text
x.slarp:2: error: unknown function: limit
  in: (limit 1)
  limit is a variable: Int
```

Nothing is like it, so nothing is said. A name of three letters or less can be anything.

```clojure
(include "macros.slarp")
(defn cat [x] x)
(defn main [] (car 1))
```

```text
x.slarp:3: error: unknown function: car
  in: (car 1)
```

What the library has is not there without an include.

```clojure
(defn main [] (println "a"))
```

```text
x.slarp:1: error: unknown function: println
  in: (println "a")
  nothing is included: the library is in (include "std.slarp")
```

A private name is never suggested outside its module, but it is inside.

```clojure
(include "macros.slarp")
(defmodule Bank (private secret) (defn secret [] 1) (defn open [] (secret)))
(defn main [] (Bank.secre))
```

```text
x.slarp:3: error: unknown function: Bank.secre
  in: (Bank.secre)
```

```clojure
(defmodule Bank (private secret) (defn secret [] 1) (defn open [] (secre)))
(defn main [] (Bank.open))
```

```text
x.slarp:1: error: unknown function: secre
  in: (secre)
  near: Bank.secret (Fn [] Int)
slarp: there may be errors in more functions than these
```

Nor is what safe code cannot use suggested to safe code.

```clojure
(include-safe "plugin.slarp")
(defn main [] (Guest.go))

; plugin.slarp
(defmodule Guest (defn go [] (Array.unsafe-rav &[1])))
```

```text
plugin.slarp:1: error: unknown function: Array.unsafe-rav
  in: (Array.unsafe-rav &[1])
slarp: there may be errors in more functions than these
```

```clojure
(include-safe "plugin.slarp")
(defn main [] (Guest.go))

; plugin.slarp
(defmodule Guest (defn go [] (Array.lengt &[1])))
```

```text
plugin.slarp:1: error: unknown function: Array.lengt
  in: (Array.lengt &[1])
  near: Array.length (Fn [(Ref (Array a))] Int)
slarp: there may be errors in more functions than these
```

A type, and a variant.

```clojure
(sig f (Fn [Pont] Int))
(deftype Point [x Int])
(defn f [p] 1)
```

```text
x.slarp:1: error: bad type
  in: (Fn [Pont] Int)
  no type is called Pont
  near: Point
```

```clojure
(deftype Shape (Circle [Int]) (Rect [Int Int]) None)
(defn main [] (match (Shape.Circle 1) (Shape.Circel r) r _ 0))
```

```text
x.slarp:2: error: not a pattern for Shape
  in: (Shape.Circel r)
  near: Shape.Circle (Fn [Int] Shape)
```

```clojure
(deftype Shape (Circle [Int]) (Rect [Int Int]) None)
(defn main [] (match (Shape.Circle 1) Shape.None 0 _ 1))
```

```text
x.slarp:2: error: not a pattern for Shape
  in: (match (Shape.Circle 1) Shape.None 0 _ 1)
  near: Shape.None (Fn [] Shape)
  fix: a pattern has ( ) around it: (Shape.None)
```

```clojure
(deftype Shape (Circle [Int]) (Rect [Int Int]) None)
(defn main [] (match (Shape.Circle 1) (Shape.Circle r) r))
```

```text
x.slarp:2: error: match does not cover: Rect
  in: (match (Shape.Circle 1) (Shape.Circle r) r)
  fix: add (Shape.Rect a b) and what it gives, or _ and a value for all the rest
```

A macro runs before the program does.

```clojure
(defn f [] 1)
(defmacro m [] (f))
(defn main [] (m))
```

```text
x.slarp:2: error: unknown function: f, in macro m from x.slarp:3
  in: (f)
  f is there when the program runs: a macro can call a defndynamic
```

A `set!` is only offered what it can change: no function, no parameter, nothing that a `fn` captured.

```clojure
(def total 1)
(defn totals [] 1)
(defn main [] (do (set! totl 5) total))
```

```text
x.slarp:3: error: cannot set!: totl
  in: (set! totl 5)
  near: total Int
```

```clojure
(defn totl2 [] 1)
(defn f [totl3 r] (let [totl4 &5 g (fn [] (do (set! totl 5) totl3))] (g)))
(defn main [] (f 1 2))
```

```text
x.slarp:2: error: cannot set!: totl
  in: (set! totl 5)
slarp: there may be errors in more functions than these
```

Safe code cannot change what is of trusted code, so it does not hear of it.

```clojure
(include-safe "plugin.slarp")
(def counter 0)
(defn main [] (P.go))

; plugin.slarp
(defmodule P (def countr2 1) (defn go [] (do (set! countr 5) 1)))
```

```text
plugin.slarp:1: error: cannot set!: countr
  in: (set! countr 5)
  near: P.countr2 Int
slarp: there may be errors in more functions than these
```

The template of a macro does not see the locals of who calls it, and neither does the caller see those of the template.

```clojure
(defmacro bump [] `(+ totl 1))
(defn main [] (let [total 1] (bump)))
```

```text
x.slarp:2: error: unbound symbol: totl
  in: (+ totl 1)
```

What is private or opaque outside a module is not named there. Inside it is.

```clojure
(defmodule Box
  (sealed)
  (opaque T)
  (deftype T (Secret [Int]) (Hidden [Int]))
  (defn make [] (T.Secret 1)))
(defn main [] (match (Box.make) (Other x) x _ 0))
```

```text
x.slarp:6: error: not a pattern for Box.T
  in: (Other x)
```

```clojure
(defmodule Box
  (sealed)
  (opaque T)
  (deftype T (Secret [Int]) (Hidden [Int]))
  (defn make [] (T.Secret 1)))
(defn main [] (match (Box.make) (T.Secrt x) x _ 0))
```

```text
x.slarp:6: error: not a pattern for Box.T
  in: (T.Secrt x)
```

```clojure
(defmodule Box
  (sealed)
  (opaque T)
  (deftype T (Secret [Int]) (Hidden [Int]))
  (defn open [t] (match t (Other x) x _ 0))
  (defn make [] (T.Secret 1)))
(defn main [] (Box.open (Box.make)))
```

```text
x.slarp:5: error: not a pattern for Box.T, in Box.open (Fn [Box.T] Int) from x.slarp:7
  in: (Other x)
  Box.T has Secret Hidden
slarp: there may be errors in more functions than these
```

### The number of arguments

```clojure
(defmodule Shop
  (sig total (Fn [Int Int] Int))
  (defn total [a b] (+ a b)))
(defn main [] (Shop.total 1))
```

```text
x.slarp:4: error: wrong number of arguments: Shop.total
  in: (Shop.total 1)
  wants 2: (Fn [Int Int] Int), defined at x.slarp:2
  got 1
```

```clojure
(defn main [] (let [f (fn [x] (+ x 1))] (f 1 2)))
```

```text
x.slarp:1: error: wrong number of arguments: f
  in: (f 1 2)
  wants 1: (Fn [Int] Int)
  got 2
```

```clojure
(defn main [] (+ 1 2 3))
```

```text
x.slarp:1: error: wrong number of arguments: +
  in: (+ 1 2 3)
  wants 2: (Fn [a a] a)
  got 3
  fix: two at a time: (+ (+ a b) c)
```

```clojure
(defn main [] (- 5))
```

```text
x.slarp:1: error: wrong number of arguments: -
  in: (- 5)
  wants 2: (Fn [a a] a)
  got 1
  fix: (- 0 a), or (- 0.0 a) for a Float64: the 0 has the type of a
```

```clojure
(defn main [] (< 1 2 3))
```

```text
x.slarp:1: error: wrong number of arguments: <
  in: (< 1 2 3)
  wants 2: (Fn [a a] Bool)
  got 3
  fix: two at a time: (and (< a b) (< b c))
```

```clojure
(defn main [] (if (< 1 2) 3))
```

```text
x.slarp:1: error: wrong number of arguments: if
  in: (if (< 1 2) 3)
  wants 3: (if test then else)
  got 2
  fix: say what it is otherwise too, or (when test body) if it gives nothing
```

```clojure
(defn main [] (let [x 1] (show &x) x))
```

```text
x.slarp:1: error: wrong number of arguments: let
  in: (let [x 1] (show &x) x)
  wants 2: (let [name value ...] body)
  got 3
  fix: a body is one form: put more of them in a (do ...)
```

```clojure
(deftype Shape (Circle [Int]) None)
(defn main [] (match (Shape.None) (Shape.Circle a b) 0 _ 1))
```

```text
x.slarp:2: error: wrong number of arguments: Shape.Circle
  in: (Shape.Circle a b)
  wants 1: (Fn [Int] Shape), defined at x.slarp:1
  got 2
```

```clojure
(deftype (Pair a b) [l a r b])
(sig f (Fn [(Ref (Pair Int))] Int))
(defn f [p] 1)
```

```text
x.slarp:2: error: wrong number of type arguments: Pair
  in: (Pair Int)
  wants 2: (Pair a b)
```

The library is called `std/`, wherever it is.

```clojure
(include "macros.slarp")
(defn main [] (unless true))
```

```text
x.slarp:2: error: wrong number of arguments: unless
  wants (unless test body), defined at std/macros.slarp:5
  got 1
```

Nesting a shift, or a `-`, would mean something else. And what is there twice would run twice.

```clojure
(defn main [] (bit-shift-left 1 2 3))
```

```text
x.slarp:1: error: wrong number of arguments: bit-shift-left
  in: (bit-shift-left 1 2 3)
  wants 2: (Fn [a a] a)
  got 3
```

```clojure
(defn main [] (- 9 2 3))
```

```text
x.slarp:1: error: wrong number of arguments: -
  in: (- 9 2 3)
  wants 2: (Fn [a a] a)
  got 3
```

```clojure
(defn main [] (if (or true false true false) 1 0))
```

```text
x.slarp:1: error: wrong number of arguments: or
  in: (or true false true false)
  wants 2: (Fn [Bool Bool] Bool)
  got 4
  fix: two at a time: (or (or (or a b) c) d)
```

```clojure
(defn f [] 1)
(defn main [] (if (< 1 (f) 3) 1 0))
```

```text
x.slarp:2: error: wrong number of arguments: <
  in: (< 1 (f) 3)
  wants 2: (Fn [a a] Bool)
  got 3
```

```clojure
(defn main [] (if (/= 1 2 3) 1 0))
```

```text
x.slarp:1: error: wrong number of arguments: /=
  in: (/= 1 2 3)
  wants 2: (Fn [a a] Bool)
  got 3
```

### Types

The part that is wrong and what it is for. There is only a fix if the types say what it is: a `&` or `@` if one of
the two is a reference to the other, a number of another type, a number for a test.

```clojure
(defn main [] (let [x 1] (+ x "s")))
```

```text
x.slarp:1: error: expected Int, got (Ptr Byte)
  in: (+ x "s")
  "s" is argument 2 of +, which takes two of one type
```

```clojure
(sig half (Fn [Int32] Int))
(defn half [x] 1)
(defn main [] (half 7))
```

```text
x.slarp:3: error: expected Int32, got Int
  in: (half 7)
  7 is argument 1 of half (Fn [Int32] Int), defined at x.slarp:1
  fix: 7i32
```

```clojure
(defn main [] (let [x 1 y 2.5] (+ y x)))
```

```text
x.slarp:1: error: expected Float64, got Int
  in: (+ y x)
  x is argument 2 of +, which takes two of one type
  fix: (cast Float64 x)
```

```clojure
(deftype Point [x Int y Int])
(defn main [] (let [p (Point.init 1 2)] @(Point.x p)))
```

```text
x.slarp:2: error: expected (Ref Point), got Point
  in: (Point.x p)
  p is argument 1 of Point.x (Fn [(Ref Point)] (Ref Int)), defined at x.slarp:1
  fix: lend it: &p
```

```clojure
(sig next (Fn [Int] Int))
(defn next [x] (+ x 1))
(defn f [x] (next &(+ x 1)))
```

```text
x.slarp:3: error: expected Int, got (Ref Int)
  in: (next &(+ x 1))
  &(+ x 1) is argument 1 of next (Fn [Int] Int), defined at x.slarp:1
  fix: give it itself, without the &: (+ x 1)
```

```clojure
(sig next (Fn [Int] Int))
(defn next [x] (+ x 1))
(sig f (Fn [(Ref Int)] Int))
(defn f [r] (next r))
```

```text
x.slarp:4: error: expected Int, got (Ref Int)
  in: (next r)
  r is argument 1 of next (Fn [Int] Int), defined at x.slarp:1
  fix: copy it: @r
```

```clojure
(sig next (Fn [Int] Int))
(defn next [x] (+ x 1))
(sig f (Fn [(Ref Bool)] Int))
(defn f [r] (next r))
```

```text
x.slarp:4: error: expected Int, got (Ref Bool)
  in: (next r)
  r is argument 1 of next (Fn [Int] Int), defined at x.slarp:1
```

```clojure
(defn main [] (let [xs [1 2]] (Array.length xs)))
```

```text
x.slarp:1: error: expected a reference, got (Array Int)
  in: (Array.length xs)
  xs is argument 1 of Array.length (Fn [(Ref (Array a))] Int)
  fix: lend it: &xs
```

```clojure
(defn main [] (if 1 2 3))
```

```text
x.slarp:1: error: expected Bool, got Int
  in: (if 1 2 3)
  1 is the test of if
  fix: (/= 1 0)
```

```clojure
(defn main [] (if true 2 "s"))
```

```text
x.slarp:1: error: expected Int, got (Ptr Byte)
  in: (if true 2 "s")
  "s" is a branch of if, and all have one type
```

```clojure
(defn main [] [1 2.5])
```

```text
x.slarp:1: error: expected Int, got Float64
  in: (defn main [] [1 2.5])
  2.5 is element 2, and all have the type of the first
```

```clojure
(sig f (Fn [Int] Bool))
(defn f [x]
  (let [y (+ x 1)]
    (do (+ y 1)
        y)))
```

```text
x.slarp:2: error: expected Bool, got Int
  in: (defn f [x] (let [y (+ x 1)] (do (+ y 1) y)))
  y at x.slarp:5 is the result of f, with its sig at x.slarp:1
```

```clojure
(defn main [] (let [x 1] (x)))
```

```text
x.slarp:1: error: cannot call this
  in: (x)
  x is Int
  fix: leave out the ( ): x
```

```clojure
(defn main [] @5)
```

```text
x.slarp:1: error: expected a reference, got Int
  in: (defn main [] @5)
  fix: leave out the @: 5
```

A long form is cut off: first what is deep inside, then the end.

```clojure
(defn main [] (+ "one" (* (+ 1000000 (- 2000000 3000000)) (+ 4000000 (- 5000000 6000000)))))
```

```text
x.slarp:1: error: expected Int, got (Ptr Byte)
  in: (+ "one" (* (+ 1000000 (- ...)) (+ 4000000 (- ...))))
  "one" is argument 1 of +, which takes two of one type
```

```clojure
(sig f (Fn [Int Int Int Int Int Int Int Int] Int))
(defn f [a b c d e g h i] 1)
(defn main [] (f 100000000000 200000000000 300000000000 400000000000 500000000000 600000000000 700000000000 "eight"))
```

```text
x.slarp:3: error: expected Int, got (Ptr Byte)
  in: (f 100000000000 200000000000 300000000000 400000000000 500000000000 6000...
  "eight" is argument 8 of f (Fn [Int Int Int Int Int Int Int Int] Int), defined at x.slarp:1
```

A literal that is no number of that type stays wrong with a suffix or a cast.

```clojure
(defn main [] (Byte.to-int 300))
```

```text
x.slarp:1: error: expected Byte, got Int
  in: (Byte.to-int 300)
  300 is argument 1 of Byte.to-int (Fn [Byte] Int)
```

```clojure
(defn main [] (Byte.to-int 200))
```

```text
x.slarp:1: error: expected Byte, got Int
  in: (Byte.to-int 200)
  200 is argument 1 of Byte.to-int (Fn [Byte] Int)
  fix: 200u8
```

```clojure
(sig f (Fn [Int8] Int))
(defn f [x] 1)
(defn main [] (f 128))
```

```text
x.slarp:3: error: expected Int8, got Int
  in: (f 128)
  128 is argument 1 of f (Fn [Int8] Int), defined at x.slarp:1
```

A reference to a value without a name is good in a call, but not when it leaves the function.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig len (Fn [(Ref (Array Int))] Int))
(defn len [xs] (Array.length xs))
(defn main [] (len [1 2]))
```

```text
x.slarp:4: error: expected (Ref (Array Int)), got (Array Int)
  in: (len [1 2])
  [1 2] is argument 1 of len (Fn [(Ref (Array Int))] Int), defined at x.slarp:2
  fix: lend it: &[1 2]
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig f (Fn [] (Ref (Array Int))))
(defn f [] [1 2])
```

```text
x.slarp:3: error: expected (Ref (Array Int)), got (Array Int)
  in: (defn f [] [1 2])
  [1 2] is the result of f, with its sig at x.slarp:2
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig f (Fn [(Array Int)] (Ref (Array Int))))
(defn f [xs] xs)
```

```text
x.slarp:3: error: expected (Ref (Array Int)), got (Array Int)
  in: (defn f [xs] xs)
  xs is the result of f, with its sig at x.slarp:2
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype View [r (Ref (Array Int))])
(defn main []
  (let [a [1] v (View.init &a)]
    (do (set! v (View.init [2])) 0)))
```

```text
x.slarp:5: error: expected (Ref (Array Int)), got (Array Int)
  in: (View.init [2])
  [2] is argument 1 of View.init (Fn [(Ref (Array Int))] View), defined at x.slarp:2
```

What has a drop function cannot be copied, and neither can a function, as it can have captured such a value.

```clojure
(deftype File [fd Int]) (defn close [f] ()) (implement drop File close)
(sig f (Fn [(Ref File)] File))
(defn f [r] r)
```

```text
x.slarp:3: error: expected File, got (Ref File)
  in: (defn f [r] r)
  r is the result of f, with its sig at x.slarp:2
```

```clojure
(deftype File [fd Int]) (defn close [f] ()) (implement drop File close)
(sig hold (Fn [(Fn [] Int)] Int))
(defn hold [g] (g))
(defn main []
  (let [f (File.init 1)
        g (fn [] @(File.fd &f))
        h &g]
    (hold h)))
```

```text
x.slarp:8: error: expected (Fn [] Int), got (Ref (Fn [] Int))
  in: (hold h)
  h is argument 1 of hold (Fn [(Fn [] Int)] Int), defined at x.slarp:2
```

A name can be given away if nothing else needs the value.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main [] (let [xs [1 2]] (eat &xs)))
```

```text
x.slarp:4: error: expected (Array Int), got (Ref (Array Int))
  in: (eat &xs)
  &xs is argument 1 of eat (Fn [(Array Int)] Int), defined at x.slarp:2
  fix: give it itself, without the &: xs
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main [] (let [xs [1 2]] (+ (eat &xs) (Array.length &xs))))
```

```text
x.slarp:4: error: expected (Array Int), got (Ref (Array Int))
  in: (eat &xs)
  &xs is argument 1 of eat (Fn [(Array Int)] Int), defined at x.slarp:2
  fix: copy it: @&xs
```

```clojure
(defn main [] (let [xs 5] @xs))
```

```text
x.slarp:1: error: expected a reference, got Int
  in: (let [xs 5] @xs)
  fix: leave out the @: xs
```

### Moves and borrows

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main []
  (let [xs [1 2 3]
        n (eat xs)]
    (+ n (Array.length &xs))))
```

```text
x.slarp:7: error: used after move: xs
  in: (Array.length &xs)
  moved at x.slarp:6: (eat xs)
  fix: there, copy it: @&xs, or let eat take a (Ref (Array Int)), as it only looks at it, and give it &xs
```

In a branch, the one that moved it.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(sig f (Fn [Bool] Int))
(defn f [b]
  (let [xs [1 2 3]
        n (if b
            (eat xs)
            (Array.length &xs))]
    (eat xs)))
```

```text
x.slarp:10: error: used after move: xs
  in: (eat xs)
  moved at x.slarp:8: (eat xs)
  fix: there, copy it: @&xs, or let eat take a (Ref (Array Int)), as it only looks at it, and give it &xs
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main []
  (let [xs [1 2 3]]
    (do (while (< 1 2)
          (eat xs))
        1)))
```

```text
x.slarp:6: error: moved in a loop: xs
  in: (while (< 1 2) (eat xs))
  moved at x.slarp:7: (eat xs)
  fix: there, copy it: @&xs, or let eat take a (Ref (Array Int)), as it only looks at it, and give it &xs
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(defn main []
  (let [xs [1 2 3]
        f (fn [] (Array.length &xs))]
    (+ (f) (Array.length &xs))))
```

```text
x.slarp:5: error: used after move: xs
  in: (Array.length &xs)
  moved into the fn at x.slarp:4: (fn [] (Array.length &xs))
  fix: lend it to the fn: (let [c &xs] (fn ...)), with c in it for &xs. If the fn stays longer, give it a copy: @&xs
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main []
  (let [xs [1 2 3]
        first (Array.nth &xs 0)
        n (eat xs)]
    (+ n @first)))
```

```text
x.slarp:7: error: still borrowed: xs
  in: (eat xs)
  borrowed by first, at x.slarp:6: (Array.nth &xs 0)
  fix: bind a copy: first @(Array.nth &xs 0), and write first for @first, or copy xs: @&xs
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(defn main []
  (let [xs [1 2 3]
        first (Array.nth &xs 0)]
    (do (set! xs [4])
        @first)))
```

```text
x.slarp:5: error: still borrowed: xs
  in: (set! xs [4])
  borrowed by first, at x.slarp:4: (Array.nth &xs 0)
  fix: bind a copy: first @(Array.nth &xs 0), and write first for @first
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig both (Fn [(Ref (Array Int)) (Array Int)] Int))
(defn both [a b] 1)
(defn main []
  (let [xs [1 2 3]]
    (both &xs xs)))
```

```text
x.slarp:6: error: still borrowed: xs
  in: (both &xs xs)
  borrowed by what comes before it, at x.slarp:6: &xs
  fix: copy xs: @&xs
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(defn main []
  @(let [xs [1 2 3]]
     (Array.nth &xs 0)))
```

```text
x.slarp:3: error: reference outlives the value it borrows
  in: (let [xs [1 2 3]] (Array.nth &xs 0))
  it borrows from xs, which ends there: bound at x.slarp:3
  fix: bind xs further out
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig first (Fn [(Array Int)] (Ref Int)))
(defn first [xs] (Array.nth &xs 0))
```

```text
x.slarp:3: error: reference outlives the value it borrows
  in: (defn first [xs] (Array.nth &xs 0))
  it borrows from xs, a parameter, which ends there
  fix: take xs as a (Ref (Array Int)), and write xs for &xs
```

```clojure
(deftype Box [r (Ref Int)])
(defn main []
  (let [a 1
        box (Box.init &a)
        b 2]
    (do (set! box (Box.init &b))
        0)))
```

```text
x.slarp:6: error: reference outlives the value it borrows
  in: (set! box (Box.init &b))
  it borrows from b, bound at x.slarp:5, which ends before box
  fix: bind b before box
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main []
  (let [xs [1 2 3]
        f (fn [] (eat xs))]
    (f)))
```

```text
x.slarp:6: error: cannot move out of a closure: xs
  in: (eat xs)
  fix: copy it: @&xs, or let eat take a (Ref (Array Int)), as it only looks at it, and give it &xs
```

What has a drop function cannot be copied, so that is no way out.

```clojure
(deftype File [fd Int])
(defn close [f] ())
(implement drop File close)
(sig eat (Fn [File] Int))
(defn eat [f] 1)
(defn main []
  (let [f (File.init 3)]
    (+ (eat f) (eat f))))
```

```text
x.slarp:8: error: used after move: f
  in: (eat f)
  moved at x.slarp:8: (eat f)
```

```clojure
(sig f (Fn [Int] Int))
(defn f [x]
  (do (set! x 2) x))
```

```text
x.slarp:3: error: cannot set!: x
  in: (set! x 2)
  x is a parameter
  fix: give it a local of its own: (let [x x] ...)
```

Every value that a local was given is remembered, so an older borrow has its own line.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype View [r (Ref (Array Int))])
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main []
  (let [a [1] b [2]
        v (View.init &a)]
    (do (set! v (View.init &b))
        (eat a)
        (Array.length @(View.r &v)))))
```

```text
x.slarp:9: error: still borrowed: a
  in: (eat a)
  borrowed by v, at x.slarp:7: (View.init &a)
  fix: copy a: @&a
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype View [r (Ref (Array Int))])
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main []
  (let [a [1] b [2]
        v (View.init &a)]
    (do (set! v (View.init &b))
        (eat b)
        (Array.length @(View.r &v)))))
```

```text
x.slarp:9: error: still borrowed: b
  in: (eat b)
  borrowed by v, at x.slarp:8: (View.init &b)
  fix: copy b: @&b
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype View [r (Ref (Array Int))])
(deftype Pair [v View n Int])
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main []
  (let [a [1] b [2]
        p (Pair.init (View.init &a) 1)]
    (do (replace! (Pair.v &p) (View.init &b))
        (eat b)
        @(Pair.n &p))))
```

```text
x.slarp:10: error: still borrowed: b
  in: (eat b)
  borrowed by p, at x.slarp:9: (View.init &b)
  fix: copy b: @&b
```

A copy of `xs` does not help in a `set!` of `xs`, as that needs it to be free too. A copy of the element does.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(defn main []
  (let [xs [1 2 3]
        first (Array.nth &xs 0)]
    (do (set! xs (Array.push-back xs 4))
        @first)))
```

```text
x.slarp:5: error: still borrowed: xs
  in: (Array.push-back xs 4)
  borrowed by first, at x.slarp:4: (Array.nth &xs 0)
  fix: bind a copy: first @(Array.nth &xs 0), and write first for @first
```

What is between two locals that are borrowed counts as borrowed too. Nothing borrows `b` here.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype View [r (Ref (Array Int))])
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main []
  (let [a [1] b [2] c [3]
        v (View.init &a)]
    (do (set! v (View.init &c))
        (eat b)
        (Array.length @(View.r &v)))))
```

```text
x.slarp:9: error: still borrowed: b
  in: (eat b)
  v borrows from a local that is older than b and from one that is newer, and then all in between count
  fix: copy b: @&b
```

Of the arguments that wait, the one that borrows.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig pick (Fn [(Ref (Array Int))] (Ref (Array Int))))
(defn pick [xs] xs)
(sig three (Fn [(Ref (Array Int)) Int (Array Int)] Int))
(defn three [r n xs] n)
(defn main []
  (let [xs [1 2]]
    (three (pick &xs)
           (Array.length &xs)
           xs)))
```

```text
x.slarp:10: error: still borrowed: xs
  in: (three (pick &xs) (Array.length &xs) xs)
  borrowed by what comes before it, at x.slarp:8: (pick &xs)
  fix: copy xs: @&xs
```

The let of who borrows can end first if nothing after it needs that.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main []
  (let [xs [1 2]
        first (Array.nth &xs 0)
        n @first]
    (do (+ n @first)
        (eat xs))))
```

```text
x.slarp:9: error: still borrowed: xs
  in: (eat xs)
  borrowed by first, at x.slarp:6: (Array.nth &xs 0)
  fix: first end the let of first, or copy xs: @&xs
```

Not if something else borrows too, or if the `let` is of a macro.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main []
  (let [xs [1 2]
        r &xs]
    (let [q &xs]
      (do (Array.length q)
          (eat xs)
          0))))
```

```text
x.slarp:9: error: still borrowed: xs
  in: (eat xs)
  borrowed by q, at x.slarp:7: &xs
  fix: copy xs: @&xs
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defmacro with-first [x xs body] `(let [%x (Array.nth %xs 0)] %body))
(defn main []
  (let [xs [1 2]]
    (with-first x &xs (do (+ @x 1) (eat xs)))))
```

```text
x.slarp:7: error: still borrowed: xs
  in: (eat xs)
  borrowed by x, at x.slarp:7: (Array.nth &xs 0)
  fix: copy xs: @&xs
```

If the one that borrows is still needed, it can have a copy. What owns something is lent then.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(defn main []
  (let [xs [[1] [2]]
        first (Array.nth &xs 0)]
    (do (set! xs (Array.push-back xs [4]))
        (Array.length first))))
```

```text
x.slarp:5: error: still borrowed: xs
  in: (Array.push-back xs [4])
  borrowed by first, at x.slarp:4: (Array.nth &xs 0)
  fix: bind a copy: first @(Array.nth &xs 0), and write &first for first
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(defn main []
  (let [xs [[1] [2]]
        first @(Array.nth &xs 0)]
    (do (set! xs (Array.push-back xs [4]))
        (Array.length &first))))
```

All of them, if there are more.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(defn main []
  (let [xs [1 2]
        a (Array.nth &xs 0)
        b (Array.nth &xs 1)]
    (do (set! xs (Array.aset (Array.aset xs 0 @b) 1 @a))
        @(Array.nth &xs 0))))
```

```text
x.slarp:6: error: still borrowed: xs
  in: (Array.aset xs 0 @b)
  borrowed by b, at x.slarp:5: (Array.nth &xs 1)
  fix: bind copies: a @(Array.nth &xs 0) b @(Array.nth &xs 1), and write a for @a and b for @b
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(defn main []
  (let [xs [1 2]
        a @(Array.nth &xs 0)
        b @(Array.nth &xs 1)]
    (do (set! xs (Array.aset (Array.aset xs 0 b) 1 a))
        @(Array.nth &xs 0))))
```

A name that owns something can be given away once, so that one is always lent: `@first` becomes `@&first`.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main []
  (let [xs [[1] [2]]
        first (Array.nth &xs 0)]
    (do (set! xs [])
        (+ (eat @first) (eat @first)))))
```

```text
x.slarp:7: error: still borrowed: xs
  in: (set! xs [])
  borrowed by first, at x.slarp:6: (Array.nth &xs 0)
  fix: bind a copy: first @(Array.nth &xs 0), and write &first for first
```

But not where a copy is no good. A `fn` would take it. The name is for two things, or gets another value. What it points to has a drop
function, or holds a reference. Something else borrows that cannot have a copy. Or the reference goes further than the `let`.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(defn main []
  (let [xs [1 2]
        a (Array.nth &xs 0)]
    (do (set! xs [3])
        ((fn [n] (+ n @a)) 1))))
```

```text
x.slarp:5: error: still borrowed: xs
  in: (set! xs [3])
  borrowed by a, at x.slarp:4: (Array.nth &xs 0)
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(defn main []
  (let [xs [1 2]
        a (Array.nth &xs 0)]
    (do (set! xs [3])
        (let [a 4] (+ a 1)))))
```

```text
x.slarp:5: error: still borrowed: xs
  in: (set! xs [3])
  borrowed by a, at x.slarp:4: (Array.nth &xs 0)
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(defn main []
  (let [ys [1 2]
        xs [1 2]
        a (Array.nth &xs 0)]
    (do (set! xs [3])
        (set! a (Array.nth &ys 1))
        @a)))
```

```text
x.slarp:6: error: still borrowed: xs
  in: (set! xs [3])
  borrowed by a, at x.slarp:5: (Array.nth &xs 0)
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(deftype File [fd Int])
(defn close [f] ())
(implement drop File close)
(defn main []
  (let [xs [(File.init 1)]
        a (Array.nth &xs 0)]
    (do (set! xs [(File.init 3)])
        @(File.fd a))))
```

```text
x.slarp:8: error: still borrowed: xs
  in: (set! xs [(File.init 3)])
  borrowed by a, at x.slarp:7: (Array.nth &xs 0)
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(deftype View [r (Ref (Array Int))])
(defn main []
  (let [ys [1 2]
        xs [(View.init &ys)]
        a (Array.nth &xs 0)]
    (do (set! xs [(View.init &ys)])
        (Array.length @(View.r a)))))
```

```text
x.slarp:7: error: still borrowed: xs
  in: (set! xs [(View.init &ys)])
  borrowed by a, at x.slarp:6: (Array.nth &xs 0)
slarp: there may be errors in more functions than these
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(defn main []
  (let [xs [1 2]
        r &xs
        a (Array.nth &xs 0)]
    (do (set! xs [3])
        (+ @a (Array.length r)))))
```

```text
x.slarp:6: error: still borrowed: xs
  in: (set! xs [3])
  borrowed by a, at x.slarp:5: (Array.nth &xs 0)
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(sig pick (Fn [(Ref (Array Int))] (Ref Int)))
(defn pick [ys]
  (let [xs [1 2]
        a (Array.nth &xs 0)]
    (do (set! xs [3])
        (if (> @a 1) a (Array.nth ys 0)))))
(defn main [] @(pick &[1]))
```

```text
x.slarp:6: error: still borrowed: xs
  in: (set! xs [3])
  borrowed by a, at x.slarp:5: (Array.nth &xs 0)
slarp: there may be errors in more functions than these
```

A local that a `fn` captured is no parameter.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(defn main []
  (let [xs [1 2]
        f (fn [] &xs)]
    (Array.length (f))))
```

```text
x.slarp:4: error: reference outlives the value it borrows
  in: (fn [] &xs)
  it borrows from xs, which the fn captured
  fix: give back a copy, with a @ in front: what comes out is a (Array Int) then
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main []
  (let [xs [1 2]
        r &xs
        f (fn [] (Array.length &xs))]
    (f)))
```

```text
x.slarp:7: error: still borrowed: xs
  in: (fn [] (Array.length &xs))
  borrowed by r, at x.slarp:6: &xs
  fix: lend it to the fn: (let [c &xs] (fn ...)), with c in it for &xs. If the fn stays longer, give it a copy: @&xs
```

A closure that is returned cannot have a reference, but it can have a copy.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn make [xs]
  (let [f (fn [] (Array.length &xs))]
    (do (eat xs) f)))
(defn main [] ((make [1])))
```

```text
x.slarp:6: error: used after move: xs
  in: (eat xs)
  moved into the fn at x.slarp:5: (fn [] (Array.length &xs))
  fix: lend it to the fn: (let [c &xs] (fn ...)), with c in it for &xs. If the fn stays longer, give it a copy: @&xs
slarp: there may be errors in more functions than these
```

```clojure
(deftype File [fd Int]) (defn close [f] ()) (implement drop File close)
(defn main []
  (let [file (File.init 1)
        f (fn [] @(File.fd &file))]
    (+ (f) @(File.fd &file))))
```

```text
x.slarp:5: error: used after move: file
  in: (File.fd &file)
  moved into the fn at x.slarp:4: (fn [] @(File.fd &file))
```

A local cannot be bound before itself, and not before what its value needs.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig same (Fn [(Ref (Array (Fn [] Int)))] (Array (Fn [] Int))))
(defn same [fs] [])
(defn main []
  (let [hooks [(fn [] 1)]]
    (do (set! hooks (same &hooks)) 0)))
```

```text
x.slarp:6: error: reference outlives the value it borrows
  in: (set! hooks (same &hooks))
  it borrows from hooks itself
  (Array (Fn [] Int)) holds functions, and a call that gives those counts as borrowing from all it got
  fix: if these are elements of hooks, copy them to a new array in a loop, as @(Array.nth &hooks i), and set! hooks to that
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype View [r (Ref (Array Int))])
(defn main []
  (let [a [1]
        v (View.init &a)
        n 5
        b [n]]
    (do (set! v (View.init &b)) 0)))
```

```text
x.slarp:8: error: reference outlives the value it borrows
  in: (set! v (View.init &b))
  it borrows from b, bound at x.slarp:7, which ends before v
```

A new array of functions counts as borrowing, although it only has copies in it. What the fix says is accepted.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig same (Fn [(Ref (Array (Fn [] Int)))] (Array (Fn [] Int))))
(defn same [xs] @xs)
(sig keep (Fn [(Array (Fn [] Int))] (Array (Fn [] Int))))
(defn keep [xs] (same &xs))
```

```text
x.slarp:5: error: reference outlives the value it borrows
  in: (defn keep [xs] (same &xs))
  it borrows from xs, a parameter, which ends there
  (Array (Fn [] Int)) holds functions, and a call that gives those counts as borrowing from all it got
  fix: if these are elements of xs, copy them in a loop: @(Array.nth &xs i). Or take xs as a (Ref (Array (Fn [] Int))), and write xs for &xs, if its callers can change
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig same (Fn [(Ref (Array (Fn [] Int)))] (Array (Fn [] Int))))
(defn same [xs] @xs)
(sig keep (Fn [(Array (Fn [] Int))] (Array (Fn [] Int))))
(defn keep [xs]
  (let [out [] i 0]
    (do (while (< i (Array.length &xs))
          (do (set! out (Array.push-back out @(Array.nth &xs i))) (set! i (+ i 1))))
        out)))
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig same (Fn [(Ref (Array (Fn [] Int)))] (Array (Fn [] Int))))
(defn same [xs] @xs)
(defn main []
  (let [xs [(fn [] 1)] out [] i 0]
    (do (while (< i (Array.length &xs))
          (do (set! out (Array.push-back out @(Array.nth &xs i))) (set! i (+ i 1))))
        (set! xs out)
        0)))
```

Only for elements of the same type, that can be copied, and that the author has a name for. A struct shows that it holds a reference.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig make (Fn [(Ref (Array Int))] (Array (Fn [] Int))))
(defn make [xs] [(fn [] @(Array.nth xs 0))])
(sig readers (Fn [(Array Int)] (Array (Fn [] Int))))
(defn readers [xs] (make &xs))
```

```text
x.slarp:5: error: reference outlives the value it borrows
  in: (defn readers [xs] (make &xs))
  it borrows from xs, a parameter, which ends there
  (Array (Fn [] Int)) holds functions, and a call that gives those counts as borrowing from all it got
  fix: take xs as a (Ref (Array Int)), and write xs for &xs
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype File [fd Int]) (defn close [f] ()) (implement drop File close)
(sig same (Fn [(Ref (Array (Fn [] Int)))] (Array (Fn [] Int))))
(defn same [xs] [])
(sig keep (Fn [(Array (Fn [] Int))] (Array (Fn [] Int))))
(defn keep [xs] (same &xs))
(defn main []
  (let [file (File.init 1) xs [(fn [] @(File.fd &file))]]
    (do (set! xs (same &xs)) 0)))
```

```text
x.slarp:6: error: reference outlives the value it borrows
  in: (defn keep [xs] (same &xs))
  it borrows from xs, a parameter, which ends there
  (Array (Fn [] Int)) holds functions, and a call that gives those counts as borrowing from all it got
  fix: take xs as a (Ref (Array (Fn [] Int))), and write xs for &xs
x.slarp:9: error: reference outlives the value it borrows
  in: (set! xs (same &xs))
  it borrows from xs itself
  (Array (Fn [] Int)) holds functions, and a call that gives those counts as borrowing from all it got
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig same (Fn [(Ref (Array (Fn [] Int)))] (Array (Fn [] Int))))
(defn same [xs] @xs)
(defmacro twice [] `(let [xs [(fn [] 1)]] (do (set! xs (same &xs)) 0)))
(defn main [] (twice))
```

```text
x.slarp:5: error: reference outlives the value it borrows
  in: (set! xs~1 (same &xs~1))
  it borrows from xs~1 itself
  (Array (Fn [] Int)) holds functions, and a call that gives those counts as borrowing from all it got
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype View [r (Ref (Array Int))])
(sig views (Fn [(Ref (Array Int))] (Array View)))
(defn views [xs] [(View.init xs)])
(sig all (Fn [(Array Int)] (Array View)))
(defn all [xs] (views &xs))
```

```text
x.slarp:6: error: reference outlives the value it borrows
  in: (defn all [xs] (views &xs))
  it borrows from xs, a parameter, which ends there
  fix: take xs as a (Ref (Array Int)), and write xs for &xs
```

The first holds a reference itself, so there is no call to blame.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig counters (Fn [(Array (Fn [] Int))] (Array (Fn [] Int))))
(defn counters [xs] (let [r &xs] [(fn [] (Array.length r))]))
(sig same (Fn [(Ref (Array (Fn [] Int)))] (Array (Fn [] Int))))
(defn same [xs] @xs)
(sig named (Fn [(Array (Fn [] Int))] (Array (Fn [] Int))))
(defn named [xs] (let [out (same &xs)] out))
```

```text
x.slarp:3: error: reference outlives the value it borrows
  in: (defn counters [xs] (let [r &xs] [(fn [] (Array.length r))]))
  it borrows from xs, a parameter, which ends there
  fix: if these are elements of xs, copy them in a loop: @(Array.nth &xs i). Or take xs as a (Ref (Array (Fn [] Int))), and write xs for &xs, if its callers can change
x.slarp:7: error: reference outlives the value it borrows
  in: (defn named [xs] (let [out (same &xs)] out))
  it borrows from xs, a parameter, which ends there
  (Array (Fn [] Int)) holds functions, and a call that gives those counts as borrowing from all it got
  fix: if these are elements of xs, copy them in a loop: @(Array.nth &xs i). Or take xs as a (Ref (Array (Fn [] Int))), and write xs for &xs, if its callers can change
```

A reference that leaves the function can be a copy instead.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig f (Fn [Int] (Ref (Array Int))))
(defn f [n] (let [xs [n]] &xs))
```

```text
x.slarp:3: error: reference outlives the value it borrows
  in: (let [xs [n]] &xs)
  it borrows from xs, which ends there: bound at x.slarp:3
  fix: give back a copy, with a @ in front: what comes out is a (Array Int) then
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(defn main []
  (Array.length (let [n 1 xs [n]] &xs)))
```

```text
x.slarp:3: error: reference outlives the value it borrows
  in: (let [n 1 xs [n]] &xs)
  it borrows from xs, which ends there: bound at x.slarp:3
```

### What the place wants

A `&` that is missing is an error in the types, but the one about ownership comes first. Its `fix:` is for both.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig len (Fn [(Ref (Array Int))] Int))
(defn len [xs] (Array.length xs))
(sig main (Fn [] Int))
(defn main []
  (let [a [1 2] r &a]
    (+ (len a) (len r))))
```

```text
x.slarp:7: error: still borrowed: a
  in: (len a)
  borrowed by r, at x.slarp:6: &a
  fix: lend it: &a
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(sig main (Fn [] Int))
(defn main []
  (let [xs [1 2] first (Array.nth &xs 0)]
    (do (Array.aset! xs 1 5)
        @first)))
```

```text
x.slarp:5: error: still borrowed: xs
  in: (Array.aset! xs 1 5)
  borrowed by first, at x.slarp:4: (Array.nth &xs 0)
  fix: lend it: &xs
```

`show` has no type to check before.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(sig main (Fn [] Int))
(defn main []
  (let [xs [1 2] first (Array.nth &xs 0)]
    (do (show xs) @first)))
```

```text
x.slarp:5: error: still borrowed: xs
  in: (show xs)
  borrowed by first, at x.slarp:4: (Array.nth &xs 0)
  fix: lend it: &xs
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(sig pick (Fn [] (Fn [Int] Int)))
(defn pick []
  (let [r [1 2]] (fn [k] @(Array.nth r k))))
(sig main (Fn [] Int))
(defn main [] ((pick) 0))
```

```text
x.slarp:4: error: cannot move out of a closure: r
  in: (Array.nth r k)
  fix: lend it: &r
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype View [r (Ref (Array Int))])
(sig view (Fn [(Ref (Array Int))] View))
(defn view [xs] (View.init xs))
(sig f (Fn [(Array Int)] (Fn [] View)))
(defn f [xs] (fn [] (view xs)))
(defn main [] 0)
```

```text
x.slarp:6: error: cannot move out of a closure: xs
  in: (view xs)
```

What cannot be copied can be lent.

```clojure
(deftype File [fd Int]) (defn close [f] ()) (implement drop File close)
(sig look (Fn [(Ref File)] Int))
(defn look [f] 1)
(sig main (Fn [] Int))
(defn main []
  (let [f (File.init 1) r &f]
    (+ (look f) @(File.fd r))))
```

```text
x.slarp:7: error: still borrowed: f
  in: (look f)
  borrowed by r, at x.slarp:6: &f
  fix: lend it: &f
```

What a `do` or a `let` gives goes to the same place.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig len (Fn [(Ref (Array Int))] Int))
(defn len [xs] (Array.length xs))
(sig main (Fn [] Int))
(defn main []
  (let [a [1 2] r &a]
    (+ (len (do 1 a)) (len r))))
```

```text
x.slarp:7: error: still borrowed: a
  in: (do 1 a)
  borrowed by r, at x.slarp:6: &a
  fix: lend it: &a
```

One branch of an `if` is not enough.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig len (Fn [(Ref (Array Int))] Int))
(defn len [xs] (Array.length xs))
(sig main (Fn [] Int))
(defn main []
  (let [a [1 2] r &a]
    (+ (len (if true a [3])) (len r))))
```

```text
x.slarp:7: error: still borrowed: a
  in: (if true a [3])
  borrowed by r, at x.slarp:6: &a
```

The branches have to agree, but on what the place wants.

```clojure
(sig f (Fn [Int] Int))
(defn f [x] x)
(sig g (Fn [(Ref Int)] Int))
(defn g [x] 1)
(defn main [] (let [n 1] (f (if true &n n))))
```

```text
x.slarp:5: error: expected (Ref Int), got Int
  in: (if true &n n)
  n is a branch of if, and all have one type
```

```clojure
(sig f (Fn [Int] Int))
(defn f [x] x)
(sig g (Fn [(Ref Int)] Int))
(defn g [x] 1)
(defn main [] (let [n 1] (g (if true &n n))))
```

```text
x.slarp:5: error: expected (Ref Int), got Int
  in: (if true &n n)
  n is a branch of if, and all have one type
  fix: lend it: &n
```

```clojure
(deftype Maybe No (Yes [Int])) (deftype Box (Full [(Array Int)]) Empty)
(sig f (Fn [Int] Int))
(defn f [x] x)
(sig g (Fn [(Ref Int)] Int))
(defn g [x] 1)
(defn main [] (let [n 1] (f (match (Maybe.Yes 1) (Maybe.Yes m) &n _ n))))
```

```text
x.slarp:6: error: expected (Ref Int), got Int
  in: (match (Maybe.Yes 1) (Maybe.Yes m) &n _ n)
  n is a branch of match, and all have one type
slarp: there may be errors in more functions than these
```

To end the `let` of `first` would leave the error in the types.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig len (Fn [(Ref (Array Int))] Int))
(defn len [xs] (Array.length xs))
(sig main (Fn [] Int))
(defn main []
  (let [xs [1 2]]
    (let [first (Array.nth &xs 0)] (len xs))))
```

```text
x.slarp:7: error: still borrowed: xs
  in: (len xs)
  borrowed by first, at x.slarp:7: (Array.nth &xs 0)
  fix: lend it: &xs
```

A copy is for a place that wants the value, also if something else in the function is wrong.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(sig len (Fn [(Ref (Array Int))] Int))
(defn len [xs] (Array.length xs))
(sig main (Fn [] Int))
(defn main []
  (let [xs [1 2] n (eat xs)]
    (+ n (len xs))))
```

```text
x.slarp:9: error: used after move: xs
  in: (len xs)
  moved at x.slarp:8: (eat xs)
  fix: there, copy it: @&xs, or let eat take a (Ref (Array Int)), as it only looks at it, and give it &xs
```

```clojure
(deftype Maybe No (Yes [Int])) (deftype Box (Full [(Array Int)]) Empty)
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig main (Fn [] Int))
(defn main []
  (let [b (Box.Full [1]) r &b n (match b (Box.Full xs) 1 _ 0)]
    (+ n (+ "s" (match-ref r (Box.Full xs) 1 _ 0)))))
```

```text
x.slarp:5: error: still borrowed: b
  in: (match b (Box.Full xs) 1 _ 0)
  borrowed by r, at x.slarp:5: &b
  fix: copy b: @&b
```

```clojure
(deftype Maybe No (Yes [Int])) (deftype Box (Full [(Array Int)]) Empty)
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig main (Fn [] Int))
(defn main []
  (let [b (Box.Full [1]) r &b n (match-ref b (Box.Full xs) 1 _ 0)]
    (+ n (match-ref r (Box.Full xs) 1 _ 0))))
```

```text
x.slarp:5: error: still borrowed: b
  in: (match-ref b (Box.Full xs) 1 _ 0)
  borrowed by r, at x.slarp:5: &b
  fix: lend it: &b
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(sig main (Fn [] Int))
(defn main []
  (let [xs [1 2] r &xs ys @xs]
    (Array.length r)))
```

```text
x.slarp:4: error: still borrowed: xs
  in: (let [xs [1 2] r &xs ys @xs] (Array.length r))
  borrowed by r, at x.slarp:4: &xs
  fix: copy xs: @&xs
```

```clojure
(deftype File [fd Int]) (defn close [f] ()) (implement drop File close)
(sig look (Fn [(Ref File)] Int))
(defn look [f] 1)
(sig main (Fn [] Int))
(defn main []
  (let [f (File.init 1) r &f g @f]
    @(File.fd r)))
```

```text
x.slarp:6: error: still borrowed: f
  in: (let [f (File.init 1) r &f g @f] @(File.fd r))
  borrowed by r, at x.slarp:6: &f
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (defn dealloc [p] ())
(sig main (Fn [] Int))
(defn main []
  (let [xs [1 2]]
    (let [r &xs] (Array.length @xs))))
```

```text
x.slarp:5: error: still borrowed: xs
  in: (Array.length @xs)
  borrowed by r, at x.slarp:5: &xs
  fix: copy xs: @&xs
```

Any type goes here, so it can be this one that is wrong.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn same [x] x)
(sig main (Fn [] Int))
(defn main []
  (let [xs [1 2] ys (same xs)]
    (+ (eat xs) (+ 1 "s"))))
```

```text
x.slarp:8: error: used after move: xs
  in: (eat xs)
  moved at x.slarp:7: (same xs)
slarp: there may be errors in more functions than these
```

A local can have the name of a function. Then neither the type of that function nor its place says anything.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig len (Fn [(Ref (Array Int))] Int))
(defn len [xs] (Array.length xs))
(sig main (Fn [] Int))
(defn main []
  (let [xs [1 2] r &xs len (fn [ys] (Array.length &ys)) n (len xs)]
    (+ n (+ "s" (Array.length r)))))
```

```text
x.slarp:6: error: still borrowed: xs
  in: (len xs)
  borrowed by r, at x.slarp:6: &xs
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(sig main (Fn [] Int))
(defn main []
  (let [xs [1 2] r &xs eat (fn [ys] (Array.length ys)) n (eat xs)]
    (+ n (Array.length r))))
```

```text
x.slarp:6: error: expected (Ref (Array _)), got (Array Int)
  in: (eat xs)
  xs is argument 1 of eat
  fix: lend it: &xs
```

A reference that would not stay is no way out.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype View [r (Ref (Array Int))])
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(sig view (Fn [(Ref (Array Int))] View))
(defn view [xs] (View.init xs))
(sig main (Fn [] Int))
(defn main []
  (let [a [1] v (View.init &a) xs [1 2] r &xs]
    (do (set! v (view xs))
        (Array.length r))))
```

```text
x.slarp:10: error: still borrowed: xs
  in: (view xs)
  borrowed by r, at x.slarp:9: &xs
```

Neither is one in the new value of the same local.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig more (Fn [(Ref (Array Int))] (Array Int)))
(defn more [xs] @xs)
(sig main (Fn [] Int))
(defn main []
  (let [xs [1 2] r &xs]
    (do (set! xs (more xs)) (Array.length r))))
```

```text
x.slarp:7: error: still borrowed: xs
  in: (more xs)
  borrowed by r, at x.slarp:6: &xs
```

What these say does compile.

```clojure
(deftype File [fd Int]) (defn close [f] ()) (implement drop File close)
(sig look (Fn [(Ref File)] Int))
(defn look [f] 1)
(deftype Maybe No (Yes [Int]))(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype Box (Full [(Array Int)]) Empty)
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(sig len (Fn [(Ref (Array Int))] Int))
(defn len [xs] (Array.length xs))
(sig more (Fn [(Ref (Array Int))] (Array Int)))
(defn more [xs] @xs)
(sig main (Fn [] Int))
(defn main []
___)
```

| Program | Error |
| --- | --- |
| `(let [a [1 2] r &a] (+ (len &a) (len r)))` | accepted |
| `(let [xs [1 2] first (Array.nth &xs 0)] (do (Array.aset! &xs 1 5) @first))` | accepted |
| `(let [xs [1 2] first (Array.nth &xs 0)] (do (show &xs) @first))` | accepted |
| `((let [r [1 2]] (fn [k] @(Array.nth &r k))) 0)` | accepted |
| `(let [f (File.init 1) r &f] (+ (look &f) @(File.fd r)))` | accepted |
| `(let [a [1 2] r &a] (+ (len (do 1 &a)) (len r)))` | accepted |
| `(let [a [1 2] r &a] (+ (len &(if true @&a [3])) (len r)))` | accepted |
| `(let [xs [1 2]] (let [first (Array.nth &xs 0)] (len &xs)))` | accepted |
| `(let [xs [1 2] n (eat @&xs)] (+ n (len &xs)))` | accepted |
| `(let [b (Box.Full [1]) r &b n (match @&b (Box.Full xs) 1 _ 0)] (+ n (match-ref r (Box.Full xs) 1 _ 0)))` | accepted |
| `(let [b (Box.Full [1]) r &b n (match-ref &b (Box.Full xs) 1 _ 0)] (+ n (match-ref r (Box.Full xs) 1 _ 0)))` | accepted |
| `(let [xs [1 2] r &xs ys @&xs] (+ (Array.length r) (len &ys)))` | accepted |
| `(let [xs [1 2] n (len &xs)] (do (set! xs (more &xs)) n))` | accepted |

### What the author wrote

A name in a template is no name for who calls the macro. If all it does wants the same, what was given to it can change.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(defmacro size [a] `(let [all %a] (+ (Array.length all) @(Array.nth all 0))))
(defn main [] (let [xs [1 2]] (size xs)))
```

```text
x.slarp:3: error: expected a reference, got (Array Int)
  in: (Array.length all~1)
  all~1, which is xs, is argument 1 of Array.length (Fn [(Ref (Array a))] Int)
  fix: lend it: &xs
```

```clojure
(defmacro count-to [to] `(let [end %to i 0] (while (< i end) (set! i (+ i 1)))))
(defn main [] (let [n 3] (do (count-to &n) n)))
```

```text
x.slarp:2: error: expected Int, got (Ref Int)
  in: (< i~1 end~1)
  end~1, which is &n, is argument 2 of <, which takes two of one type
  fix: give it itself, without the &: n
```

Here one use wants a reference, and the other does not.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defmacro size [a] `(let [all %a] (+ (Array.length all) (eat all))))
(defn main [] (let [xs [1 2]] (size xs)))
```

```text
x.slarp:5: error: expected a reference, got (Array Int)
  in: (Array.length all~1)
  all~1, which is xs, is argument 1 of Array.length (Fn [(Ref (Array a))] Int)
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(defmacro size [a] `(let [all (Array.push-back %a 1)] (Array.length all)))
(defn main [] (let [xs [1 2]] (size xs)))
```

```text
x.slarp:3: error: expected a reference, got (Array Int)
  in: (Array.length all~1)
  all~1 is argument 1 of Array.length (Fn [(Ref (Array a))] Int)
```

```clojure
(defmacro size [a] `(let [n %a] (if n (if n 1 2) 0)))
(defn main [] (size 1))
```

```text
x.slarp:2: error: expected Bool, got Int
  in: (if n~1 (if n~1 1 2) 0)
  n~1, which is 1, is the test of if
  fix: (/= 1 0)
```

The same goes for an argument that the macro puts in two places.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig len (Fn [(Ref (Array Int))] Int))
(defn len [xs] (Array.length xs))
(defmacro size [a] `(+ (Array.length %a) (len %a)))
(defn main [] (let [xs [1 2]] (size xs)))
```

```text
x.slarp:5: error: expected a reference, got (Array Int)
  in: (Array.length xs)
  xs is argument 1 of Array.length (Fn [(Ref (Array a))] Int)
  fix: lend it: &xs
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defmacro size [a] `(+ (Array.length %a) (eat %a)))
(defn main [] (let [xs [1 2]] (size xs)))
```

```text
x.slarp:5: error: expected a reference, got (Array Int)
  in: (Array.length xs)
  xs is argument 1 of Array.length (Fn [(Ref (Array a))] Int)
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defmacro size [a] `(+ (Array.length [%a 2]) 1))
(defn main [] (size 1))
```

```text
x.slarp:5: error: expected a reference, got (Array Int)
  in: (Array.length [1 2])
  [1 2] is argument 1 of Array.length (Fn [(Ref (Array a))] Int)
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(defmacro size [a] (list (car (quote (Array.length))) (list (car (quote (Array.push-back))) a 1)))
(defn main [] (let [xs [1 2]] (size xs)))
```

```text
x.slarp:3: error: expected a reference, got (Array Int)
  in: (Array.length (Array.push-back xs 1))
  (Array.push-back xs 1) is argument 1 of Array.length (Fn [(Ref (Array a))] Int)
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(sig len (Fn [(Ref (Array Int))] Int))
(defn len [xs] (Array.length xs))
(defmacro size [a] `(+ (len %a) (eat %a)))
(sig main (Fn [] Int))
(defn main []
  (let [xs [1 2] r &xs] (+ (size xs) (len r))))
```

```text
x.slarp:9: error: still borrowed: xs
  in: (len xs)
  borrowed by r, at x.slarp:9: &xs
```

A form with a call of a macro in it is not here as the author wrote it.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(defmacro size [a] `(+ %a 1))
(defn main [] (Array.length [(size 1)]))
```

```text
x.slarp:3: error: expected a reference, got (Array Int)
  in: (Array.length [(+ 1 1)])
  [(+ 1 1)] is argument 1 of Array.length (Fn [(Ref (Array a))] Int)
```

What a macro made cannot be written in another way by who calls it.

```clojure
(defmacro size [a] `(+ %a 1 2))
(defn main [] (size 1))
```

```text
x.slarp:2: error: wrong number of arguments: +
  in: (+ 1 1 2)
  wants 2: (Fn [a a] a)
  got 3
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(defmodule String (defn print [s] ()))
(sig println (Fn [(Ptr Byte)] Unit))
(defn println [s] ())
(defmacro size [a] `(println %a))
(defn main [] (do (size [\a]) 0))
```

```text
x.slarp:6: error: expected (Ptr Byte), got (Array Byte)
  in: (println [\a])
  [\a] is argument 1 of println (Fn [(Ptr Byte)] Unit), defined at x.slarp:3
slarp: there may be errors in more functions than these
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(defmodule String (defn from-cstr [s] [\a]))
(sig need (Fn [(Array Byte)] Int))
(defn need [s] 1)
(defmacro size [a] `(+ (need %a) (need %a)))
(defn main [] (size "s"))
```

```text
x.slarp:6: error: expected (Array Byte), got (Ptr Byte)
  in: (need "s")
  "s" is argument 1 of need (Fn [(Array Byte)] Int), defined at x.slarp:3
  fix: (String.from-cstr "s")
slarp: there may be errors in more functions than these
```

```clojure
(sig small (Fn [Int8] Int))
(defn small [x] 1)
(defmacro size [a] `(+ (small %a) %a))
(defn main [] (size 1))
```

```text
x.slarp:4: error: expected Int8, got Int
  in: (small 1)
  1 is argument 1 of small (Fn [Int8] Int), defined at x.slarp:1
```

```clojure
(defmacro size [a] `(let [n %a] (if n 1 0)))
(defn main [] (size 1))
```

```text
x.slarp:2: error: expected Bool, got Int
  in: (if n~1 1 0)
  n~1, which is 1, is the test of if
  fix: (/= 1 0)
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defmacro size [a] `(let [xs [1] v %a] (do (eat xs) (Array.length &xs))))
(defn main [] (size 1))
```

```text
x.slarp:5: error: used after move: xs~1
  in: (Array.length &xs~1)
  moved at x.slarp:5: (eat xs~1)
```

```clojure
(defmacro size [a] `@%a)
(defn main [] (size 1))
```

```text
x.slarp:2: error: expected a reference, got Int
  in: (defn main [] @1)
```

```clojure
(defmacro size [a] `(%a))
(defn main [] (let [n 1] (size n)))
```

```text
x.slarp:2: error: cannot call this
  in: (n)
  n is Int
```

```clojure
(deftype Maybe No (Yes [Int])) (deftype Box (Full [(Array Int)]) Empty)
(defmacro size [a] `(match %a (Maybe.Yes n) n))
(defn main [] (size (Maybe.Yes 1)))
```

```text
x.slarp:3: error: match does not cover: No
  in: (match (Maybe.Yes 1) (Maybe.Yes n~1) n~1)
slarp: there may be errors in more functions than these
```

```clojure
(deftype Maybe No (Yes [Int])) (deftype Box (Full [(Array Int)]) Empty)
(defmacro size [a] `(match %a Maybe.Yess 1 _ 2))
(defn main [] (size (Maybe.Yes 1)))
```

```text
x.slarp:3: error: not a pattern for Maybe
  in: (match (Maybe.Yes 1) Maybe.Yess 1 _ 2)
  near: Maybe.Yes (Fn [Int] Maybe)
slarp: there may be errors in more functions than these
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defmacro size [a] `(fn [] (eat %a)))
(defn main [] (let [xs [1 2] f (size xs)] (+ (f) (eat xs))))
```

```text
x.slarp:5: error: used after move: xs
  in: (eat xs)
  moved into the fn at x.slarp:5: (fn [] (eat xs))
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(defmacro size [a] `(let [ys %a] &ys))
(defn main [] (Array.length (size [1])))
```

```text
x.slarp:3: error: reference outlives the value it borrows
  in: (let [ys~1 [1]] &ys~1)
  it borrows from ys~1, which ends there: bound at x.slarp:3
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(defmacro size [a] `(+ 1 @(let [n 1] (Array.nth &[%a] 0))))
(defn main [] (size 1))
```

```text
x.slarp:3: error: reference outlives the value it borrows
  in: (let [n~1 1] (Array.nth &[1] 0))
  it borrows from a temporary, which ends there: bound at x.slarp:3
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(defmacro size [a] `(+ 1 @(let [ys [%a]] (Array.nth &ys 0))))
(defn main [] (size 1))
```

```text
x.slarp:3: error: reference outlives the value it borrows
  in: (let [ys~1 [1]] (Array.nth &ys~1 0))
  it borrows from ys~1, which ends there: bound at x.slarp:3
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defmacro size [a b] `(let [r (Array.nth %a 0)] (do @r %b)))
(defn main [] (let [xs [1 2]] (size &xs (eat xs))))
```

```text
x.slarp:5: error: still borrowed: xs
  in: (eat xs)
  borrowed by r~1, at x.slarp:5: (Array.nth &xs 0)
  fix: copy xs: @&xs
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype View [r (Ref (Array Int))])
(defmacro size [a] `(let [v (View.init &[1])] (let [b [2]] (do (set! v (View.init &b)) %a))))
(defn main [] (size 1))
```

```text
x.slarp:4: error: reference outlives the value it borrows
  in: (set! v~1 (View.init &b~1))
  it borrows from b~1, bound at x.slarp:4, which ends before v~1
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype View [r (Ref (Array Int))])
(defmacro size [v a] `(let [b [2]] (do (set! %v (View.init &b)) %a)))
(defn main [] (let [a [1] v (View.init &a)] (size v 1)))
```

```text
x.slarp:4: error: reference outlives the value it borrows
  in: (set! v (View.init &b~1))
  it borrows from b~1, bound at x.slarp:4, which ends before v
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype View [r (Ref (Array Int))])
(defmacro size [v] `(do (set! %v (View.init &[2])) 1))
(defn main [] (let [a [1] v (View.init &a)] (size v)))
```

```text
x.slarp:4: error: reference outlives the value it borrows
  in: (set! v (View.init &[2]))
  it borrows from a temporary, bound at x.slarp:4, which ends before v
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig String.= (Fn [(Ref (Array Byte)) (Ref (Array Byte))] Bool))
(defn String.= [a b] true)
(defmacro size [a] `(= %a %a))
(defn main [] (let [xs [1 2]] (if (size &[\a]) 1 0)))
```

```text
x.slarp:5: error: cannot compare (Ref (Array Byte))
  in: (= &[\a] &[\a])
  &[\a] is argument 1 of =, which takes two of one type
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig give (Fn [(Array Int)] (Ref (Array Int))))
(defmacro giver [name x] `(defn %name [%x] &%x))
(giver give xs)
```

```text
x.slarp:4: error: reference outlives the value it borrows
  in: (defn give [xs] &xs)
  it borrows from xs, a parameter, which ends there
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig give (Fn [Int] (Ref (Array Int))))
(defmacro giver [name] `(defn %name [n] (let [xs [n]] &xs)))
(giver give)
```

```text
x.slarp:4: error: reference outlives the value it borrows
  in: (let [xs~1 [n~1]] &xs~1)
  it borrows from xs~1, which ends there: bound at x.slarp:4
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(defmacro size [x a] `(let [%x %a] &%x))
(defn main [] (Array.length (size ys [1])))
```

```text
x.slarp:3: error: reference outlives the value it borrows
  in: (let [ys [1]] &ys)
  it borrows from ys, which ends there: bound at x.slarp:3
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype View [r (Ref (Array Int))])
(defmacro size [v a] `(let [%v (View.init &[1])] %a))
(defn main [] (size v (let [b [2]] (do (set! v (View.init &b)) 1))))
```

```text
x.slarp:4: error: reference outlives the value it borrows
  in: (set! v (View.init &b))
  it borrows from b, bound at x.slarp:4, which ends before v
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype View [r (Ref (Array Int))])
(defmacro size [b a] `(let [%b [2]] %a))
(defn main [] (let [a [1] v (View.init &a)] (size b (do (set! v (View.init &b)) 1))))
```

```text
x.slarp:4: error: reference outlives the value it borrows
  in: (set! v (View.init &b))
  it borrows from b, bound at x.slarp:4, which ends before v
```

A hole in two places can be two types.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(sig len (Fn [(Ref (Array Int))] Int))
(defn len [xs] (Array.length xs))
(defmacro size [a] `(+ (len %a) (eat %a)))
(defn main [] (let [xs [1 2]] (size ?)))
```

```text
x.slarp:7: error: hole ? wants (Ref (Array Int))
  in: (len ?)
  locals: xs (Array Int)
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig len (Fn [(Ref (Array Int))] Int))
(defn len [xs] (Array.length xs))
(defmacro size [a] `(len %a))
(defn main [] (let [xs [1 2]] (size ?)))
```

```text
x.slarp:5: error: hole ? wants (Ref (Array Int))
  in: (len ?)
  locals: xs (Array Int)
  fits: &xs
```

What these say does compile too.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(sig len (Fn [(Ref (Array Int))] Int))
(defn len [xs] (Array.length xs))
(defmacro size [a] `(let [all %a] (+ (Array.length all) @(Array.nth all 0))))
(defmacro both [a] `(+ (Array.length %a) (len %a)))
(defmacro count-to [to] `(let [end %to i 0] (while (< i end) (set! i (+ i 1)))))
(defmacro one [a] `(len %a))
(sig main (Fn [] Int))
(defn main []
___)
```

| Program | Error |
| --- | --- |
| `(let [xs [1 2]] (size &xs))` | accepted |
| `(let [xs [1 2]] (both &xs))` | accepted |
| `(let [n 3] (do (count-to n) n))` | accepted |
| `(let [xs [1 2]] (one &xs))` | accepted |
### Vectors

A number for all lanes, a mask where one Bool is wanted, and what is not there with an operator.

```clojure
(defn main [] (do (* (Float32x4.splat 1.0f32) 2) 0))
```

```text
x.slarp:1: error: expected Float32x4, got Int
  in: (* (Float32x4.splat 1.0f32) 2)
  2 is argument 2 of *, which takes two of one type
  fix: (Float32x4.splat 2.0f32)
```

```clojure
(defn main [] (do (- (Int32x4.splat 1i32) 2i32) 0))
```

```text
x.slarp:1: error: expected Int32x4, got Int32
  in: (- (Int32x4.splat 1i32) 2i32)
  2i32 is argument 2 of -, which takes two of one type
  fix: (Int32x4.splat 2i32)
```

```clojure
(defn f [v x] (+ (the Float32x4 v) (the Float64 x)))
```

```text
x.slarp:1: error: expected Float32x4, got Float64
  in: (+ (the Float32x4 v) (the Float64 x))
  (the Float64 x) is argument 2 of +, which takes two of one type
```

```clojure
(defn main [] (let [v (Int32x4.splat 1i32)] (if (Int32x4.lt v v) 1 2)))
```

```text
x.slarp:1: error: expected Bool, got Boolx4
  in: (if (Int32x4.lt v v) 1 2)
  (Int32x4.lt v v) is the test of if
  fix: (Boolx4.any (Int32x4.lt v v)), or .all
```

```clojure
(defn main [] (let [v (Int32x4.splat 1i32)] (if (<= v v) 1 2)))
```

```text
x.slarp:1: error: cannot compare Int32x4
  in: (<= v v)
  v is argument 1 of <=, which takes two of one type
  fix: (Int32x4.le a b), a Bool for each lane
```

```clojure
(defn main [] (let [m (Boolx4.splat true)] (if (= m m) 1 2)))
```

```text
x.slarp:1: error: cannot compare Boolx4
  in: (= m m)
  m is argument 1 of =, which takes two of one type
```

A cast to another number of lanes, or of what is no vector.

```clojure
(defn main [] (do (cast Int64x2 (Int32x4.splat 1i32)) 0))
```

```text
x.slarp:1: error: cannot cast to Intx2, got Int32x4
  in: (cast Int64x2 (Int32x4.splat 1i32))
  fix: (Int32x4.low v) for the first half of the lanes, and (Int32x4.high v) for the others
```

```clojure
(defn main [] (do (cast Int32x4 (Int64x2.splat 1)) 0))
```

```text
x.slarp:1: error: cannot cast to Int32x4, got Intx2
  in: (cast Int32x4 (Int64x2.splat 1))
  fix: (Int32x4.narrow a b), for the lanes of two of them
```

```clojure
(defn main [] (do (cast Float32x4 1.5) 0))
```

```text
x.slarp:1: error: cannot cast to Float32x4, got Float64
  in: (cast Float32x4 1.5)
  fix: (Float32x4.splat (cast Float32 1.5))
```

```clojure
(defn main [] (do (cast Int32x4 (Boolx4.splat true)) 0))
```

```text
x.slarp:1: error: cannot cast to Int32x4, got Boolx4
  in: (cast Int32x4 (Boolx4.splat true))
  a cast keeps the number of lanes, and a mask is no number
```

```clojure
(defn main [] (do (cast Boolx4 1) 0))
```

```text
x.slarp:1: error: cannot cast to Boolx4, got Int
  in: (cast Boolx4 1)
```

A lane that is not known.

```clojure
(defn f [v i] (Float32x4.lane v i))
```

```text
x.slarp:1: error: a lane has to be a literal from 0 to 3
  in: (Float32x4.lane v i)
  fix: store! the vector in an array, and take the element from there
```

```clojure
(defn main [] (do (Float32x4.lane (Float32x4.splat 1.0f32) 4) 0))
```

```text
x.slarp:1: error: a lane has to be a literal from 0 to 3
  in: (Float32x4.lane (Float32x4.splat 1.0f32) 4)
```

What a vector has. The names that other languages have for the types are known.

```clojure
(defn main [] (do (Float32x4 1.0f32 2.0f32 3.0f32 4.0f32) 0))
```

```text
x.slarp:1: error: unknown function: Float32x4
  in: (Float32x4 1.0f32 2.0f32 3.0f32 4.0f32)
  near: Float32x4.init (Fn [Float32 Float32 Float32 Float32] Float32x4)
```

```clojure
(defn main [] (do (Float32x4.srqt (Float32x4.splat 2.0f32)) 0))
```

```text
x.slarp:1: error: unknown function: Float32x4.srqt
  in: (Float32x4.srqt (Float32x4.splat 2.0f32))
  near: Float32x4.sqrt (Fn [Float32x4] Float32x4)
```

```clojure
(defn main [] (do (Float32x4.add (Float32x4.splat 1.0f32) (Float32x4.splat 1.0f32)) 0))
```

```text
x.slarp:1: error: unknown function: Float32x4.add
  in: (Float32x4.add (Float32x4.splat 1.0f32) (Float32x4.splat 1.0f32))
  Float32x4 has init splat load store! lane set-lane shuffle eq ne lt le gt ge select min max abs sqrt sum low high narrow to-bytes from-bytes. Its operators are + - * /
```

```clojure
(defn main [] (do (Boolx4.eq (Boolx4.splat true) (Boolx4.splat true)) 0))
```

```text
x.slarp:1: error: unknown function: Boolx4.eq
  in: (Boolx4.eq (Boolx4.splat true) (Boolx4.splat true))
  Boolx4 has init splat lane any all first. Its operators are bit-and bit-or bit-xor bit-not
```

```clojure
(defn main [] (do (u8x16.and 1 2) 0))
```

```text
x.slarp:1: error: unknown function: u8x16.and
  in: (u8x16.and 1 2)
  Bytex16 has init splat load store! lane set-lane shuffle eq ne lt le gt ge select min max sum low high narrow. Its operators are + - * bit-and bit-or bit-xor bit-not bit-shift-left bit-shift-right
```

```clojure
(defn main [] (do (f32x4.sqrt 1) 0))
```

```text
x.slarp:1: error: unknown function: f32x4.sqrt
  in: (f32x4.sqrt 1)
  near: Float32x4.sqrt (Fn [Float32x4] Float32x4)
```

```clojure
(defn main [] (do (Float32x8.sqrt 1) 0))
```

```text
x.slarp:1: error: unknown function: Float32x8.sqrt
  in: (Float32x8.sqrt 1)
  near: Float32x4.sqrt (Fn [Float32x4] Float32x4)
```

```clojure
(defmodule Float32x4 (defn dot [a b] (sum (* a b))))
(defn main [] (do (Float32x4.dott 1 2) 0))
```

```text
x.slarp:2: error: unknown function: Float32x4.dott
  in: (Float32x4.dott 1 2)
  near: Float32x4.dot (Fn [Float32x4 Float32x4] Float32)
```

```clojure
(def table (static f32x4 4))
```

```text
x.slarp:1: error: bad type
  in: (static f32x4 4)
  no type is called f32x4
  near: Float32x4
```

```clojure
(def table (static Float32x8 4))
```

```text
x.slarp:1: error: bad type
  in: (static Float32x8 4)
  no type is called Float32x8
  near: Float32x4
  near: Float32
```

### Brackets

The reader sees a missing bracket at the end of the file, and one too many where nothing is open any more. The hint goes
by the indentation: it is the whole line, with the brackets that make it agree with the next one.

```clojure
(defn f [x]
  (let [y (+ x 1)
    (* y 2)))
(defn g [] 1)
```

```text
x.slarp:3: error: unexpected character
  hint: going by the indentation, 1 bracket is missing at the end of line 2. Write: (let [y (+ x 1)]
```

```clojure
(defn f [x]
  (do
    (let [y (+ x 1)]
      (* y 2)))
(defn g [] 1)
(defn main [] (g))
```

```text
x.slarp:1: error: unclosed bracket
  hint: going by the indentation, 1 bracket is missing at the end of line 4. Write: (* y 2))))
```

```clojure
(defn f [x]
  (let [y (+ x 1)])
    (* y 2)))
(defn g [] 1)
```

```text
x.slarp:3: error: unexpected character
  hint: going by the indentation, 1 bracket is too many at the end of line 2. Write: (let [y (+ x 1)]
```

```clojure
(defn f [x]
  (+ x 1)))
(defn g [] 1)
```

```text
x.slarp:2: error: unexpected character
  hint: going by the indentation, 1 bracket is too many at the end of line 2. Write: (+ x 1))
```

What is behind the brackets stays. A character that looks like one, or one in a text or a comment, is none.

```clojure
(defn f [x]
  (do (g "a (
b" \( ) ; and (
      (g "\"(" \a) ; )
(defn g [s c] ())
```

```text
x.slarp:2: error: unclosed bracket
  hint: going by the indentation, 2 brackets are missing at the end of line 4. Write: (g "\"(" \a))) ; )
```

```clojure
(defn f [x]
  (g "one (
two" (h x
      x))))
(defn g [s c] ())
```

```text
x.slarp:4: error: unexpected character
  hint: going by the indentation, 1 bracket is too many at the end of line 4. Write: x)))
```

There can be more than one mistake, also in several functions.

```clojure
(defn f [x]
  (do
    (g (+ x 1)
    (g (+ x 2))
    (g (+ x 3)
    x))
(defn g [x]
  (* x 2)))))
```

```text
x.slarp:8: error: unexpected character
  hint: going by the indentation, 1 bracket is missing at the end of line 3. Write: (g (+ x 1))
  hint: going by the indentation, 1 bracket is missing at the end of line 5. Write: (g (+ x 3))
  hint: going by the indentation, 3 brackets are too many at the end of line 8. Write: (* x 2))
```

A wrong bracket at the end of a line is replaced. In the middle of one, nothing says what it should be.

```clojure
(defn f [x]
  (let [y (+ x 1))
    (* y 2)))
```

```text
x.slarp:2: error: unexpected character
  hint: going by the indentation, the brackets at the end of line 2 are of the wrong kind. Write: (let [y (+ x 1)]
```

```clojure
(defn f [x] x)) (defn g [] 1)
```

```text
x.slarp:1: error: unexpected character
```

```clojure
(defn f [x]
  (do (g [1 x)
      x))
(defn g [xs] ())
```

```text
x.slarp:2: error: unexpected character
  hint: going by the indentation, 1 bracket is missing at the end of line 2. Write: (do (g [1 x])
```

```clojure
(defn f [x]
  (let [y (+ x 1)) z 2]
    (* y z)))
```

```text
x.slarp:2: error: unexpected character
```

Indentation is no rule. What is closed at its end is right, so there is no hint about the first function here. If only one
line has to change to get there, the others may be indented in any way.

```clojure
(defn f [x]
  (do (h (g x)
      (g x)
      (g x))))
(defn g [x]
  (+ x 1)))
```

```text
x.slarp:6: error: unexpected character
  hint: going by the indentation, 1 bracket is too many at the end of line 6. Write: (+ x 1))
```

```clojure
(defn f [x]
  (g (+ x
    1) (+ x
    2) (+ x
    3))
(defn g [a b c] a)
```

```text
x.slarp:1: error: unclosed bracket
  hint: going by the indentation, 1 bracket is missing at the end of line 5. Write: 3)))
```

The result of a `cond` or a `match` can be further to the right than what is before it.

```clojure
(defn f [x]
  (cond (= x 1) (g)
        (big x)
          (g)
        (g))))
(defn g [] 1)
```

```text
x.slarp:5: error: unexpected character
  hint: going by the indentation, 1 bracket is too many at the end of line 5. Write: (g)))
```

```clojure
(defn f [m]
  (match m
    (Maybe.Nothing) (g)
    (Maybe.Just x)
      (do (g)
          (g)))))
(defn h [m]
  (match-ref m
    (Maybe.Nothing) (g)
    (Maybe.Just x)
      (do (g)
          (g)))))
(defn g [] ())
```

```text
x.slarp:6: error: unexpected character
  hint: going by the indentation, 1 bracket is too many at the end of line 6. Write: (g))))
  hint: going by the indentation, 1 bracket is too many at the end of line 12. Write: (g))))
```

But that can also be a form that was closed too early. A `cond` has a result for each test, and one more.

```clojure
(defn f [x]
  (cond (= x 1) 2
        (and (= x 2))
             (= x 3)) 4
        5))
```

```text
x.slarp:5: error: unexpected character
  hint: going by the indentation, 1 bracket is too many at the end of line 3. Write: (and (= x 2)
```

```clojure
(defn f [x]
  (cond (= x 1) (do (g))
                    (g))
        (g)))
(defn g [] 1)
```

```text
x.slarp:4: error: unexpected character
  hint: going by the indentation, 1 bracket is too many at the end of line 2. Write: (cond (= x 1) (do (g)
```

What a built-in form takes counts too: a `when` and a `set!` take two things, and a `let` has one body.

```clojure
(defn f [x]
  (do (let [y 1]
        (when (> x y)
        (g x))
      x))
(defn g [x] ())
```

```text
x.slarp:1: error: unclosed bracket
  hint: going by the indentation, 1 bracket is missing at the end of line 4. Write: (g x)))
```

```clojure
(defn f [xs]
  (let [ys []]
    (do (set! ys (Array.push-back ys
          (g @(Array.nth xs 0)))))
        ys)))
(defn g [x] x)
```

```text
x.slarp:5: error: unexpected character
  hint: going by the indentation, 1 bracket is too many at the end of line 4. Write: (g @(Array.nth xs 0))))
```

```clojure
(defn f [m
  (match m
    (Both a b)
    (let [c (g a)
          d (g b)])
      (g c d))))
(defn g [a b] a)
```

```text
x.slarp:6: error: unexpected character
  hint: going by the indentation, 1 bracket is missing at the end of line 1. Write: (defn f [m]
  hint: going by the indentation, 1 bracket is too many at the end of line 5. Write: d (g b)]
```

```clojure
(defn f [r]
  (cond (= r 1) false
        (= r 2) true
        (let [t (g r)])
          (and (>= t 0) (or (g t) (h r t)))))))
```

```text
x.slarp:5: error: unexpected character
  hint: going by the indentation, 1 bracket is too many at the end of line 4. Write: (let [t (g r)]
  hint: going by the indentation, 1 bracket is too many at the end of line 5. Write: (and (>= t 0) (or (g t) (h r t))))))
```

```clojure
(defn f [op x])
  (match-ref op
    (Op.Nop)
      x
    (Op.Bin f y)
      (f x @y))
    (Op.Un f) (f x)))
```

```text
x.slarp:7: error: unexpected character
  hint: going by the indentation, 1 bracket is too many at the end of line 1. Write: (defn f [op x]
  hint: going by the indentation, 1 bracket is too many at the end of line 6. Write: (f x @y)
```

Too many of them can be a `do` that was forgotten. So the loop stays a loop here.

```clojure
(defn f [n]
  (let [i 0]
    (do (while (< i n)
          (when (> i 3)
            (g i)))
          (set! i (+ i 1)))
        i)))
(defn g [x] ())
```

```text
x.slarp:7: error: unexpected character
  hint: going by the indentation, 1 bracket is too many at the end of line 5. Write: (g i))
```

No line gets a form without all that it needs. With `@` in front a part is still one.

```clojure
(defn f [x]
  (when @x
  (g x))
(defn g [x]
  (do
  (f x)
  x)
```

```text
x.slarp:4: error: unclosed bracket
  hint: going by the indentation, 1 bracket is missing at the end of line 3. Write: (g x)))
  hint: going by the indentation, 1 bracket is missing at the end of line 7. Write: x))
```

More lines at the column of the same bracket are one thing that is odd, and not three.

```clojure
(defn f [xs]
  (do (g (h 1)
      (each xs (fn [p]
        (g p)
        (g p)
        (g p)))
      0))
(defn g [x] x)
```

```text
x.slarp:1: error: unclosed bracket
  hint: going by the indentation, 1 bracket is missing at the end of line 2. Write: (do (g (h 1))
```

There is no hint without indentation, and none if more than six lines would change.

```clojure
(defn main []
(do (f)
(g))))
```

```text
x.slarp:3: error: unexpected character
```

```clojure
(defn f [x]
  (do (g x
      (g x
      (g x
      (g x
      (g x
      (g x
      (g x
      x))
(defn g [x] ())
```

```text
x.slarp:6: error: unclosed bracket
```

In a module every definition is indented, or none.

```clojure
(defmodule Shop
  (defn total [a b]
    (+ a (* b 2))
  (defn half [x] (/ x 2)))
(defn main [] 0)
```

```text
x.slarp:1: error: unclosed bracket
  hint: going by the indentation, 1 bracket is missing at the end of line 3. Write: (+ a (* b 2)))
```

```clojure
(defmodule Shop
(defn total [a b] (+ a b))
(defn half [x]
  (/ x 2)
(defn third [x] (/ x 3))
)
(defn main [] 0)
```

```text
x.slarp:1: error: unclosed bracket
  hint: going by the indentation, 1 bracket is missing at the end of line 4. Write: (/ x 2))
```

```clojure
(defmodule Shop
(defn total [a b] (+ a b))
(defn half [x]
  (/ x 2)))
(defn third [x]
  (/ x 3)
```

```text
x.slarp:5: error: unclosed bracket
  hint: going by the indentation, 1 bracket is missing at the end of line 6. Write: (/ x 3))
```

Only the brackets say where such a module ends. So there is no hint if that one is missing.

```clojure
(defmodule Shop
(defn total [a b]
  (+ a b))
(defn main [] 0)
```

```text
x.slarp:1: error: unclosed bracket
```

```clojure
(defmodule Shop
  (use Prices)
  (defn half [x]
    (/ x 2))
(defn main [] 0)
```

```text
x.slarp:1: error: unclosed bracket
  hint: going by the indentation, 1 bracket is missing at the end of line 4. Write: (/ x 2)))
```

```clojure
(defmodule Shop
  (defn half [x]
    (/ x 2))
)
  (defn third [x] (/ x 3)))
```

```text
x.slarp:5: error: unexpected character
  hint: going by the indentation, 1 bracket is too many at the end of line 4. Leave out that line
```

A bracket can have a line of its own.

```clojure
(defn f [x]
  (do
    (g x
    )
    (g x))
(defn g [x] x)
```

```text
x.slarp:1: error: unclosed bracket
  hint: going by the indentation, 1 bracket is missing at the end of line 5. Write: (g x)))
```

```clojure
(defn f [x]
  (+ x 1))
)
(defn g [x] x)
```

```text
x.slarp:3: error: unexpected character
  hint: going by the indentation, 1 bracket is too many at the end of line 3. Leave out that line
```

Neither needs a line behind it.

```clojure
(def x 1
```

```text
x.slarp:1: error: unclosed bracket
  hint: going by the indentation, 1 bracket is missing at the end of line 1. Write: (def x 1)
```

```clojure
)
```

```text
x.slarp:1: error: unexpected character
  hint: going by the indentation, 1 bracket is too many at the end of line 1. Leave out that line
```

The first line can be for the system.

```clojure
#!/usr/bin/env slarp ("
(defn f [x]
  (+ x 1)
```

```text
x.slarp:2: error: unclosed bracket
  hint: going by the indentation, 1 bracket is missing at the end of line 3. Write: (+ x 1))
```

In another file the lines are those of that file.

```clojure
(include "plugin.slarp")
(defn main [] (f 1))

; plugin.slarp
(defn g [] 1)
(defn f [x]
  (+ x (g))
(defn h [] 1)
```

```text
plugin.slarp:2: error: unclosed bracket
  hint: going by the indentation, 1 bracket is missing at the end of line 3. Write: (+ x (g)))
```

## Errors in several functions

One run gives the first error of every function that has one, in the order of the program. The others in the same
function wait for the next run.

```clojure
(defn area [w h] (* w "h"))
(defn label [n] (shwo n))
(defn both [a b] (label a))
(defn main [] (both 1))
```

```text
x.slarp:1: error: expected Int, got (Ptr Byte)
  in: (* w "h")
  "h" is argument 2 of *, which takes two of one type
x.slarp:2: error: unknown function: shwo
  in: (shwo n)
  near: show (Fn [(Ref a)] (Array Byte))
x.slarp:4: error: wrong number of arguments: both
  in: (both 1)
  wants 2: (Fn [a b] c), defined at x.slarp:3
  got 1
slarp: there may be errors in more functions than these
```

What can follow from another error is not said. `half` has no sig, so nobody knows its type: whoever calls it stays silent.

```clojure
(defn half [x] (/ x "2"))
(defn twice [x] (* 2 (half x)))
(defn describe [x] (if (half x) "yes" (half "no")))
(defn main [] (do (describe 1) (twice 4)))
```

```text
x.slarp:1: error: expected Int, got (Ptr Byte)
  in: (/ x "2")
  "2" is argument 2 of /, which takes two of one type
slarp: there may be errors in more functions than these
```

A sig is still good if the function has an error, so a wrong call is one too.

```clojure
(sig half (Fn [Int] Int))
(defn half [x] (/ x "2"))
(defn right [x] (half x))
(defn wrong [x] (half "x"))
(defn main [] (+ (right 4) (wrong 4)))
```

```text
x.slarp:2: error: expected Int, got (Ptr Byte)
  in: (/ x "2")
  "2" is argument 2 of /, which takes two of one type
x.slarp:4: error: expected Int, got (Ptr Byte)
  in: (half "x")
  "x" is argument 1 of half (Fn [Int] Int), defined at x.slarp:1
slarp: there may be errors in more functions than these
```

Unless the sig does not fit the function.

```clojure
(sig half (Fn [Int] Int))
(defn half [x y] (/ x y))
(defn first [x] (half "x"))
(defn second [x] (half "x" 2))
(defn main [] 0)
```

```text
x.slarp:2: error: parameters do not match sig
```

Then its type is as unknown as without a sig, also to what uses it, and to what uses that.

```clojure
(sig make (Fn [Int] (Array Int)))
(defn make [] [1])
(defn again [] (make 1))
(defn sink [xs] (Array.length &xs))
(defn twice [] (let [xs (make 1)] (do (sink xs) (sink xs))))
(defn thrice [] (let [xs (again)] (do (sink xs) (sink xs))))
(export again "again")
(defn main [] (again))
```

```text
x.slarp:2: error: parameters do not match sig
```

A generic function, one that has its type from a sig and one that has not.

```clojure
(sig pick (Fn [Bool a a] a))
(defn pick [c x y] (if c x (+ y 1)))
(defn number [] (pick true 1 2))
(defn text [] (pick true "a" "b"))
(defn mixed [] (pick true 1 "b"))
(defn swap [c x y] (if c [y x] (nope x y)))
(defn main [] (do (swap true 1 2) (swap true "a" "b") 0))
```

```text
x.slarp:2: error: expected Int, got a
  in: (+ y 1)
  y is argument 1 of +, which takes two of one type
x.slarp:5: error: expected Int, got (Ptr Byte)
  in: (pick true 1 "b")
  "b" is argument 3 of pick (Fn [Bool a a] a), defined at x.slarp:1
x.slarp:6: error: unknown function: nope
  in: (nope x y)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

A closure is a part of the function that it is in.

```clojure
(defn apply-to [f x] (f x))
(defn adder [n] (fn [x] (+ x (nope n))))
(defn six [] (let [f (adder 2)] (f 4)))
(defn local [] (let [n 1 g (fn [x] (+ x "n"))] (g n)))
(defn given [] (apply-to (fn [x] (* x 2)) 3))
(defn main [] (+ (six) (given)))
```

```text
x.slarp:2: error: unknown function: nope
  in: (nope n)
  nothing is included: the library is in (include "std.slarp")
x.slarp:4: error: expected Int, got (Ptr Byte)
  in: (+ x "n")
  "n" is argument 2 of +, which takes two of one type
slarp: there may be errors in more functions than these
```

An error about ownership is found later than one in the types. In a function that has nothing to do with that, it is
still said.

```clojure
(defn sink [xs] (Array.length &xs))
(defn twice [xs] (do (sink xs) (sink xs)))
(defn wrong [] (+ 1 "s"))
(defn main [] (twice [1 2]))
```

```text
x.slarp:2: error: used after move: xs, in twice (Fn [(Array Int)] Int) from x.slarp:4
  in: (sink xs)
  moved at x.slarp:2: (sink xs)
  fix: there, copy it: @&xs
x.slarp:3: error: expected Int, got (Ptr Byte)
  in: (+ 1 "s")
  "s" is argument 2 of +, which takes two of one type
slarp: there may be errors in more functions than these
```

But in one that uses it, it has to wait: what `sink` takes is known, but not what `make` gives.

```clojure
(defn make [] [1 "s"])
(defn sink [xs] (Array.length &xs))
(defn twice [] (let [xs (make)] (do (sink xs) (sink xs))))
(defn main [] (twice))
```

```text
x.slarp:1: error: expected Int, got (Ptr Byte)
  in: (defn make [] [1 "s"])
  "s" is element 2, and all have the type of the first
slarp: there may be errors in more functions than these
```

If the mistake is in `size`, which has no sig, its calls are wrong although it has no error itself. So of all errors
that can be the fault of one function, only the first is said.

```clojure
(defn size [xs] (Array.length xs))
(defn first [] (size [1 2]))
(defn second [] (size [3]))
(defn main [] (+ (first) (second)))
```

```text
x.slarp:2: error: expected (Ref (Array _)), got (Array Int)
  in: (size [1 2])
  [1 2] is argument 1 of size (Fn [(Ref (Array a))] Int), defined at x.slarp:1
  fix: lend it: &[1 2]
slarp: there may be errors in more functions than these
```

With a sig, both calls are wrong.

```clojure
(sig size (Fn [(Ref (Array Int))] Int))
(defn size [xs] (Array.length xs))
(defn first [] (size [1 2]))
(defn second [] (size [3]))
(defn main [] (+ (first) (second)))
```

```text
x.slarp:3: error: expected (Ref (Array Int)), got (Array Int)
  in: (size [1 2])
  [1 2] is argument 1 of size (Fn [(Ref (Array Int))] Int), defined at x.slarp:1
  fix: lend it: &[1 2]
x.slarp:4: error: expected (Ref (Array Int)), got (Array Int)
  in: (size [3])
  [3] is argument 1 of size (Fn [(Ref (Array Int))] Int), defined at x.slarp:1
  fix: lend it: &[3]
slarp: there may be errors in more functions than these
```

`size` has its type from `length`.

```clojure
(defn length [xs] (Array.length xs))
(defn size [ys] (do (length ys) 1))
(defn first [] (length [1 2]))
(defn second [] (size [3]))
(defn main [] (+ (first) (second)))
```

```text
x.slarp:3: error: expected (Ref (Array _)), got (Array Int)
  in: (length [1 2])
  [1 2] is argument 1 of length (Fn [(Ref (Array a))] Int), defined at x.slarp:1
  fix: lend it: &[1 2]
slarp: there may be errors in more functions than these
```

So has what it gives back.

```clojure
(defn size [xs] (if (= (Array.length xs) 0) "none" "some"))
(defn three [] (size &[1 2 3]))
(defn first [] (+ 1 (size &[1 2])))
(defn second [] (let [n (three)] (* 2 n)))
(defn main [] (+ (first) (second)))
```

```text
x.slarp:3: error: expected Int, got (Ptr Byte)
  in: (+ 1 (size &[1 2]))
  (size &[1 2]) is argument 2 of +, which takes two of one type
slarp: there may be errors in more functions than these
```

A macro of the program is the same.

```clojure
(defmacro plus-one [x] `(+ %x "1"))
(defn first [] (plus-one 1))
(defn second [] (plus-one 2))
(defn main [] (+ (first) (second)))
```

```text
x.slarp:2: error: expected Int, got (Ptr Byte)
  in: (+ 1 "1")
  "1" is argument 2 of +, which takes two of one type
slarp: there may be errors in more functions than these
```

How many arguments a function takes is only its own fault.

```clojure
(defn sum [a b c] (+ a (+ b c)))
(defn first [] (sum 1 2))
(defn second [] (+ (sum 3 4) 1))
(defn third [] (sum 1 2 "3"))
(sig twice (Fn [Int] Int))
(defn twice [a] (* a 2))
(defn fourth [] (twice))
(defn fifth [] (twice 1 2))
(defn main [] 0)
```

```text
x.slarp:2: error: wrong number of arguments: sum
  in: (sum 1 2)
  wants 3: (Fn [a a a] a), defined at x.slarp:1
  got 2
x.slarp:7: error: wrong number of arguments: twice
  in: (twice)
  wants 1: (Fn [Int] Int), defined at x.slarp:5
  got 0
x.slarp:8: error: wrong number of arguments: twice
  in: (twice 1 2)
  wants 1: (Fn [Int] Int), defined at x.slarp:5
  got 2
slarp: there may be errors in more functions than these
```

A move can be the fault of what it was given to.

```clojure
(defn sink [xs] 1)
(defn first [] (let [xs [1 2]] (do (sink xs) (Array.length &xs))))
(defn second [] (let [xs [1 2]] (do (sink xs) (Array.length &xs))))
(defn main [] 0)
```

```text
x.slarp:2: error: used after move: xs
  in: (Array.length &xs)
  moved at x.slarp:2: (sink xs)
  fix: there, copy it: @&xs
slarp: there may be errors in more functions than these
```

And an export can be that of the function. Here `twice` has no error, but it has another type than `c-twice` says.

```clojure
(defn twice [n] (do (* n 2) ()))
(export twice "slarp_twice")
(register c-twice (Fn [Int] Int) "slarp_twice")
(defn wrong [] (+ 1 (twice 2)))
(defn main [] 0)
```

```text
x.slarp:4: error: expected Int, got Unit
  in: (+ 1 (twice 2))
  (twice 2) is argument 2 of +, which takes two of one type
slarp: there may be errors in more functions than these
```

Functions that call each other have their types together. If one of them uses a function without a type, none is sure.

```clojure
(defn start [] (nope))
(defn even [n x] (if (= n 0) (start) (odd (- n 1) x)))
(defn odd [n x] (if (= n 0) x (even (- n 1) x)))
(export even "even")
(defn main [] (odd 3 (start)))
```

```text
x.slarp:1: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

```clojure
(sig start (Fn [Int] (Array Int)))
(defn start [] [1])
(defn sink [xs] (Array.length &xs))
(defn one [n] (two n))
(defn two [n] (three n))
(defn three [n] (if (= n 0) (start 1) (one (- n 1))))
(defn four [] (let [xs (one 1)] (do (sink xs) (sink xs))))
(defn five [] (let [xs (two 1)] (do (sink xs) (sink xs))))
(defn main [] 0)
```

```text
x.slarp:2: error: parameters do not match sig
```

If two errors can follow from each other, one is left.

```clojure
(defn even [n] (if (= n 0) "yes" (+ 1 (odd (- n 1)))))
(defn odd [n] (if (= n 0) "no" (* 2 (even (- n 1)))))
(defn other [] (nope))
(defn main [] 0)
```

```text
x.slarp:2: error: expected (Ptr Byte), got Int
  in: (if (= n 0) "no" (* 2 (even (- n 1))))
  (* 2 (even (- n 1))) is a branch of if, and all have one type
x.slarp:3: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

`main` is a function like any other.

```clojure
(defn main [] (+ 1 "s"))
(defn f [] (nope))
```

```text
x.slarp:1: error: expected Int, got (Ptr Byte)
  in: (+ 1 "s")
  "s" is argument 2 of +, which takes two of one type
x.slarp:2: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
```

A hole in a function that uses a broken one is still a hole, if its type does not come from there.

```clojure
(defn broken [] (nope))
(defn f [] (do (broken) (+ 1 ?)))
(defn g [] (+ (broken) ?))
(defn main [] 0)
```

```text
x.slarp:1: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
x.slarp:2: error: hole ? wants Int
  in: (+ 1 ?)
  fits: (f) (Fn [] Int)
slarp: there may be errors in more functions than these
```

Two texts that cannot be written.

```clojure
(defn first [] "a\q")
(defn second [] "b\q")
(defn main [] 0)
```

```text
x.slarp:1: error: unknown string escape
x.slarp:2: error: unknown string escape
```

What is not in a function ends the run, with that error only.

```clojure
(defn f [] (+ 1 "s"))
(def x (nope))
(defn g [] (nope))
(defn main [] 0)
```

```text
x.slarp:2: error: def needs a literal or (static T n)
```

```clojure
(defn f [] (+ 1 "s"))
(defn f [] 1)
(defn g [] (nope))
(defn main [] 0)
```

```text
x.slarp:1: error: expected Int, got (Ptr Byte)
  in: (+ 1 "s")
  "s" is argument 2 of +, which takes two of one type
x.slarp:2: error: already defined: f
slarp: there may be errors in more functions than these
```

An error in the parameters is one of the function that has them, and not of the one that calls it first. The caller keeps its own.

```clojure
(defn one [] (do (take 1) (nope)))
(defn take [a 1] a)
(defn two [] (take 2))
(defn main [] 0)
```

```text
x.slarp:1: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
x.slarp:2: error: expected a name
```

```clojure
(defn one [] (do (take 1) (nope)))
(defn take x x)
(defn main [] 0)
```

```text
x.slarp:1: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
x.slarp:2: error: bad parameters
```

```clojure
(defn one [] (do (take 1 2) (nope)))
(defn take [a b] (+ a b))
(defn main [] 0)
```

```text
x.slarp:1: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

What is written in a wrong way cannot follow from another function, whatever that gives.

```clojure
(defn one [x] (let [y] (two x)))
(defn two [x] (let [y x] 1 2))
(defn main [] 0)
```

```text
x.slarp:1: error: bad let bindings
  in: (let [y] (two x))
x.slarp:2: error: wrong number of arguments: let
  in: (let [y x] 1 2)
  wants 2: (let [name value ...] body)
  got 3
  fix: a body is one form: put more of them in a (do ...)
```

```clojure
(defn one [x] (fn x (two x)))
(defn two [x] (cond (= x 1) 5))
(defn three [x] (let [5 (two x)] x))
(defn main [] 0)
```

```text
x.slarp:1: error: bad parameters
  in: (fn x (two x))
x.slarp:2: error: cond needs a default
  in: (cond (= x 1) 5)
x.slarp:3: error: expected a name
  in: (let [5 (two x)] x)
```

```clojure
(deftype Shape Dot (Circle [Int]))
(defn two [s] (match s (Shape.Dot) 1))
(defn one [n] (do (set! n (two (Shape.Dot))) (nope)))
(defn main [] 0)
```

```text
x.slarp:2: error: match does not cover: Circle
  in: (match s (Shape.Dot) 1)
  fix: add (Shape.Circle a) and what it gives, or _ and a value for all the rest
x.slarp:3: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
```

```clojure
(deftype Shape Dot (Circle [Int]))
(defn make [] (Shape.Dot))
(defn one [] (match (make) (Shape.Dot) 1))
(defn two [] (match (make) (Shape.Dot) 1))
(defn main [] 0)
```

```text
x.slarp:3: error: match does not cover: Circle
  in: (match (make) (Shape.Dot) 1)
  fix: add (Shape.Circle a) and what it gives, or _ and a value for all the rest
x.slarp:4: error: match does not cover: Circle
  in: (match (make) (Shape.Dot) 1)
  fix: add (Shape.Circle a) and what it gives, or _ and a value for all the rest
```

```clojure
(defn count [] 1)
(defn one [] (let [n (count) f (fn [] (set! n (count)))] 1))
(defn two [] (let [n (count) f (fn [] (set! n (count)))] 1))
(defn main [] 0)
```

```text
x.slarp:2: error: cannot set!: n
  in: (set! n (count))
  n is captured: a fn cannot change that
x.slarp:3: error: cannot set!: n
  in: (set! n (count))
  n is captured: a fn cannot change that
```

```clojure
(deftype Box [x Int])
(defn lend [b] (Box.x b))
(defn one [] (let [b (Box.init 1)] (do (replace! (lend &b) 2) 1)))
(defn two [] (let [b (Box.init 1)] (do (replace! (lend &b) 3) 1)))
(defn main [] 0)
```

```text
x.slarp:3: error: replace! needs a field or an element of a local
  in: (replace! (lend &b) 2)
x.slarp:4: error: replace! needs a field or an element of a local
  in: (replace! (lend &b) 3)
```

A wrong type can. Two functions that use one without a sig then have one error, and both have theirs if there is a sig.

```clojure
(defn nothing [] ())
(defn one [] (let [a (nothing)] 1))
(defn two [] (let [a (nothing)] 1))
(defn main [] 0)
```

```text
x.slarp:2: error: cannot bind Unit
  in: (let [a (nothing)] 1)
slarp: there may be errors in more functions than these
```

```clojure
(defn nothing [] ())
(defn one [] (do &(nothing) 1))
(defn two [] (do &(nothing) 1))
(defn main [] 0)
```

```text
x.slarp:2: error: cannot borrow Unit
  in: (do &(nothing) 1)
slarp: there may be errors in more functions than these
```

```clojure
(defn lend [xs] (Array.nth xs 0))
(defn one [xs] (do &(lend xs) 1))
(defn two [xs] (do &(lend xs) 1))
(defn main [] 0)
```

```text
x.slarp:2: error: cannot borrow a reference
  in: (do &(lend xs) 1)
slarp: there may be errors in more functions than these
```

```clojure
(defn half [] 0.5)
(defn one [] (mod (half) 2.0))
(defn two [] (bit-and (half) 2.0))
(defn three [] (bit-not (half)))
(defn main [] 0)
```

```text
x.slarp:2: error: mod needs integers
  in: (mod (half) 2.0)
slarp: there may be errors in more functions than these
```

```clojure
(sig half (Fn [] Float64))
(defn half [] 0.5)
(defn one [] (mod (half) 2.0))
(defn two [] (bit-and (half) 2.0))
(defn main [] 0)
```

```text
x.slarp:3: error: mod needs integers
  in: (mod (half) 2.0)
x.slarp:4: error: bit operations need integers
  in: (bit-and (half) 2.0)
```

```clojure
(defn dup [x] (fn [f] (f x x)))
(defn d2 [x] (dup (dup (dup (dup (dup (dup x)))))))
(defn one [] (do (d2 (d2 (d2 (d2 1)))) 1))
(defn two [] (do (d2 (d2 (d2 (d2 1)))) 1))
(defn other [] (nope))
(defn main [] 0)
```

```text
x.slarp:3: error: type too large
x.slarp:5: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

```clojure
(deftype File [fd Int])
(defn close [f] (do @(File.fd f) ()))
(implement drop File close)
(defn make [] (File.init 1))
(defn one [] (let [f (make)] (do @&f 1)))
(defn two [] (let [f (make)] (do @&f 1)))
(defn main [] (nope))
```

```text
x.slarp:5: error: cannot copy File, as File has a drop function
x.slarp:7: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

```clojure
(deftype File [fd Int])
(defn count [] "one")
(defn close [f] (count))
(implement drop File close)
(defn other [] (+ 1 (count)))
(defn main [] 0)
```

```text
x.slarp:5: error: expected Int, got (Ptr Byte)
  in: (+ 1 (count))
  (count) is argument 2 of +, which takes two of one type
slarp: there may be errors in more functions than these
```

```clojure
(defn main [] (count))
(defn count [] "one")
(defn other [] (+ 1 (count)))
```

```text
x.slarp:3: error: expected Int, got (Ptr Byte)
  in: (+ 1 (count))
  (count) is argument 2 of +, which takes two of one type
slarp: there may be errors in more functions than these
```

```clojure
(defn never [] (never))
(defn main [] (never))
(defn other [] (never 1))
(defn wrong [] (nope))
```

```text
x.slarp:2: error: cannot infer type, use the
x.slarp:4: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

A function of the library is right, but not for every type. The error is one of the function that asked for it with that
type, so each that does has its own.

```clojure
(include "std.slarp")
(deftype File [fd Int])
(defn close [f] (do @(File.fd f) ()))
(implement drop File close)
(sig one (Fn [(Ref (Array File))] (Array File)))
(defn one [fs] (Array.filter fs (fn [f] true)))
(sig two (Fn [(Ref (Array File))] (Array File)))
(defn two [fs] (Array.filter fs (fn [f] false)))
(deftype Sock [fd Int])
(sig Sock.close (Fn [(Ref Sock)] Unit))
(defn Sock.close [s] ())
(implement drop Sock Sock.close)
(sig three (Fn [(Ref (Array Sock))] (Array Sock)))
(defn three [ss] (Array.sort ss (fn [a b] true)))
(defn main [] (nope))
```

```text
std/core.slarp:193: error: cannot copy File, as File has a drop function, in Array.filter (Fn [(Ref (Array File)) (Fn [(Ref File)] Bool)] (Array File)) from x.slarp:6
std/core.slarp:193: error: cannot copy File, as File has a drop function, in Array.filter (Fn [(Ref (Array File)) (Fn [(Ref File)] Bool)] (Array File)) from x.slarp:8
std/core.slarp:236: error: cannot copy Sock, as Sock has a drop function, in Array.sort (Fn [(Ref (Array Sock)) (Fn [(Ref Sock) (Ref Sock)] Bool)] (Array Sock)) from x.slarp:14
x.slarp:15: error: unknown function: nope
  in: (nope)
```

One without a sig that only hands its argument on is that function, and one that made the wrong type can be at fault for all.

```clojure
(include "std.slarp")
(deftype File [fd Int])
(defn close [f] (do @(File.fd f) ()))
(implement drop File close)
(defn keep [xs] (Array.filter xs (fn [x] true)))
(defn one [] (let [fs [(File.init 1)]] (Array.length &(keep &fs))))
(defn two [] (let [fs [[(File.init 1)]]] (Array.length &(keep &fs))))
(defn main [] (nope))
```

```text
std/core.slarp:193: error: cannot copy File, as File has a drop function, in Array.filter (Fn [(Ref (Array File)) (Fn [(Ref File)] Bool)] (Array File)) from x.slarp:5
x.slarp:8: error: unknown function: nope
  in: (nope)
slarp: there may be errors in more functions than these
```

```clojure
(include "std.slarp")
(deftype File [fd Int])
(defn close [f] (do @(File.fd f) ()))
(implement drop File close)
(defn make [] [(File.init 1)])
(defn one [] (Array.length &(Array.filter &(make) (fn [f] true))))
(defn two [] (Array.length &(Array.filter &(make) (fn [f] true))))
(defn main [] (nope))
```

```text
std/core.slarp:193: error: cannot copy File, as File has a drop function, in Array.filter (Fn [(Ref (Array File)) (Fn [(Ref File)] Bool)] (Array File)) from x.slarp:6
x.slarp:8: error: unknown function: nope
  in: (nope)
slarp: there may be errors in more functions than these
```

```clojure
(include "std.slarp")
(deftype File [fd Int])
(defn close [f] (do @(File.fd f) ()))
(implement drop File close)
(sig make (Fn [] (Fn [] Int)))
(defn make [] (let [f (File.init 1)] (fn [] @(File.fd &f))))
(sig one (Fn [] Int))
(defn one [] (let [g (make)] (do @&g 1)))
(defn two [] (let [f (File.init 1) h (fn [x] (+ x @(File.fd &f)))] (do @&h (h 1))))
(defn main [] 0)
```

```text
x.slarp:8: error: cannot copy (Fn [] Int), as x.slarp:6 makes a (Fn [] Int) that holds File, which has a drop function
x.slarp:9: error: cannot copy (Fn [Int] Int), as x.slarp:9 makes a (Fn [Int] Int) that holds File, which has a drop function
```

```clojure
(include "std.slarp")
(deftype File [fd Int])
(defn close [f] (do @(File.fd f) ()))
(implement drop File close)
(defn make [] (let [f (File.init 1)] (fn [] @(File.fd &f))))
(defn one [] (let [g (make)] (do @&g 1)))
(defn two [] (+ 1 (make)))
(defn main [] 0)
```

```text
x.slarp:7: error: expected Int, got (Fn [] Int)
  in: (+ 1 (make))
  (make) is argument 2 of +, which takes two of one type
slarp: there may be errors in more functions than these
```

The line about more errors comes if there is one that is not said, or if something was not looked at. Here `Shop.pick`
could be wrong for the types that `one` has.

```clojure
(defmodule Shop (defn pick [a b] a) (defn zero [] 0))
(defn one [] (do (Shop.pick 1 2) (nope)))
(defn main [] 0)
```

```text
x.slarp:2: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

```clojure
(defmodule Shop (defn pick [a b] a) (defn zero [] (do (pick 1 2) (nope))))
(defn main [] 0)
```

```text
x.slarp:1: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

```clojure
(defn pick [a b] a)
(defmacro first [a b] `(pick %a %b))
(defn one [] (do (first 1 2) (nope)))
(defn main [] 0)
```

```text
x.slarp:3: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

```clojure
(defn pick [a b] a)
(defmacro first [a b] a)
(defn one [] (nope))
(defn main [] (first (pick 1 2) 3))
```

```text
x.slarp:3: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
```

```clojure
(defn pe [a b] a)
(defn one [] (nope))
(defn main [] 0)
```

```text
x.slarp:2: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
```

```clojure
(defmacro first [a b] a)
(defn one [] (do (first 1 2) (nope)))
(defn main [] 0)
```

```text
x.slarp:2: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
```

Whoever uses a function without a type waits, also as a drop function, an export, `main` or for a type of its own.

```clojure
(deftype File [fd Int])
(defn close [f] (nothing))
(defn nothing [] (nope))
(implement drop File close)
(defn main [] 0)
```

```text
x.slarp:3: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

```clojure
(deftype (Box a) [x a])
(defn close [b] (nothing))
(defn nothing [] (nope))
(implement drop Box close)
(defn main [] 0)
```

```text
x.slarp:3: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

```clojure
(defn one [] (nope))
(defn two [x] (one))
(export two "two")
(defn main [] 0)
```

```text
x.slarp:1: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

```clojure
(defn one [] (nope))
(defn main [x] (one))
```

```text
x.slarp:1: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

```clojure
(defn one [] (nope))
(sig two (Fn [a] Int))
(defn two [x] (do (one) 1))
(defn main [] (two 1))
```

```text
x.slarp:1: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

```clojure
(defn one [] (nope))
(defn two [] (+ (one) 1))
(defn main [] 0)
```

```text
x.slarp:1: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

A function with an error waits for nothing else: that is its one error.

```clojure
(deftype File [fd Int])
(defn close [f] (nope))
(implement drop File close)
(defn two [] (nope))
(export two "two")
(defn main [] (nope))
```

```text
x.slarp:2: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
x.slarp:4: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
x.slarp:6: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
```

An array without `alloc` is an error of the program. It is only given if there is no other.

```clojure
(defn one [] (nope))
(defn two [] (Array.length &[1 2]))
(defn main [] 0)
```

```text
x.slarp:1: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0))
(sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(defn one [] (nope))
(defn two [] (Array.length &[1 2]))
(defn main [] 0)
```

```text
x.slarp:3: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
```

```clojure
(defn one [] (nope))
(defn two [n] (fn [] n))
(defn main [] ((two 1)))
```

```text
x.slarp:1: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

One that ends the run while the functions are looked at leaves some that were not.

```clojure
(sig one (Fn [] Int))
(defn two [] (+ 1 "s"))
(defn main [] 0)
```

```text
x.slarp:2: error: expected Int, got (Ptr Byte)
  in: (+ 1 "s")
  "s" is argument 2 of +, which takes two of one type
x.slarp:1: error: sig without defn: one
slarp: there may be errors in more functions than these
```

The first error that was found is always there, also if it can follow from a later one. That is then left out.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0))
(sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn one [] (+ 1 (two)))
(defn two [] (let [xs [1] n (eat xs)] (do (eat xs) "s")))
(defn main [] 0)
```

```text
x.slarp:5: error: expected Int, got (Ptr Byte)
  in: (+ 1 (two))
  (two) is argument 2 of +, which takes two of one type
slarp: there may be errors in more functions than these
```

Of two later ones that can follow from each other, one is left.

```clojure
(defn first [] (nope))
(defn even [n] (if (= n 0) "yes" (+ 1 (odd (- n 1)))))
(defn odd [n] (if (= n 0) "no" (* 2 (even (- n 1)))))
(defn main [] 0)
```

```text
x.slarp:1: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
x.slarp:3: error: expected (Ptr Byte), got Int
  in: (if (= n 0) "no" (* 2 (even (- n 1))))
  (* 2 (even (- n 1))) is a branch of if, and all have one type
slarp: there may be errors in more functions than these
```

The same error at the same line is not said twice, though both functions have it. What comes after it is.

```clojure
(defn one [] (nope)) (defn two [] (nope))
(defn other [] (nope))
(defn main [] 0)
```

```text
x.slarp:1: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
x.slarp:2: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

```clojure
(defn one [] "a\q") (defn two [] "a\q")
(defn other [] (nope))
(defn main [] 0)
```

```text
x.slarp:1: error: unknown string escape
x.slarp:2: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
slarp: there may be errors in more functions than these
```

Functions that call each other get their types together, but an error is of the one that has it.

```clojure
(defn b [n] (if (= n 0) 0 (let [f a] n)))
(defn c [n] (nope))
(defn a [n u] (do (b n) (do (set! n (+ n 1)) (the Unit u))))
(defn main [] 0)
```

```text
x.slarp:2: error: unknown function: nope
  in: (nope)
  nothing is included: the library is in (include "std.slarp")
x.slarp:3: error: bad type: (Fn [Int Unit] Unit)
  in: (defn a [n u] (do (b n) (do (set! n (+ n 1)) (the Unit u))))
slarp: there may be errors in more functions than these
```

## Holes

A name that starts with a `?` and means nothing is a hole. The program does not compile, but the compiler
says what goes there: the type, the locals, and what fits, the best first.

```clojure
(defmodule Shop
  (deftype Item [price Int amount Int])
  (private secret)
  (sig secret (Fn [Int] Int))
  (defn secret [x] x)
  (sig total (Fn [(Ref Item)] Int))
  (defn total [item] (* @(Item.price item) @(Item.amount item)))
  (sig discount (Fn [Int Int] Int))
  (defn discount [price percent] (- price (/ (* price percent) 100)))
  (sig is-dear (Fn [(Ref Item)] Bool))
  (defn is-dear [item] (> (total item) 1000)))
(defn main []
  (let [item (Shop.Item.init 5 6)
        percent 10]
    (Shop.discount ? percent)))
```

```text
x.slarp:15: error: hole ? wants Int
  in: (Shop.discount ? percent)
  locals: percent Int, item Shop.Item
  fits: percent
  fits: (Shop.total &item) (Fn [(Ref Shop.Item)] Int)
  fits: @(Shop.Item.price &item) (Fn [(Ref Shop.Item)] (Ref Int))
  fits: @(Shop.Item.amount &item) (Fn [(Ref Shop.Item)] (Ref Int))
  fits: (Shop.discount percent ?) (Fn [Int Int] Int)
```

```clojure
(deftype Shape (Circle [Int]) (Rect [Int Int]) None)
(sig area (Fn [Shape] Int))
(defn area [s] 1)
(defn main [] (area ?shape))
```

```text
x.slarp:4: error: hole ?shape wants Shape
  in: (area ?shape)
  fits: (Shape.None) (Fn [] Shape)
  fits: (Shape.Circle ?) (Fn [Int] Shape)
  fits: (Shape.Rect ? ?) (Fn [Int Int] Shape)
```

A function by its name, and one that is called.

```clojure
(sig apply (Fn [(Fn [Int] Int) Int] Int))
(defn apply [f x] (f x))
(defn twice [x] (* 2 x))
(defn main [] (apply ? 1))
```

```text
x.slarp:4: error: hole ? wants (Fn [Int] Int)
  in: (apply ? 1)
  fits: twice (Fn [Int] Int)
```

```clojure
(defn main [] (let [x 1 b true] (+ 1 (?f x b))))
```

```text
x.slarp:1: error: hole ?f wants (Fn [Int Bool] Int)
  in: (?f x b)
  locals: b Bool, x Int
```

Nothing says what goes here.

```clojure
(defn main [] (let [x ?] 0))
```

```text
x.slarp:1: error: hole ? wants _
  in: (let [x ?] 0)
```

The type variables are those of the sig.

```clojure
(sig pick (Fn [(Ref (Array a)) a] a))
(defn pick [xs other] ?)
```

```text
x.slarp:2: error: hole ? wants a
  in: (defn pick [xs other] ?)
  locals: other a, xs (Ref (Array a))
  fits: other
  fits: (pick xs other) (Fn [(Ref (Array a)) a] a)
```

An error in the types of the same function comes first, also if it is after the hole. An error in another function
does not hide it.

```clojure
(defn f [] (do (+ 1 ?) (+ 2 "s")))
(defn main [] (f))
```

```text
x.slarp:1: error: expected Int, got (Ptr Byte)
  in: (+ 2 "s")
  "s" is argument 2 of +, which takes two of one type
slarp: there may be errors in more functions than these
```

```clojure
(defn f [] (+ 1 ?))
(defn g [] (+ 1 "s"))
```

```text
x.slarp:1: error: hole ? wants Int
  in: (+ 1 ?)
  fits: (f) (Fn [] Int)
x.slarp:2: error: expected Int, got (Ptr Byte)
  in: (+ 1 "s")
  "s" is argument 2 of +, which takes two of one type
```

A hole is never compiled, also not in a function that nobody calls.

```clojure
(defn nobody [x] (+ x ?))
(defn main [] 0)
```

```text
x.slarp:1: error: hole ? wants a
  in: (+ x ?)
  locals: x a
  fits: x
  fits: (nobody x) (Fn [a] a)
```

In safe code nothing is said that safe code cannot use: here `raw` and `leak`.

```clojure
(include-safe "plugin.slarp")
(register raw (Fn [] Int) "getpid")
(defn leak [] (raw))
(defn fine [] 7)
(defn main [] (Guest.go))

; plugin.slarp
(defmodule Guest (defn go [] (+ 1 ?)))
```

```text
plugin.slarp:1: error: hole ? wants Int
  in: (+ 1 ?)
  fits: (fine) (Fn [] Int)
  fits: (Guest.go) (Fn [] Int)
slarp: there may be errors in more functions than these
```

These are names like any other: a `?` elsewhere in a name, and one that is bound or defined.

```clojure
(defn list? [x] 1)
(defn f [?x] ?x)
(defn ?g [] 2)
(defn main [] (let [? 3] (+ (list? 2) (+ (f ?) (?g)))))
```

```clojure
(defmacro ?twice [x] `(* 2 %x))
(defn main [] (?twice 4))
```

A copy only fits of what can be copied, and a value only once if it owns something.

```clojure
(deftype File [fd Int]) (defn close [f] ()) (implement drop File close)
(sig f (Fn [(Ref File)] File))
(defn f [r] ?)
```

```text
x.slarp:3: error: hole ? wants File
  in: (defn f [r] ?)
  locals: r (Ref File)
  fits: (File.init ?) (Fn [Int] File)
  fits: (f r) (Fn [(Ref File)] File)
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main [] (let [xs [1 2]] (+ (Array.length &xs) (eat ?))))
```

```text
x.slarp:4: error: hole ? wants (Array Int)
  in: (eat ?)
  locals: xs (Array Int)
  fits: @&xs
  fits: (Array.push-back @&xs ?) (Fn [(Array a) a] (Array a))
```

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig eat (Fn [(Array Int)] Int))
(defn eat [xs] (Array.length &xs))
(defn main [] (let [xs [1 2]] (eat ?)))
```

```text
x.slarp:4: error: hole ? wants (Array Int)
  in: (eat ?)
  locals: xs (Array Int)
  fits: xs
  fits: (Array.push-back xs ?) (Fn [(Array a) a] (Array a))
```

A reference only fits if it is good for long enough, and no type can have one as its argument: no `(or ? xs)`.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype (Maybe a) (Just [a]) Nothing)
(sig or-else (Fn [(Maybe a) a] a))
(defn or-else [m x] x)
(sig f (Fn [(Ref (Array Int))] (Ref (Array Int))))
(defn f [xs] (let [ys [1]] ?))
```

```text
x.slarp:6: error: hole ? wants (Ref (Array Int))
  in: (let [ys [1]] ?)
  locals: ys (Array Int), xs (Ref (Array Int))
  fits: xs
  fits: (f xs) (Fn [(Ref (Array Int))] (Ref (Array Int)))
```

A hole in a template does not see the locals of who calls the macro.

```clojure
(defmacro m [x] `(+ %x ?))
(defn main [] (let [k 4] (+ k (m 1))))
```

```text
x.slarp:2: error: hole ? wants Int
  in: (+ 1 ?)
```

## Numbers

Literals, operations and casts, in declared and in inferred functions.

```clojure
(register f (Fn [Int] Unit)) (def g 1) (def s (static Int 4)) (sig main (Fn [Int] Int))
(defn main [p] ___)
```

| Program | Error |
| --- | --- |
| `1e+` | `bad number` |
| `1.f32` | `bad number` |
| `1.0i32` | `bad number` |
| `1u7` | `bad number` |
| `1.0f32x` | `bad number` |
| `128i8` | `integer literal out of range for Int8` |
| `-129i8` | `integer literal out of range for Int8` |
| `-0u16` | `integer literal out of range for UInt16` |
| `(do -0i8 -0i16 -00i32 -0i64 0u16 p)` | accepted |
| `-1u16` | `integer literal out of range for UInt16` |
| `256u8` | `integer literal out of range for Byte` |
| `65536u16` | `integer literal out of range for UInt16` |
| `2147483648i32` | `integer literal out of range for Int32` |
| `4294967296u32` | `integer literal out of range for UInt32` |
| `-9223372036854775809i64` | `integer literal out of range for Int` |
| `9223372036854775808i64` | `integer literal out of range for Int` |
| `18446744073709551616u64` | `integer literal out of range for UInt64` |
| `(do (+ true false) 0)` | `expected Int, got Bool` |
| `(do (+ true 1.0) 0)` | `expected Float64, got Bool` |
| `(do (+ 1u32 2i32) 0)` | `expected UInt32, got Int32` |
| `(do (< 1f32 1.0) 0)` | `expected Float32, got Float64` |
| `(do (mod 3.0 2.0) 0)` | `mod needs integers` |
| `(cast Int true)` | `expected a number, got Bool` |
| `(do (cast Bool 1) 0)` | `expected a number, got Bool` |
| `(cast Int)` | `wrong number of arguments: cast` |
| `(do (bit-and 3.0 2.0) 0)` | `bit operations need integers` |
| `(do (bit-shift-left 1f32 2f32) 0)` | `bit operations need integers` |
| `(do (bit-not 1.5) 0)` | `bit operations need integers` |
| `(do (bit-or true false) 0)` | `expected Int, got Bool` |
| `(do (bit-not true) 0)` | `expected Int, got Bool` |
| `(do (bit-xor 1u8 1) 0)` | `expected Byte, got Int` |
| `(do (bit-shift-right 1u16 1u8) 0)` | `expected UInt16, got Byte` |
| `(bit-not 1 2)` | `wrong number of arguments: bit-not` |
| `(bit-and 1)` | `wrong number of arguments: bit-and` |
| `(bit-xor (bit-not p) (bit-shift-right (bit-or p 0x10) (bit-and p 0x3f)))` | accepted |
| `0x` | `bad number` |
| `0xfg` | `bad number` |
| `-0x10` | `bad number` |
| `0x10u8` | `bad number` |
| `0x12345678901234567` | `integer literal too large` |
| `0XaB` | `bad number` |
| `(+ 0xffffffffffffffff (+ 0xaB 0x0))` | accepted |
| `(Pointer.address p)` | `expected a pointer, got Int` |
| `(Pointer.address &g)` | `expected a pointer, got (Ref Int)` |
| `(Pointer.address)` | `wrong number of arguments: Pointer.address` |
| `(do (Pointer.to g) 0)` | `expected a reference, got Int` |
| `(do (Pointer.to s) 0)` | `expected a reference, got (Ptr Int)` |
| `(do (Pointer.to &g &g) 0)` | `wrong number of arguments: Pointer.to` |
| `(do (Pointer.get (Pointer.to &[g]) 0) 0)` | `needs an owner, cannot be used here: (Array Int)` |
| `(do (the (Ptr Byte) (Pointer.to &g)) 0)` | `expected (Ptr Byte), got (Ptr Int)` |
| `(+ (Pointer.get (Pointer.to &g) 0) 1)` | accepted |
| `(do (Pointer.load-seq g) 0)` | `expected a pointer, got Int` |
| `(do (Pointer.load-seq (Pointer.at Byte 0)) 0)` | `an atomic is an Int, UInt64, Int32 or UInt32, not Byte` |
| `(do (Pointer.load-seq (Pointer.at Float64 0)) 0)` | `an atomic is an Int, UInt64, Int32 or UInt32, not Float64` |
| `(do (Pointer.add-seq! (Pointer.to &g)) 0)` | `wrong number of arguments: Pointer.add-seq!` |
| `(do (Pointer.add-seq! (Pointer.to &g) 1u8) 0)` | `expected Int, got Byte` |
| `(do (Pointer.fence-seq 1) 0)` | `wrong number of arguments: Pointer.fence-seq` |
| `(Pointer.load-release (Pointer.to &g))` | `unknown function: Pointer.load-release` |
| `(do (Pointer.fence-relaxed) 0)` | `unknown function: Pointer.fence-relaxed` |
| `(do (Pointer.store-acquire! (Pointer.to &g) 1) 0)` | `unknown function: Pointer.store-acquire!` |
| `(+ (Pointer.add-acq-rel! (Pointer.to &g) 2) (Pointer.compare-swap-seq! (Pointer.to &g) 1 2))` | accepted |
| `(- (Pointer.address (Pointer.add s 1)) (Pointer.address s))` | accepted |
| `(do (Pointer.at Int true) 0)` | `expected Int, got Bool` |
| `(do (Pointer.at Int 1u64) 0)` | `expected Int, got UInt64` |
| `(do (Pointer.at Unit 0) 0)` | `bad type` |
| `(do (Pointer.at (Ref Int) 0) 0)` | `bad type` |
| `(do (Pointer.at Nope 0) 0)` | `bad type` |
| `(do (Pointer.at Int) 0)` | `wrong number of arguments: Pointer.at` |
| `(do (Pointer.get (Pointer.at (Array Int) 0) 0) 0)` | `needs an owner, cannot be used here: (Array Int)` |
| `(Pointer.get (Pointer.at Int (Pointer.address s)) 0)` | accepted |
| `(do (Pointer.set! (Pointer.at (Ptr Byte) (Pointer.address s)) 0 "x") 0)` | accepted |

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defn decimals [] (do 1e+1 1.0E-2f32 1f64 0.1 3.14f32))` | accepted |
| `(def z -0i32)` | accepted |
| `(deftype Float32 T)` | `already defined: Float32` |
| `(deftype UInt8 T)` | `already defined: UInt8` |
| `(deftype Floats [x Float32 y Float64])` | accepted |
| `(defn bad [] (+ 1.0 1))` | `expected Float64, got Int` |
| `(defn bad [] (cast Int "x"))` | `expected a number, got (Ptr Byte)` |
| `(defn bad [x] (do (cast Bool 1) x))` | `expected a number, got Bool` |
| `(defn bad [x] (do (mod 1f32 2f32) x))` | `mod needs integers` |
| `(defn good [x] (do (cast UInt32 1) (mod 1i32 2i32) x))` | accepted |
| `(defn bad [] (mod 1f32 2f32))` | `mod needs integers` |
| `(defn bad [x] (do (bit-and 1f32 2f32) x))` | `bit operations need integers` |
| `(defn bad [] (bit-shift-right 1.0 2.0))` | `bit operations need integers` |
| `(defn bad [] (bit-not 1.5))` | `bit operations need integers` |
| `(defn bad [x] (do (bit-not 1.5) x))` | `bit operations need integers` |
| `(defn bad [x] (do (bit-not true) x))` | `expected Int, got Bool` |
| `(defn bad [x] (do (Pointer.address 1) x))` | `expected a pointer, got Int` |
| `(defn bad [x] (do (Pointer.at Int 1.5) x))` | `expected Int, got Float64` |
| `(defn bad [x] (do (Pointer.at Unit 0) x))` | `bad type` |
| `(defn main [] (let [Byte 5] ((fn [] (Pointer.address (Pointer.at Byte 0))))))` | accepted |
| `(defn main [] (let [Byte 5] ((fn [] (Pointer.address (Pointer.at Byte Byte))))))` | `capturing needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)` |
| `(defn bad [x] (bit-not (not x)))` | `expected Int, got Bool` |
| `(defn good [x y] (bit-not (bit-or x (bit-shift-left y 1u8))))` | accepted |
| `(defn bad [p] (Pointer.address (+ p 1)))` | `expected a pointer, got Int` |
| `(defn bad [x] (do (Pointer.to 1.5) x))` | `expected a reference, got Float64` |
| `(sig first (Fn [(Ref a)] (Ptr a))) (defn first [r] (Pointer.to r))` | accepted |
| `(defn bad [x] (do (Pointer.load-seq 1) x))` | `expected a pointer, got Int` |
| `(defn read [p] (Pointer.load-seq p)) (defn bad [] (read (Pointer.at Byte 0)))` | `an atomic is an Int, UInt64, Int32 or UInt32, not Byte, in read (Fn [(Ptr Byte)] Byte) from x.slarp:1` |
| `(defn read [p] (Pointer.load-seq p)) (defn good [] (+ 1u32 (read (Pointer.at UInt32 0))))` | accepted |
| `(defn good [p] (Pointer.address (Pointer.add p 1)))` | accepted |
| `(defn bad [] (Pointer.at Int 1.5))` | `expected Int, got Float64` |
| `(defn bad [n] (Pointer.at Unit n))` | `bad type` |
| `(defn good [n] (Pointer.get (Pointer.at Float32 n) 0))` | accepted |
| `(sig first (Fn [(Ptr a)] a)) (defn first [p] (Pointer.get (Pointer.at a (Pointer.address p)) 0))` | accepted |

```clojure
(defn limits [] (do 000127i8 -128i8 255u8 65535u16 2147483647i32
  4294967295u32 -9223372036854775808i64 9223372036854775807i64 18446744073709551615u64))
```

```clojure
(defn twice [x] (+ x x))
(defn main [] (do (twice true) 0))
```

```text
x.slarp:1: error: expected Int, got Bool, in twice (Fn [Bool] Bool) from x.slarp:2
```

```clojure
(defn twice [x] (+ x x))
(defn main [] (cast Int (+ (twice 1.25) (cast Float64 (mod 7u32 2u32)))))
```

The bits of an integer, of any width. A generic function is checked for each type it is used with.

```clojure
(defn mask [x] (bit-and x (bit-not x)))
(defn main [] (do (mask 1u8) (mask 1.5) 0))
```

```text
x.slarp:1: error: bit operations need integers, in mask (Fn [Float64] Float64) from x.slarp:2
```

```clojure
(defn flip [x] (bit-not x))
(defn main [] (do (flip 1i16) (flip 2.5f32) 0))
```

```text
x.slarp:1: error: bit operations need integers, in flip (Fn [Float32] Float32) from x.slarp:2
```

```clojure
(defn mask [x] (bit-xor x (bit-shift-left x x)))
(defn flip [x] (bit-not x))
(defn main [] (+ (cast Int (mask 3u8)) (+ (mask 1) (cast Int (flip (flip 2i32))))))
```

## Vectors

What an operator takes, what a vector has, and which numbers have to be there when it is compiled.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free") (def s (static Float32x4 4))
(sig main (Fn [] Int))
(defn main [] (let [v (Float32x4.splat 1.0f32) w (Int32x4.splat 1i32) m (Boolx4.splat true)] (do ___ 0)))
```

| Program | Error |
| --- | --- |
| `(+ (* v v) (/ v (- v v)))` | accepted |
| `(+ (* w w) (- w w))` | accepted |
| `(/ w w)` | `vectors of integers have no / and no mod` |
| `(mod w w)` | `vectors of integers have no / and no mod` |
| `(mod v v)` | `mod needs integers` |
| `(bit-xor (bit-and w w) (bit-or w (bit-not w)))` | accepted |
| `(bit-and v v)` | `bit operations need integers` |
| `(bit-not v)` | `bit operations need integers` |
| `(bit-xor (bit-and m m) (bit-or m (bit-not m)))` | accepted |
| `(+ m m)` | `a mask only has bit-and, bit-or, bit-xor and bit-not` |
| `(bit-shift-left m 1)` | `a mask only has bit-and, bit-or, bit-xor and bit-not` |
| `(bit-shift-left w (bit-shift-right 4 1))` | accepted |
| `(bit-shift-left w 2i32)` | `expected Int, got Int32` |
| `(bit-shift-left w w)` | `expected Int, got Int32x4` |
| `(bit-shift-right v 1)` | `bit operations need integers` |
| `(+ v w)` | `expected Float32x4, got Int32x4` |
| `(+ v 1.0f32)` | `expected Float32x4, got Float32` |
| `(= v v)` | `cannot compare Float32x4` |
| `(< w w)` | `cannot compare Int32x4` |
| `(= m m)` | `cannot compare Boolx4` |
| `(if (Boolx4.any (Float32x4.lt v v)) 1 2)` | accepted |
| `(if (Float32x4.lt v v) 1 2)` | `expected Bool, got Boolx4` |
| `(not m)` | `expected Bool, got Boolx4` |
| `(Float32x4.select (Int32x4.eq w w) v v)` | accepted |
| `(Float32x4.select (Int16x8.eq (Int16x8.splat 1i16) (Int16x8.splat 1i16)) v v)` | `expected Boolx4, got Boolx8` |
| `(Float32x4.init 1.0f32 2.0f32 3.0f32 4.0f32)` | accepted |
| `(Float32x4.init 1.0f32 2.0f32 3.0f32)` | `wrong number of arguments: Float32x4.init` |
| `(Float32x4.init 1.0f32 2.0f32 3.0f32 4.0)` | `expected Float32, got Float64` |
| `(+ (Float32x4.lane v 0) (Float32x4.lane v 3))` | accepted |
| `(Float32x4.lane v 4)` | `a lane has to be a literal from 0 to 3` |
| `(Float32x4.lane v -1)` | `a lane has to be a literal from 0 to 3` |
| `(Float32x4.lane v (+ 1 1))` | `a lane has to be a literal from 0 to 3` |
| `(Float32x4.lane v 1u8)` | `a lane has to be a literal from 0 to 3` |
| `(Boolx4.lane m 4)` | `a lane has to be a literal from 0 to 3` |
| `(Float32x4.set-lane v 3 1.0f32)` | accepted |
| `(Float32x4.set-lane v 4 1.0f32)` | `a lane has to be a literal from 0 to 3` |
| `(Float32x4.shuffle v v 0 7 4 3)` | accepted |
| `(Float32x4.shuffle v v 0 8 4 3)` | `a lane has to be a literal from 0 to 7` |
| `(Float32x4.shuffle v v 0 1 2)` | `wrong number of arguments: Float32x4.shuffle` |
| `(cast Int32x4 (cast Float32x4 (cast UInt32x4 w)))` | accepted |
| `(cast Float32x4 v)` | accepted |
| `(cast Float64x2 v)` | `cannot cast to Float64x2, got Float32x4` |
| `(cast Float32x4 1.0f32)` | `cannot cast to Float32x4, got Float32` |
| `(cast Int w)` | `cannot cast to Int, got Int32x4` |
| `(cast Boolx4 w)` | `cannot cast to Boolx4, got Int32x4` |
| `(cast Int32x4 m)` | `cannot cast to Int32x4, got Boolx4` |
| `(Int32x4.from-bytes (Float32x4.to-bytes v))` | accepted |
| `(Bytex16.to-bytes (Bytex16.splat 1u8))` | `unknown function: Bytex16.to-bytes` |
| `(Boolx4.sum m)` | `unknown function: Boolx4.sum` |
| `(Int32x4.sqrt w)` | `unknown function: Int32x4.sqrt` |
| `(Int32x4.abs w)` | accepted |
| `(UInt32x4.abs (cast UInt32x4 w))` | `unknown function: UInt32x4.abs` |
| `(Int64x2.low (Int64x2.splat 1))` | `unknown function: Int64x2.low` |
| `(Int64x2.eq (Int32x4.low w) (Int32x4.high w))` | accepted |
| `(Float32x4.store! &[1.0f32] 0 (Float32x4.load &[1.0f32] 0))` | accepted |
| `(Float32x4.load &[1.0] 0)` | `expected (Ref (Array Float32)), got (Ref (Array Float64))` |
| `(Float32x4.load [1.0f32] 0)` | `expected (Ref (Array Float32)), got (Array Float32)` |
| `(Pointer.set! s 1 (+ (Pointer.get s 0) v))` | accepted |
| `(Pointer.call (Fn [Float32x4] Int) (Pointer.at Int 0) v)` | `cannot be passed to or from C: Float32x4` |

```clojure
___
```

| Program | Error |
| --- | --- |
| `(sig f (Fn [UInt8x16 Int64x2] Unit)) (defn f [a b] (do (+ a (Bytex16.splat 1u8)) (+ b (Intx2.splat 1)) ()))` | accepted |
| `(defn f [x] (do (cast Float64x2 (Float32x4.splat 1.0f32)) x))` | `cannot cast to Float64x2, got Float32x4` |
| `(defn f [x] (cast Int32x4 x)) (defn main [] (do (f (Float32x4.splat 1.0f32)) (f (UInt32x4.splat 1u32)) 0))` | accepted |
| `(defn f [x] (do (Float32x4.lane (Float32x4.splat 1.0f32) 4) x))` | `a lane has to be a literal from 0 to 3` |
| `(defn f [x] (do (bit-shift-left (Int32x4.splat 1i32) 1i32) x))` | `expected Int, got Int32` |
| `(defn f [v] (Int32x4.sum v)) (export f)` | `cannot be passed to or from C: Int32x4` |
| `(deftype Boolx4 T)` | `already defined: Boolx4` |
| `(deftype Int64x2 T)` | `already defined: Int64x2` |
| `(defmodule Float32x4 (defn sum [v] v))` | `already defined: Float32x4.sum` |
| `(defmodule Float32x4 (defn dot [a b] (sum (* a b))) (defn sum [v] v))` | `already defined: Float32x4.sum` |
| `(defmodule Float32x4 (defn dot [a b] (Float32x4.sum (* a b)))) (defn f [v] (Float32x4.dot v v))` | accepted |
| `(deftype Body [at Float32x4 seen Boolx4]) (defn f [b] (Boolx4.all @(Body.seen b)))` | accepted |

A generic function is checked for each vector that it is used with.

```clojure
(defn half [a b] (/ (+ a b) (+ b b)))
(defn main [] (do (half 1 2) (half (Float32x4.splat 1.0f32) (Float32x4.splat 1.0f32)) 0))
```

```clojure
(defn half [a b] (/ (+ a b) (+ b b)))
(defn main [] (do (half 1 2) (half (Int32x4.splat 1i32) (Int32x4.splat 1i32)) 0))
```

```text
x.slarp:1: error: vectors of integers have no / and no mod, in half (Fn [Int32x4 Int32x4] Int32x4) from x.slarp:2
```

```clojure
(defn twice [x] (bit-shift-left x x))
(defn main [] (do (twice 1) (twice (Int32x4.splat 1i32)) 0))
```

```text
x.slarp:1: error: expected Int, got Int32x4, in twice (Fn [Int32x4] Int32x4) from x.slarp:2
```

## Ownership

`a : (Array Int)` is a parameter, so it is owned by the function.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype P [x Int xs (Array Int)]) (deftype S A (B [Int (Array Int)]))
(sig use (Fn [(Ref (Array Int))] Int)) (defn use [r] 0)
(sig eat (Fn [(Array Int)] Int)) (defn eat [a] 0)
(sig same (Fn [(Ref Int) (Ref Int)] (Ref Int))) (defn same [a b] a)
(sig f (Fn [(Array Int) (Ref (Array Int)) S Bool] Int)) (defn f [a r s c]
___)
```

| Program | Error |
| --- | --- |
| `(if c (eat a) (eat a))` | accepted |
| `(cond c (eat a) (not c) 0 (eat a))` | accepted |
| `(let [b [1]] (do (eat b) (set! b [2]) (eat b)))` | accepted |
| `(let [b [1]] (do (while c (do (eat b) (set! b [2]))) (eat b)))` | accepted |
| `(+ (let [r2 &a] (use r2)) (eat a))` | accepted |
| `(+ @(same (Array.nth &a 0) (Array.nth r 0)) (eat a))` | accepted |
| `(+ (eat a) (eat a))` | `used after move: a` |
| `(+ (eat a) (use &a))` | `used after move: a` |
| `(let [b a] (use &a))` | `used after move: a` |
| `(do (if c (eat a) 0) (use &a))` | `used after move: a` |
| `(do (if c 0 (eat a)) (use &a))` | `used after move: a` |
| `(do (when c (eat a)) (use &a))` | `used after move: a` |
| `(do (and c (= (eat a) 0)) (use &a))` | `used after move: a` |
| `(do (while c (eat a)) 0)` | `moved in a loop: a` |
| `(do (while (= (eat a) 0) ()) 0)` | `moved in a loop: a` |
| `(let [p (P.init 1 a)] (use &a))` | `used after move: a` |
| `(let [r2 &a] (+ (eat a) (use r2)))` | `still borrowed: a` |
| `(let [e (Array.nth &a 0)] (+ (eat a) @e))` | `still borrowed: a` |
| `(let [b [1] e (Array.nth &b 0)] (do (set! b [2]) @e))` | `still borrowed: b` |
| `(let [b [1] e (same (Array.nth &b 0) (Array.nth r 0))] (do (set! b [2]) @e))` | `still borrowed: b` |
| `(let [b [1] e (if c (Array.nth &b 0) (Array.nth r 0))] (do (set! b [2]) @e))` | `still borrowed: b` |
| `@(same (Array.nth &a 0) &(eat a))` | `still borrowed: a` |
| `@(let [b [1]] (Array.nth &b 0))` | `reference outlives the value it borrows` |
| `@(if c (Array.nth &[1] 0) (Array.nth r 0))` | `reference outlives the value it borrows` |
| `(let [r2 r] (do (set! r2 &a) 0))` | `cannot set!: r2` |
| `(match-ref &s (S.B n xs) (match s (S.B m _) m _ @n) _ 0)` | `still borrowed: s` |
| `(match s (S.B n _) n)` | `match does not cover: A` |
| `(match s (S.B n) n _ 0)` | `wrong number of arguments: S.B` |
| `(match s (S.C n) n _ 0)` | `not a pattern for S` |
| `(match &s _ 0)` | `match needs a value, use match-ref for (Ref S)` |
| `(match-ref s _ 0)` | `match-ref needs a reference, got S` |
| `(match c _ 0)` | `cannot match Bool` |
| `(eat r)` | `expected (Array Int), got (Ref (Array Int))` |
| `(use a)` | `expected (Ref (Array Int)), got (Array Int)` |
| `(do (Array.aset! &[a] 0 [1]) 0)` | `needs an owner, cannot be used here: (Array Int)` |
| `(do (P.set-xs! &(P.init 1 a) [1]) 0)` | `needs an owner, cannot be used here: (Array Int)` |
| `(do (P.y &(P.init 1 a)) 0)` | `unknown function: P.y` |
| `(eat [1 true])` | `expected Int, got Bool` |
| `(do [()] 0)` | `cannot store in an array: Unit` |
| `(do &r 0)` | `cannot borrow a reference` |
| `@1` | `expected a reference, got Int` |
| `(let [b [1] x (let [r2 &b] r2)] (do (set! b [2]) (use x)))` | `still borrowed: b` |
| `(let [b [1] e (if c (Array.nth r 0) (Array.nth &b 0))] (do (set! b [2]) @e))` | `still borrowed: b` |
| `(let [p (P.init 1 a) xs (P.xs &p)] (do (set! p (P.init 1 [1])) (use xs)))` | `still borrowed: p` |
| `@(Array.nth &a (eat a))` | `still borrowed: a` |
| `(do (Array.aset! &a 0 (eat a)) 0)` | `still borrowed: a` |
| `(let [p (P.init 1 a)] (do (P.set-x! &p (let [q p] 1)) 0))` | `still borrowed: p` |
| `(do (Pointer.get (Array.unsafe-raw &[a]) 0) 0)` | `needs an owner, cannot be used here: (Array Int)` |
| `(do (Pointer.set! (Array.unsafe-raw &[a]) 0 [1]) 0)` | `needs an owner, cannot be used here: (Array Int)` |
| `(do (Array.append-raw [a] (Array.unsafe-raw &[a]) 1) 0)` | `needs an owner, cannot be used here: (Array Int)` |
| `(do (Array.append-raw a (Array.unsafe-raw &a) 1) 0)` | `used after move: a` |
| `(do (Array.append-raw a (Array.unsafe-raw r)) 0)` | `wrong number of arguments: Array.append-raw` |
| `(do (Array.append-raw a "text" 1) 0)` | `expected (Ptr Int), got (Ptr Byte)` |
| `(do (Array.append-raw a (Array.unsafe-raw r) true) 0)` | `expected Int, got Bool` |
| `(do (Array.append-raw r (Array.unsafe-raw r) 1) 0)` | `expected an array, got (Ref (Array Int))` |
| `(eat (Array.append-raw a (Array.unsafe-raw r) 1))` | accepted |
| `(do (set! a [1]) 0)` | `cannot set!: a` |

## Sums that own nothing

The variants of a sum overlap. So while a reference points inside one, replacing it is as bad as
moving it, even when it owns nothing.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype Q (I [Int]) (T [(Ptr Byte)])) (deftype W [n Int q Q]) (deftype E Lo Hi)
(defn f [] ___)
```

| Program | Error |
| --- | --- |
| `(let [s (Q.T "x")] (match-ref &s (Q.T p) (do (set! s (Q.I 1)) @p) _ "y"))` | `still borrowed: s` |
| `(let [w (W.init 1 (Q.T "x")) q (W.q &w)] (do (set! w (W.init 1 (Q.I 1))) @q))` | `still borrowed: w` |
| `(let [w (W.init 1 (Q.T "x"))] (W.set-q! &w (Q.I 1)))` | `cannot be replaced in place: Q` |
| `(let [xs [(Q.T "x")]] (Array.aset! &xs 0 (Q.I 1)))` | `cannot be replaced in place: Q` |
| `(let [xs [(W.init 1 (Q.I 1))]] (Array.aset! &xs 0 (W.init 1 (Q.I 1))))` | `cannot be replaced in place: W` |
| `(let [s (Q.T "x")] (do (match-ref &s (Q.T p) @p _ "y") (set! s (Q.I 1)) s))` | accepted |
| `(let [w (W.init 1 (Q.I 1)) q (W.q &w)] (do (W.set-n! &w 2) @q))` | accepted |
| `(let [es [(E.Lo)] e (Array.nth &es 0)] (do (Array.aset! &es 0 (E.Hi)) @e))` | accepted |
| `(let [x 1 r &x] (do (set! x 2) @r))` | accepted |

## Replace

`(replace! place value)` is `set!` for a part of a local, and gives what was there. So for that local
the same rules hold.

```clojure
(include "std/std.slarp")
(deftype Point [x Int ys (Array Int)])
(deftype View [r (Ref Int)])
(deftype Box [s (Maybe Int)])
(defn first [xs] (Array.nth xs 0))
(defmodule Point (defn pick [p] (Array.nth (Point.ys p) 0)))
(defn main [] ___)
```

| Program | Error |
| --- | --- |
| `(let [p (Point.init 1 [2])] (replace! (Point.x &p) 5))` | accepted |
| `(let [p (Point.init 1 [2])] (replace! (Point.pick &p) 5))` | `replace! needs a field or an element of a local` |
| `(let [mine [1] r &mine Point.ys (fn [p] r) p (Point.init 1 [2])] (replace! (Point.ys &p) [3]))` | `replace! needs a field or an element of a local` |
| `(let [Point.y 5 p (Point.init 1 [2])] (do (replace! (Point.ys &p) [3]) Point.y))` | accepted |
| `(let [a 1 b 2 v (View.init &a) w (View.r &v)] (do (replace! (View.r &v) &b) @@w))` | `still borrowed: v` |
| `(let [b (Box.init (Maybe.Just 1))] (match-ref (Box.s &b) (Maybe.Just n) (do (replace! (Box.s &b) (Maybe.Nothing)) @n) (Maybe.Nothing) 0))` | `still borrowed: b` |
| `(let [a [1] old (let [v (View.init (first &a))] (replace! (View.r &v) (first &a)))] (do (set! a []) @old))` | `still borrowed: a` |
| `(let [p (Point.init 1 [2]) old (replace! (Point.ys &p) [3])] (Array.length &old))` | accepted |
| `(let [p (Point.init 1 [2])] (replace! (Array.nth (Point.ys &p) 0) 5))` | accepted |
| `(let [xs [[1]] ys (replace! (Array.nth &xs 0) [2 3])] (do (set! xs (Array.push-back xs ys)) (Array.length &xs)))` | accepted |
| `(let [p (Point.init 1 [2]) r (Point.ys &p)] (do (Array.length r) (replace! (Point.x &p) 3)))` | accepted |
| `(let [p (Point.init 1 [2]) r (Point.ys &p)] (do (replace! (Point.ys &p) [3]) (Array.length r)))` | `still borrowed: p` |
| `(let [p (Point.init 1 [2])] (Array.length &(replace! (Point.ys &p) (do (set! p (Point.init 1 [])) [3]))))` | `still borrowed: p` |
| `(let [a 1 b 2 v (View.init &a)] @(replace! (View.r &v) &b))` | accepted |
| `(let [a 1 v (View.init &a) b 2] @(replace! (View.r &v) &b))` | `reference outlives the value it borrows` |
| `(let [a 1 v (View.init &a)] (let [b 2] @(replace! (View.r &v) &b)))` | `reference outlives the value it borrows` |
| `(let [a [1] b [2] v (View.init (first &a))] (do (replace! (View.r &v) (first &b)) (set! b []) @(View.r &v)))` | `still borrowed: b` |
| `(let [x 1] (replace! &x 5))` | `replace! needs a field or an element of a local` |
| `(let [xs [1]] (replace! (first &xs) 5))` | `replace! needs a field or an element of a local` |
| `(replace! (Point.x &(Point.init 1 [2])) 5)` | `replace! needs a field or an element of a local` |
| `(let [p (Point.init 1 [2]) f (fn [] (replace! (Point.x &p) 5))] 0)` | `cannot set!: p` |
| `(let [p (Point.init 1 [2]) q p] (replace! (Point.x &p) 5))` | `used after move: p` |
| `(let [p (Point.init 1 [2])] (replace! (Point.x &p) true))` | `expected Int, got Bool` |
| `(let [p (Point.init 1 [2])] (replace! (Point.x &p)))` | `wrong number of arguments: replace!` |
| `(replace! 1 5)` | `expected a reference, got Int` |

A parameter is not a place of its own.

```clojure
(deftype Point [x Int y Int])
___
```

| Program | Error |
| --- | --- |
| `(sig f (Fn [(Ref Point)] Int)) (defn f [p] (replace! (Point.x p) 5))` | `replace! needs a field or an element of a local` |
| `(sig f (Fn [Point] Int)) (defn f [p] (replace! (Point.x &p) 5))` | `cannot set!: p` |
| `(defn f [p] (let [q p] (do (replace! (Point.x &q) 5) q)))` | accepted |

## Closures

As above, `a : (Array Int)` is owned, `r` is a reference and `n` an `Int`.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(sig use (Fn [(Ref (Array Int))] Int)) (defn use [r] 0)
(sig eat (Fn [(Array Int)] Int)) (defn eat [a] 0)
(sig call (Fn [(Fn [] Int)] Int)) (defn call [g] (g))
(sig once (Fn [(Fn [Int] Int)] Int)) (defn once [g] (g 1))
(sig get (Fn [(Ref (Array Int))] (Fn [] (Ref Int)))) (defn get [r] (the (Fn [] (Ref Int)) (fn [] (Array.nth r 0))))
(sig f (Fn [(Array Int) (Ref (Array Int)) Int Bool] Int)) (defn f [a r n c]
___)
```

| Program | Error |
| --- | --- |
| `(let [g (fn [x] x)] 0)` | `cannot infer type, use the` |
| `(the Int (fn [x] x))` | `expected Int, got (Fn [_] _)` |
| `(call (fn [x] x))` | `expected (Fn [] Int), got (Fn [_] _)` |
| `(call (fn x 1))` | `bad parameters` |
| `(call (fn [] 1 2))` | `wrong number of arguments: fn` |
| `(once (fn [1] 2))` | `expected a name` |
| `(call (fn [] true))` | `expected (Fn [] Int), got (Fn [] Bool)` |
| `(call (fn [] nope))` | `unbound symbol: nope` |
| `(call once)` | `expected (Fn [] Int), got (Fn [(Fn [Int] Int)] Int)` |
| `(do (= call call) 0)` | `cannot compare (Fn [(Fn [] Int)] Int)` |
| `(call (fn [] (eat a)))` | `cannot move out of a closure: a` |
| `(call (fn [] (call (fn [] (use &a)))))` | `cannot move out of a closure: a` |
| `(call (fn [] (do (set! n 1) n)))` | `cannot set!: n` |
| `(let [e (Array.nth &a 0)] (+ (call (fn [] (use &a))) @e))` | `still borrowed: a` |
| `(+ (call (fn [] (use &a))) (use &a))` | `used after move: a` |
| `(+ (eat a) (call (fn [] (use &a))))` | `used after move: a` |
| `(do (if c (call (fn [] (use &a))) 0) (use &a))` | `used after move: a` |
| `(do (while c (call (fn [] (use &a)))) 0)` | `moved in a loop: a` |
| `(let [g (the (Fn [Int] Int) (fn [x] x))] (g (once g)))` | `still borrowed: g` |
| `(let [g (the (Fn [Int] Int) (fn [x] x))] (g (do (set! g (the (Fn [Int] Int) (fn [x] x))) 1)))` | `still borrowed: g` |
| `(let [g (the (Fn [Int] Int) (fn [x] x))] (+ (once g) (g 1)))` | `used after move: g` |
| `(let [g (the (Fn [Int] Int) (fn [x] x))] (g))` | `wrong number of arguments: g` |
| `((the (Fn [Int] Int) (fn [x] x)))` | `wrong number of arguments` |
| `(let [g (the (Fn [Int] Int) (fn [x] x))] (g true))` | `expected Int, got Bool` |
| `(let [g (the (Fn [Int] Int) (fn [x] x))] (do (Array.aset! &[g] 0 (the (Fn [Int] Int) (fn [x] x))) 0))` | `needs an owner, cannot be used here: (Fn [Int] Int)` |
| `(let [g (get &a) e (g)] (+ (eat a) @e))` | `still borrowed: a` |
| `(let [g (get &a) e (g)] (+ (eat [(once (fn [x] @((get &[x])))) 2]) (+ (call (fn [] @(g))) (+ (eat a) @e))))` | `still borrowed: a` |
| `@(let [xs [1] g (get &xs)] (g))` | `reference outlives the value it borrows` |
| `@((the (Fn [] (Ref Int)) (fn [] (Array.nth &a 0))))` | `reference outlives the value it borrows` |
| `@((the (Fn [] (Ref Int)) (fn [] (let [s &n] s))))` | `reference outlives the value it borrows` |
| `(call (fn [] @((the (Fn [(Array Int)] (Ref Int)) (fn [x] (Array.nth &x 0))) [1])))` | `reference outlives the value it borrows` |
| `(let [use 1] (use r))` | `expected a function, got Int` |
| `(let [if (the (Fn [Bool Int Int] Int) (fn [x y z] 7))] (if c 1 true))` | `expected Int, got Bool` |

## What holds a reference

`H` and `V` hold one, `L` also owns memory and `M` is a sum. The arrays `a` and `b` are owned by
locals, `a` is the older one.

The borrow follows the reference into whatever holds it, and out again.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype H [r (Ref (Array Int)) n Int]) (deftype V [r (Ref Int)]) (deftype M N (J [(Ref (Array Int))]))
(deftype L [r (Ref (Array Int)) xs (Array Int)])
(defn eat [x] 0) (defn len [h] (Array.length @(H.r &h))) (defn call [g] (g)) (defn reader [r] (fn [] (Array.length r)))
(sig top (Fn [(Ref (Array H))] H)) (defn top [hs] @(Array.nth hs 0))
(sig pick (Fn [(Ref H)] (Ref Int))) (defn pick [h] (Array.nth @(H.r h) 0))
(sig look (Fn [(Ref (Array Int))] V)) (register c-first (Fn [(Ref (Array Int))] (Ref Int)) "first") (defn look [r] (V.init (Array.nth r 0)))
(sig f (Fn [Bool] Int))
(defn f [c] (let [a [1] b [2] ___))
```

| Program | Error |
| --- | --- |
| `h (H.init &a 1)] (+ (eat a) (len h))` | `still borrowed: a` |
| `h (H.init &a 1)] (+ (len h) (eat b))` | accepted |
| `h (H.init &b 1)] (do (set! b [3]) (len h))` | `still borrowed: b` |
| `] (do (let [h (H.init &b 1)] (len h)) (set! b [3]) (eat b))` | accepted |
| `m (M.J &a)] (+ (eat a) (eat m))` | `still borrowed: a` |
| `hs [(H.init &a 1)]] (+ (eat a) (eat hs))` | `still borrowed: a` |
| `rs [&a]] (+ (eat a) (eat rs))` | `still borrowed: a` |
| `l (L.init &a b)] (+ (eat a) (eat l))` | `still borrowed: a` |
| `hs [] is (Array.push-back hs (H.init &a 1))] (+ (eat a) (eat is))` | `still borrowed: a` |
| `hs (Array.push-back [(H.init &a 1)] (H.init &b 1))] (+ (eat a) (eat hs))` | `still borrowed: a` |
| `hs (Array.aset [(H.init &b 1)] 0 (H.init &a 1))] (+ (eat a) (eat hs))` | `still borrowed: a` |
| `h (H.set-r (H.init &b 1) &a)] (+ (eat a) (len h))` | `still borrowed: a` |
| `h (H.set-n (H.init &a 1) 2)] (+ (eat a) (len h))` | `still borrowed: a` |
| `r (match (M.J &a) (M.J r) r _ &b)] (+ (eat a) (Array.length r))` | `still borrowed: a` |
| `h (H.init &a 1) i (if c (H.init &b 1) h)] (+ (eat b) (len i))` | `still borrowed: b` |
| `h (H.init &a 1) i h] (+ (eat a) (len i))` | `still borrowed: a` |
| `h @&(H.init &a 1)] (+ (eat a) (len h))` | `still borrowed: a` |
| `r @(H.r &(H.init &a 1))] (+ (eat a) (Array.length r))` | `still borrowed: a` |
| `] (len (let [d [3]] (H.init &d 1)))` | `reference outlives the value it borrows` |
| `] (len (let [d [3] h (H.init &d 1)] @&h))` | `reference outlives the value it borrows` |
| `] (+ (len (H.init &a 1)) (Array.length @(let [h (H.init &a 1)] (H.r &h))))` | `reference outlives the value it borrows` |
| `] (Array.length (let [h (H.init &a 1)] @(H.r &h)))` | accepted |

A value that was moved away no longer keeps anything borrowed here.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype H [r (Ref (Array Int)) n Int]) (deftype V [r (Ref Int)]) (deftype M N (J [(Ref (Array Int))]))
(deftype L [r (Ref (Array Int)) xs (Array Int)])
(defn eat [x] 0) (defn len [h] (Array.length @(H.r &h))) (defn call [g] (g)) (defn reader [r] (fn [] (Array.length r)))
(sig top (Fn [(Ref (Array H))] H)) (defn top [hs] @(Array.nth hs 0))
(sig pick (Fn [(Ref H)] (Ref Int))) (defn pick [h] (Array.nth @(H.r h) 0))
(sig look (Fn [(Ref (Array Int))] V)) (register c-first (Fn [(Ref (Array Int))] (Ref Int)) "first") (defn look [r] (V.init (Array.nth r 0)))
(sig f (Fn [Bool] Int))
(defn f [c] (let [a [1] b [2] ___))
```

| Program | Error |
| --- | --- |
| `l (L.init &a b)] (+ (eat l) (eat a))` | accepted |
| `l (L.init &a b)] (+ (if c (eat l) 0) (+ (eat a) (eat l)))` | `used after move: l` |

Values that wait for the rest of the expression borrow too.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype H [r (Ref (Array Int)) n Int]) (deftype V [r (Ref Int)]) (deftype M N (J [(Ref (Array Int))]))
(deftype L [r (Ref (Array Int)) xs (Array Int)])
(defn eat [x] 0) (defn len [h] (Array.length @(H.r &h))) (defn call [g] (g)) (defn reader [r] (fn [] (Array.length r)))
(sig top (Fn [(Ref (Array H))] H)) (defn top [hs] @(Array.nth hs 0))
(sig pick (Fn [(Ref H)] (Ref Int))) (defn pick [h] (Array.nth @(H.r h) 0))
(sig look (Fn [(Ref (Array Int))] V)) (register c-first (Fn [(Ref (Array Int))] (Ref Int)) "first") (defn look [r] (V.init (Array.nth r 0)))
(sig f (Fn [Bool] Int))
(defn f [c] (let [a [1] b [2] ___))
```

| Program | Error |
| --- | --- |
| `] (len (H.init &a (eat a)))` | `still borrowed: a` |
| `] (eat (Array.push-back [&a] (let [d a] &b)))` | `still borrowed: a` |
| `] (eat (Array.aset [&a] (eat a) &b))` | `still borrowed: a` |
| `] (len (H.set-n (H.init &a 1) (eat a)))` | `still borrowed: a` |
| `g (reader &a)] (call (fn [] (+ (g) (Array.length &a))))` | `still borrowed: a` |

A copy borrows from the same place as the original, but not from the original.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype H [r (Ref (Array Int)) n Int]) (deftype V [r (Ref Int)]) (deftype M N (J [(Ref (Array Int))]))
(deftype L [r (Ref (Array Int)) xs (Array Int)])
(defn eat [x] 0) (defn len [h] (Array.length @(H.r &h))) (defn call [g] (g)) (defn reader [r] (fn [] (Array.length r)))
(sig top (Fn [(Ref (Array H))] H)) (defn top [hs] @(Array.nth hs 0))
(sig pick (Fn [(Ref H)] (Ref Int))) (defn pick [h] (Array.nth @(H.r h) 0))
(sig look (Fn [(Ref (Array Int))] V)) (register c-first (Fn [(Ref (Array Int))] (Ref Int)) "first") (defn look [r] (V.init (Array.nth r 0)))
(sig f (Fn [Bool] Int))
(defn f [c] (let [a [1] b [2] ___))
```

| Program | Error |
| --- | --- |
| `hs [(H.init &a 1)] h @(Array.nth &hs 0)] (+ (eat hs) (len h))` | accepted |
| `hs [(H.init &a 1)] h (top &hs)] (+ (eat hs) (len h))` | accepted |
| `hs [(H.init &a 1)] h @(Array.nth &hs 0)] (+ (eat a) (len h))` | `still borrowed: a` |
| `hs [(H.init &a 1)] h (top &hs)] (+ (eat a) (len h))` | `still borrowed: a` |
| `hs [(H.init &a 1)] h (Array.nth &hs 0)] (+ (eat hs) @(H.n h))` | `still borrowed: hs` |
| `h (H.init &a 1) p (pick &h)] (+ (eat a) @p)` | `still borrowed: a` |

That also holds when the original is gone, and only the copy still borrows.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype H [r (Ref (Array Int)) n Int]) (deftype V [r (Ref Int)]) (deftype M N (J [(Ref (Array Int))]))
(deftype L [r (Ref (Array Int)) xs (Array Int)])
(defn eat [x] 0) (defn len [h] (Array.length @(H.r &h))) (defn call [g] (g)) (defn reader [r] (fn [] (Array.length r)))
(sig top (Fn [(Ref (Array H))] H)) (defn top [hs] @(Array.nth hs 0))
(sig pick (Fn [(Ref H)] (Ref Int))) (defn pick [h] (Array.nth @(H.r h) 0))
(sig look (Fn [(Ref (Array Int))] V)) (register c-first (Fn [(Ref (Array Int))] (Ref Int)) "first") (defn look [r] (V.init (Array.nth r 0)))
(sig f (Fn [Bool] Int))
(defn f [c] (let [a [1] b [2] ___))
```

| Program | Error |
| --- | --- |
| `i (let [h (H.init &a 1) p &h] @p)] (+ (eat a) (len i))` | `still borrowed: a` |
| `r (let [h (H.init &a 1)] @(H.r &h))] (+ (eat a) (Array.length r))` | `still borrowed: a` |
| `h (let [hs [(H.init &a 1)]] (top &hs))] (+ (eat a) (len h))` | `still borrowed: a` |
| `r ((the (Fn [(Ref (Array Int))] (Ref Int)) (fn [x] (Array.nth x 0))) &a)] (+ (eat a) @r)` | `still borrowed: a` |

The result of a call only borrows from arguments that can contain something of its type, except in C.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype H [r (Ref (Array Int)) n Int]) (deftype V [r (Ref Int)]) (deftype M N (J [(Ref (Array Int))]))
(deftype L [r (Ref (Array Int)) xs (Array Int)])
(defn eat [x] 0) (defn len [h] (Array.length @(H.r &h))) (defn call [g] (g)) (defn reader [r] (fn [] (Array.length r)))
(sig top (Fn [(Ref (Array H))] H)) (defn top [hs] @(Array.nth hs 0))
(sig pick (Fn [(Ref H)] (Ref Int))) (defn pick [h] (Array.nth @(H.r h) 0))
(sig look (Fn [(Ref (Array Int))] V)) (register c-first (Fn [(Ref (Array Int))] (Ref Int)) "first") (defn look [r] (V.init (Array.nth r 0)))
(sig f (Fn [Bool] Int))
(defn f [c] (let [a [1] b [2] ___))
```

| Program | Error |
| --- | --- |
| `v (look &a)] (+ (eat a) @@(V.r &v))` | `still borrowed: a` |
| `h (H.init &b 1) t true r ((the (Fn [(Ref Bool) (Ref (Array Int))] (Ref Bool)) (fn [x y] x)) &t &a)] (if @r (eat a) 0)` | accepted |
| `r (c-first &a)] (+ (eat a) @r)` | `still borrowed: a` |
| `g c-first r (g &a)] (+ (eat a) @r)` | `still borrowed: a` |
| `r ((fn [x] (c-first x)) &a)] (+ (eat a) @r)` | `still borrowed: a` |
| `r (c-first &a)] (+ @r (eat b))` | accepted |

With `set!`, a variable can only borrow from what is older, and it keeps what it borrowed before.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype H [r (Ref (Array Int)) n Int]) (deftype V [r (Ref Int)]) (deftype M N (J [(Ref (Array Int))]))
(deftype L [r (Ref (Array Int)) xs (Array Int)])
(defn eat [x] 0) (defn len [h] (Array.length @(H.r &h))) (defn call [g] (g)) (defn reader [r] (fn [] (Array.length r)))
(sig top (Fn [(Ref (Array H))] H)) (defn top [hs] @(Array.nth hs 0))
(sig pick (Fn [(Ref H)] (Ref Int))) (defn pick [h] (Array.nth @(H.r h) 0))
(sig look (Fn [(Ref (Array Int))] V)) (register c-first (Fn [(Ref (Array Int))] (Ref Int)) "first") (defn look [r] (V.init (Array.nth r 0)))
(sig f (Fn [Bool] Int))
(defn f [c] (let [a [1] b [2] ___))
```

| Program | Error |
| --- | --- |
| `h (H.init &a 1)] (do (set! h (H.init &b 1)) (len h))` | accepted |
| `h (H.init &a 1)] (do (set! h (H.init &b 1)) (+ (eat b) (len h)))` | `still borrowed: b` |
| `h (H.init &a 1) d [3]] (do (set! h (H.init &d 1)) (len h))` | `reference outlives the value it borrows` |
| `h (H.init &a 1)] (do (let [d [3]] (set! h (H.init &d 1))) (len h))` | `reference outlives the value it borrows` |
| `h (H.init &a 1)] (do (set! h (H.init &[3] 1)) (len h))` | `reference outlives the value it borrows` |
| `h (H.init &a 1)] (do (when c (set! h (H.init &b 1))) (+ (eat b) (len h)))` | `still borrowed: b` |
| `h (H.init &a 1) r (H.r &h)] (do (set! h (H.init &b 1)) (+ (eat b) (Array.length @r)))` | `still borrowed: h` |
| `h (H.init &a 1) n (H.n &h)] (do (H.set-n! &h 2) @n)` | accepted |

In a loop, code that comes later also runs before the start of the next round.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype H [r (Ref (Array Int)) n Int]) (deftype V [r (Ref Int)]) (deftype M N (J [(Ref (Array Int))]))
(deftype L [r (Ref (Array Int)) xs (Array Int)])
(defn eat [x] 0) (defn len [h] (Array.length @(H.r &h))) (defn call [g] (g)) (defn reader [r] (fn [] (Array.length r)))
(sig top (Fn [(Ref (Array H))] H)) (defn top [hs] @(Array.nth hs 0))
(sig pick (Fn [(Ref H)] (Ref Int))) (defn pick [h] (Array.nth @(H.r h) 0))
(sig look (Fn [(Ref (Array Int))] V)) (register c-first (Fn [(Ref (Array Int))] (Ref Int)) "first") (defn look [r] (V.init (Array.nth r 0)))
(sig f (Fn [Bool] Int))
(defn f [c] (let [a [1] b [2] ___))
```

| Program | Error |
| --- | --- |
| `h (H.init &a 1)] (do (while c (do (set! b [3]) (set! h (H.init &b 1)))) (len h))` | `still borrowed: b` |
| `h (H.init &a 1) i h] (do (while c (do (set! i h) (set! h (H.init &b 1)))) (set! h (H.init &a 1)) (let [j i] (do (set! b [3]) (len j))))` | `still borrowed: b` |
| `j (H.init &a 1)] (do (let [h j i j] (while c (do (set! j i) (set! i h) (set! h (H.init &b 1))))) (set! b [3]) (len j))` | `still borrowed: b` |
| `g (reader &a) l [g]] (do (while c (do (set! b [3]) (while c (set! l (Array.push-back l (reader &b)))))) (eat l))` | `still borrowed: b` |
| `h (H.init &a 1)] (do (while c (do (set! h (H.init &b 1)) (while c (set! h (H.init &a 1))))) (len h))` | accepted |
| `h (H.init &a 1)] (do (while c (let [d [3] i (H.init &d 1)] (do (set! i h) (len i)))) (len h))` | accepted |

A setter with `!` and raw memory cannot take a reference: the owner would not know that it borrows.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype H [r (Ref (Array Int)) n Int]) (deftype V [r (Ref Int)]) (deftype M N (J [(Ref (Array Int))]))
(deftype L [r (Ref (Array Int)) xs (Array Int)])
(defn eat [x] 0) (defn len [h] (Array.length @(H.r &h))) (defn call [g] (g)) (defn reader [r] (fn [] (Array.length r)))
(sig top (Fn [(Ref (Array H))] H)) (defn top [hs] @(Array.nth hs 0))
(sig pick (Fn [(Ref H)] (Ref Int))) (defn pick [h] (Array.nth @(H.r h) 0))
(sig look (Fn [(Ref (Array Int))] V)) (register c-first (Fn [(Ref (Array Int))] (Ref Int)) "first") (defn look [r] (V.init (Array.nth r 0)))
(sig f (Fn [Bool] Int))
(defn f [c] (let [a [1] b [2] ___))
```

| Program | Error |
| --- | --- |
| `h (H.init &a 1)] (do (H.set-r! &h &b) 0)` | `holds a reference, cannot be used here: (Ref (Array Int))` |
| `hs [(H.init &a 1)]] (do (Array.aset! &hs 0 (H.init &b 1)) 0)` | `holds a reference, cannot be used here: H` |
| `hs [(H.init &a 1)]] (len (Pointer.get (Array.unsafe-raw &hs) 0))` | `holds a reference, cannot be used here: H` |
| `hs [(H.init &a 1)] p (Array.unsafe-raw &hs)] (do (Array.append-raw hs p 1) 0)` | `holds a reference, cannot be used here: H` |

The same holds for closures, although their type does not show what they hold.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype H [r (Ref (Array Int)) n Int]) (deftype V [r (Ref Int)]) (deftype M N (J [(Ref (Array Int))]))
(deftype L [r (Ref (Array Int)) xs (Array Int)])
(defn eat [x] 0) (defn len [h] (Array.length @(H.r &h))) (defn call [g] (g)) (defn reader [r] (fn [] (Array.length r)))
(sig top (Fn [(Ref (Array H))] H)) (defn top [hs] @(Array.nth hs 0))
(sig pick (Fn [(Ref H)] (Ref Int))) (defn pick [h] (Array.nth @(H.r h) 0))
(sig look (Fn [(Ref (Array Int))] V)) (register c-first (Fn [(Ref (Array Int))] (Ref Int)) "first") (defn look [r] (V.init (Array.nth r 0)))
(sig f (Fn [Bool] Int))
(defn f [c] (let [a [1] b [2] ___))
```

| Program | Error |
| --- | --- |
| `g (fn [] (Array.length &a)) r &b] (+ (call g) (call (fn [] (Array.length r))))` | accepted |
| `r &a g (fn [] (Array.length r))] (+ (eat a) (g))` | `still borrowed: a` |
| `] (call (let [d [3] r &d] (fn [] (Array.length r))))` | `reference outlives the value it borrows` |
| `] (call (let [d [3]] (reader &d)))` | `reference outlives the value it borrows` |
| `g (reader &a) h @&g] (+ (eat a) (h))` | `still borrowed: a` |
| `g (reader &a) h (fn [] (g))] (+ (eat a) (h))` | `still borrowed: a` |
| `g (reader &a)] (do (set! g (reader &b)) (+ (eat b) (g)))` | `still borrowed: b` |
| `g (reader &a)] (+ (call g) (eat a))` | accepted |
| `r &a get (fn [] r) s (get)] (+ (eat a) (Array.length s))` | `still borrowed: a` |
| `r &a g (fn [] (Array.nth r 0)) v (V.init (g))] (+ (eat g) @@(V.r &v))` | accepted |
| `r &a g (fn [] (Array.nth r 0)) v (V.init (g))] (+ (eat a) @@(V.r &v))` | `still borrowed: a` |
| `g (fn [] (H.init &a 1))] (len (g))` | `reference outlives the value it borrows` |

```clojure
___
```

| Program | Error |
| --- | --- |
| `(deftype H [r (Ref Int)]) (def x (static H 4))` | `holds a reference, cannot be used here: H` |
| `(deftype H [r (Ref H) p (Ptr H)]) (defn f [h] @(H.r &h))` | accepted |

An instance of a generic type holds a reference too, if a type argument or a field does.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype (Maybe a) Nothing (Just [a])) (deftype (Box a) [x a]) (deftype (Near a) [r (Ref a)]) (deftype H [r (Ref (Array Int))])
(defn eat [x] 0) (defn some [x] (Maybe.Just x)) (defn len [m] (match m (Maybe.Just h) (Array.length @(H.r &h)) _ 0))
(defn main [] (let [a [1] b [2] ___))
```

| Program | Error |
| --- | --- |
| `m (Maybe.Just (H.init &a))] (+ (eat a) (len m))` | `still borrowed: a` |
| `m (Maybe.Just (H.init &a))] (+ (len m) (eat b))` | accepted |
| `m (some (H.init &a))] (+ (eat a) (len m))` | `still borrowed: a` |
| `m (some (H.init &a))] (+ (eat b) (len m))` | accepted |
| `n (Near.init &a)] (+ (eat a) (Array.length @(Near.r &n)))` | `still borrowed: a` |
| `n (Near.init &a)] (+ (Array.length @(Near.r &n)) (eat b))` | accepted |
| `g (Maybe.Just (fn [] (Array.length &b))) r &a h (Maybe.Just (fn [] (Array.length r)))] (+ (eat a) (match h (Maybe.Just f) (f) _ 0))` | `still borrowed: a` |
| `m (Maybe.Just (Array.length &a))] (+ (eat a) (match m (Maybe.Just n) n _ 0))` | accepted |
| `] (len (let [d [3]] (some (H.init &d))))` | `reference outlives the value it borrows` |
| `bs [(Box.init (H.init &a))]] (do (Array.aset! &bs 0 (Box.init (H.init &b))) 0)` | `holds a reference, cannot be used here: (Box H)` |
| `bs [(Box.init 1)]] (do (Array.aset! &bs 0 (Box.init 2)) 0)` | accepted |

C can return a pointer to any byte of what it gets. The compiler would not know that at a call, so
the function cannot be registered.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(register byte-in (Fn [(Ref Int) Int Int] (Ref Byte)) "memchr")` | `result of a C function cannot point into: (Ref Int)` |
| `(register raw-cast (Fn [(Ref (Array Int))] (Ref Bool)) "cast")` | `result of a C function cannot point into: (Ref (Array Int))` |
| `(register pick (Fn [(Ref Bool) (Ref (Array Int))] (Ref Bool)) "pick")` | `result of a C function cannot point into: (Ref (Array Int))` |
| `(deftype V [r (Ref Byte)]) (register view (Fn [(Ref Int)] V) "view")` | `result of a C function cannot point into: (Ref Int)` |
| `(register byte-in (Fn [(Ref Byte) Int Int] (Ref Byte)) "memchr")` | accepted |
| `(register byte-in (Fn [(Ptr Int) Int Int] (Ref Byte)) "memchr")` | accepted |
| `(register byte-in (Fn [(Ref Int) Int Int] (Ptr Byte)) "memchr")` | accepted |
| `(deftype P [x Int y Bool]) (register second (Fn [(Ref P)] (Ref Bool)) "second")` | accepted |
| `(register length (Fn [(Ref Int)] Int) "length")` | accepted |
| `(register hook (Fn [(Ref Int)] (Fn [] Int)) "hook")` | accepted |

## Data types

```clojure
___
```

| Program | Error |
| --- | --- |
| `(def x (static (Fn [] Int) 4))` | `needs an owner, cannot be used here: (Fn [] Int)` |
| `(deftype T [x T])` | `type must be defined earlier, or used through Array: T` |
| `(deftype T [x (Ptr (Ref Int))])` | `bad type` |
| `(deftype T [x Int x Int])` | `already defined: x` |
| `(deftype T A A)` | `already defined: A` |
| `(deftype T A) (deftype T B)` | `already defined: T` |
| `(deftype Int A)` | `already defined: Int` |
| `(deftype T [x])` | `bad deftype` |
| `(deftype T (A Int))` | `bad deftype` |
| `(def x (static (Array Int) 4))` | `needs an owner, cannot be used here: (Array Int)` |
| `(sig f (Fn [] (Ref Int))) (defn f [] &1)` | `reference outlives the value it borrows` |

```clojure
(sig f (Fn [(Array Int)] Int))
(defn f [x] 1)
```

```text
x.slarp:1: error: Array needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)
```

## Generic data types

What a type holds directly has to come first, also when it holds that through a type argument.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(deftype Ref A)` | `already defined: Ref` |
| `(deftype (T) [x Int])` | `bad deftype` |
| `(deftype (T Int) [x Int])` | `bad deftype` |
| `(deftype (T 1) [x Int])` | `expected a name` |
| `(deftype (T a a) [x a])` | `already defined: a` |
| `(deftype (T a) [x b])` | `bad type` |
| `(deftype T [x a])` | `bad type` |
| `(deftype (T a) [x (Ptr (Ref a))])` | `bad type` |
| `(deftype (T a) [x (Ref a) y (Ref (T a))])` | accepted |
| `(sig f (Fn [(Ptr (Ref Int))] Int)) (defn f [m] 0)` | `bad type` |
| `(deftype (T a) [x a y (T a)])` | `type must be defined earlier, or used through Array: T` |
| `(deftype T [x (Box Int)]) (deftype (Box a) [x a])` | `type must be defined earlier, or used through Array: Box` |
| `(deftype (Box a) [x a]) (deftype T [x (Box T)])` | `type must be defined earlier, or used through Array: T` |
| `(deftype (Box a) [x a]) (deftype (Two a b) [x Int y (Box b)]) (deftype T [x (Two Int T)])` | `type must be defined earlier, or used through Array: T` |
| `(deftype (Far a) [x (Ptr a)]) (deftype (Two a b) [x a y (Far b)]) (deftype T [x (Two Int T)])` | accepted |
| `(deftype (T a) [x a y (Ptr (T (Ptr a)))]) (sig f (Fn [(T Int)] Int)) (defn f [t] 0)` | `endless instances, polymorphic recursion: T` |
| `(deftype (T a) [x a y (Ptr (T Int))]) (sig f (Fn [(T (Ptr Int))] Int)) (defn f [t] 0)` | accepted |

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype (Maybe a) Nothing (Just [a])) (deftype (Also a) Nothing (Just [a]))
(deftype (Box a) [x a]) (deftype P [x Int])
___
```

| Program | Error |
| --- | --- |
| `(sig f (Fn [Maybe] Int)) (defn f [m] 0)` | `wrong number of type arguments: Maybe` |
| `(defn f [m] (the Maybe m))` | `wrong number of type arguments: Maybe` |
| `(sig f (Fn [(Maybe)] Int)) (defn f [m] 0)` | `wrong number of type arguments: Maybe` |
| `(defn f [m] (the (Maybe) m))` | `wrong number of type arguments: Maybe` |
| `(sig f (Fn [(Maybe Int Int)] Int)) (defn f [m] 0)` | `wrong number of type arguments: Maybe` |
| `(defn f [m] (the (Maybe Int Int) m))` | `wrong number of type arguments: Maybe` |
| `(sig f (Fn [(P Int)] Int)) (defn f [p] 0)` | `wrong number of type arguments: P` |
| `(sig f (Fn [(P)] Int)) (defn f [p] 0)` | `wrong number of type arguments: P` |
| `(sig f (Fn [(Maybe Unit)] Int)) (defn f [m] 0)` | `bad type` |
| `(sig f (Fn [(Maybe (Ref a))] Int)) (defn f [m] 0)` | `bad type` |
| `(sig f (Fn [(Maybe (Ref Int))] Int)) (defn f [m] 0)` | `bad type` |
| `(defn main [] (let [y 1] (match (Maybe.Just &y) _ 0)))` | `bad type: (Maybe (Ref Int))` |
| `(defn main [] (match (Maybe.Just ()) _ 0))` | `bad type: (Maybe Unit)` |
| `(defn main [] (match (Maybe.Nothing) _ 0))` | `cannot infer type, use the` |
| `(defn main [] (match (the (Maybe Int) (Maybe.Nothing)) _ 0))` | accepted |
| `(sig f (Fn [(Maybe Int)] Int)) (defn f [m] 0) (defn main [] (f (Maybe.Just \a)))` | `expected (Maybe Int), got (Maybe Byte)` |
| `(sig f (Fn [(Maybe a)] (Also a))) (defn f [m] m)` | `expected (Also a), got (Maybe a)` |
| `(sig f (Fn [(Maybe a)] (Maybe b))) (defn f [m] m)` | `expected (Maybe b), got (Maybe a)` |
| `(defn f [m] (match m (Maybe.Just x) x (Also.Just y) y))` | `not a pattern for (Maybe _)` |
| `(defn f [m] (match m (Maybe.Just x) x))` | `match does not cover: Nothing` |
| `(defn f [b] (Box.y b))` | `unknown function: Box.y` |
| `(defn main [] (Box.set-x (Box.init 1) true))` | `expected Int, got Bool` |
| `(defn f [x] (f (Box.init x)))` | `expected _, got (Box _)` |
| `(def x (static (Box (Ptr Int)) 4))` | accepted |
| `(def x (static (Box (Array Int)) 4))` | `needs an owner, cannot be used here: (Box (Array Int))` |
| `(sig f (Fn [(Ref (Box (Maybe Int)))] Unit)) (defn f [b] (Box.set-x! b (Maybe.Nothing)))` | `cannot be replaced in place: (Maybe Int)` |

Whether an instance is managed depends on its type arguments.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(deftype (Maybe a) Nothing (Just [a])) (deftype (Also a) Nothing (Just [a]))
(deftype (Box a) [x a]) (deftype P [x Int])
(defn eat [m] 0) (defn twice [m] (+ (eat m) (eat m)))
(defn main [] (+ (twice (Maybe.Just 1)) (twice (Maybe.Just [1]))))
```

```text
x.slarp:4: error: used after move: m, in twice (Fn [(Maybe (Array Int))] Int) from x.slarp:5
```

## Drop functions

`(implement drop Type function)`. The function takes a reference to a value that is about to go, and the type is a `deftype` from the same module, or from the same file if it is in no module.

```clojure
(include "std/std.slarp") (deftype T [n Int]) (deftype (B a) No (Yes [a])) (defn free [x] ()) (def g 1)
(defmodule M (deftype T [n Int]) (defmodule In (deftype U [n Int]))) (defmacro ends [t] `(implement drop %t free))
___
```

| Program | Error |
| --- | --- |
| `(implement drop T free)` | accepted |
| `(implement drop B free)` | accepted |
| `(implement)` | `wrong number of arguments: implement` |
| `(implement drop T)` | `wrong number of arguments: implement` |
| `(implement drop T free free)` | `wrong number of arguments: implement` |
| `(implement 1 T free)` | `expected a name` |
| `(implement drop (Array T) free)` | `expected a name` |
| `(implement drop T (fn [x] ()))` | `expected a name` |
| `(implement nope T free)` | `cannot implement: nope` |
| `(implement drop Int free)` | `only a deftype can have a drop function: Int` |
| `(implement drop Nope free)` | `only a deftype can have a drop function: Nope` |
| `(implement drop T free) (implement drop B free)` | accepted |
| `(implement drop T free) (implement drop T free)` | `already has a drop function: T` |
| `(implement drop T nope)` | `unknown function: nope` |
| `(implement drop T g)` | `unknown function: g` |
| `(implement drop T end) (defn end [t] @(T.n t))` | `expected (Fn [(Ref T)] Unit), got (Fn [(Ref T)] Int)` |
| `(implement drop T end) (sig end (Fn [T] Unit)) (defn end [t] ())` | `expected (Fn [(Ref T)] Unit), got (Fn [T] Unit)` |
| `(implement drop T end) (sig end (Fn [(Ref T)] Unit)) (defn end [t] @(T.n t))` | accepted |
| `(implement drop B end) (sig end (Fn [(Ref (B b))] Unit)) (defn end [t] ())` | accepted |
| `(implement drop B end) (sig end (Fn [(Ref (B Int))] Unit)) (defn end [t] ())` | `expected (Fn [(Ref (B a))] Unit), got (Fn [(Ref (B Int))] Unit)` |
| `(implement drop B end) (sig end (Fn [(Ref (B a))] Unit)) (defn end [t] (let [u (the (B (B a)) (B.No))] ())) (defn main [] (let [b (B.Yes 1)] 0))` | `endless instances, polymorphic recursion: end` |
| `(implement drop Maybe free)` | `drop function outside the module or file of its type: Maybe` |
| `(implement drop M.T free)` | `drop function outside the module or file of its type: M.T` |
| `(defmodule N (implement drop M.T free))` | `drop function outside the module or file of its type: M.T` |
| `(defmodule M (implement drop In.U free))` | `drop function outside the module or file of its type: M.In.U` |
| `(defmodule M (implement drop T free))` | accepted |
| `(defmodule M (defmodule In (implement drop T free)))` | accepted |
| `(defmodule N (implement drop T free))` | accepted |
| `(defmacro implement [x] x)` | `already defined: implement` |
| `(ends T) (defn main [] (let [t (T.init 1) u @&t] 0))` | `cannot copy T, as T has a drop function` |

A copy would be dropped too. So a value that has such a type anywhere inside cannot be copied, unless it is behind a reference.

```clojure
(include "std/std.slarp") (deftype T [n Int]) (defn end [x] ()) (implement drop T end)
(deftype P [a Int t T]) (deftype S None (Some [Int P])) (deftype R [t (Ref T)]) (deftype L [t T more (Array L)])
(defn main [] (let [t (T.init 1)]
___))
```

| Program | Error |
| --- | --- |
| `@&t` | `cannot copy T, as T has a drop function` |
| `(let [xs [t] c @&xs] 0)` | `cannot copy (Array T), as T has a drop function` |
| `(let [xs [t] c @(Array.nth &xs 0)] 0)` | `cannot copy T, as T has a drop function` |
| `(let [p (P.init 1 t) c @&p] 0)` | `cannot copy P, as T has a drop function` |
| `(let [p (P.init 1 t)] (+ @(P.a &p) @(T.n (P.t &p))))` | accepted |
| `(let [s (S.Some 1 (P.init 1 t)) c @&s] 0)` | `cannot copy S, as T has a drop function` |
| `(let [s (S.None) c @&s] 0)` | `cannot copy S, as T has a drop function` |
| `(let [l (L.init t []) c @(L.more &l)] 0)` | `cannot copy (Array L), as T has a drop function` |
| `(let [m (Maybe.Just [t]) c @&m] 0)` | `cannot copy (Maybe (Array T)), as T has a drop function` |
| `(let [m (Maybe.Just 1) c @&m] 0)` | accepted |
| `(let [r (R.init &t) rs [r r] c @&rs] 0)` | accepted |
| `(let [u t v (T.n &t)] 0)` | `used after move: t` |
| `(do (T.set-n! &t 2) (set! t (T.set-n t 3)) @(T.n &t))` | accepted |
| `(do (Array.aset! &[t] 0 (T.init 2)) 0)` | `needs an owner, cannot be used here: T` |
| `(do (Pointer.get (Array.unsafe-raw &[t]) 0) 0)` | `needs an owner, cannot be used here: T` |

In a generic function, this is checked for each type it is used with.

```clojure
(include "std/std.slarp") (deftype T [n Int]) (defn end [x] ()) (implement drop T end)
(defn dup [x] @x)
(defn main [] (let [t (T.init 1)]
___))
```

| Program | Error |
| --- | --- |
| `(dup &1)` | accepted |

```clojure
(include "std/std.slarp") (deftype T [n Int]) (defn end [x] ()) (implement drop T end)
(defn dup [x] @x)
(defn main [] (let [t (dup &(T.init 1))] 0))
```

```text
x.slarp:2: error: cannot copy T, as T has a drop function, in dup (Fn [(Ref T)] T) from x.slarp:3
```

The type of a closure does not tell what it captured. So no closure of a type is copied if one of that type, wherever it is, holds something with a drop function.

```clojure
(include "std/std.slarp") (deftype T [n Int]) (defn end [x] ()) (implement drop T end)
(deftype H [f (Fn [] Int)])
(sig call (Fn [(Fn [] Int)] Int)) (defn call [f] (f))
(defn copy [f] (let [g @(the (Ref (Fn [] Int)) f)] (g)))
(defn main [] (let [t (T.init 1) r &t] ___))
```

| Program | Error |
| --- | --- |
| `(+ (copy &(fn [] 1)) (call (fn [] @(T.n r))))` | accepted |
| `(+ (copy &(fn [] 1)) ((fn [x] (+ x @(T.n &(T.init 1)))) 1))` | accepted |

```clojure
(include "std/std.slarp") (deftype T [n Int]) (defn end [x] ()) (implement drop T end)
(defn copy [f] (let [g @(the (Ref (Fn [] Int)) f)] (g)))
(defn main [] (let [t (T.init 1) h
  (fn [] @(T.n &t))] (+ (copy &(fn [] 1)) (h))))
```

```text
x.slarp:2: error: cannot copy (Fn [] Int), as x.slarp:4 makes a (Fn [] Int) that holds T, which has a drop function
```

```clojure
(include "std/std.slarp") (deftype T [n Int]) (defn end [x] ()) (implement drop T end)
(deftype H [f (Fn [] Int)])
(defn main [] (let [t (T.init 1) h
  (fn [x] (+ x @(T.n &t))) k
  (fn [] (h 1)) hs [(H.init k)]]
  (Array.length &@&hs)))
```

```text
x.slarp:6: error: cannot copy (Array H), as x.slarp:5 makes a (Fn [] Int) that holds T, which has a drop function
```

```clojure
(include "std/std.slarp") (deftype T [n Int]) (defn end [x] ()) (implement drop T end)
(defn main [] (let [t (T.init 1) h (fn [x] (+ x @(T.n &t))) k (fn [] 1) c @&k] (+ (c) (h 1))))
```

A pattern cannot move a part out of such a value either: the drop function would find a hole. It can copy a plain part, and take apart what holds the value.

```clojure
(include "std/std.slarp") (deftype S None (Some [Int (Array Int)])) (defn end [x] ()) (implement drop S end)
(deftype O (Has [Int S]))
(defn main [] (let [s (S.Some 1 [2])] ___))
```

| Program | Error |
| --- | --- |
| `(match s (S.Some _ xs) 1 _ 0)` | `cannot take apart what has a drop function: S` |
| `(match s (S.Some n _) n _ 0)` | accepted |
| `(match-ref &s (S.Some _ xs) (Array.length xs) _ 0)` | accepted |
| `(match (O.Has 1 s) (O.Has n t) n)` | accepted |

C cannot take or return such a value.

```clojure
(include "std/std.slarp") (deftype T [n Int]) (defn end [x] ()) (implement drop T end)
(register f ___)
```

| Program | Error |
| --- | --- |
| `(Fn [Int T] Unit)` | `C cannot take or return what has a drop function: T` |
| `(Fn [] T)` | `C cannot take or return what has a drop function: T` |
| `(Fn [(Maybe T)] Unit)` | `C cannot take or return what has a drop function: (Maybe T)` |
| `(Fn [(Ref T) (Ptr T)] Unit)` | accepted |

A drop function may look at what the value borrows. So what it borrows has to stay until the value is dropped, also if that happens in one branch only, or in a later round of a loop. `T` has a drop function and `P` has not.

```clojure
(include "std/std.slarp") (deftype T [r (Ref (Array Int))]) (defn end [t] (do (Array.length @(T.r t)) ())) (implement drop T end)
(deftype P [xs (Array Int) r (Ref (Array Int))]) (defn done [x] ()) (defn eat [xs] (Array.length &xs))
(sig f (Fn [Bool (Array Int)] Int)) (defn f [c b] (let [a [1] t (T.init &a) p (P.init [] &b) h (fn [] (Array.length @(P.r &p)))]
___))
```

| Program | Error |
| --- | --- |
| `(eat a)` | `still borrowed: a` |
| `(do (done t) (eat a))` | accepted |
| `(do (when c (done t)) (eat a))` | `still borrowed: a` |
| `(do (if c (done t) ()) (eat a))` | `still borrowed: a` |
| `(do (if c () (done t)) (eat a))` | `still borrowed: a` |
| `(do (if c (done t) (done t)) (eat a))` | accepted |
| `(do (and c (do (done t) c)) (set! a [2]) 0)` | `still borrowed: a` |
| `(do (when c (when c (done t))) (eat a))` | `still borrowed: a` |
| `(do (if c (when c (done t)) (done t)) (eat a))` | `still borrowed: a` |
| `(do (if c (done t) (when c (done t))) (eat a))` | `still borrowed: a` |
| `(do (when c (do (done t) (set! t (T.init &a)))) (done t) (eat a))` | accepted |
| `(do (done t) (when c (set! t (T.init &a))) (eat a))` | `still borrowed: a` |
| `(do (when c (done t)) (set! t (T.init &a)) (done t) (eat a))` | accepted |
| `(do (when c (done t)) (if c (set! t (T.init &a)) (set! a [2])) 0)` | `still borrowed: a` |
| `(do (when c (match (Maybe.Just t) (Maybe.Just u) (done u) _ ())) (eat a))` | `still borrowed: a` |
| `(let [g (fn [] (Array.length @(T.r &t)))] (do (when c (done g)) (eat a)))` | `still borrowed: a` |
| `(let [g (fn [] (Array.length @(T.r &t)))] (do (done g) (eat a)))` | accepted |
| `(do (done t) (while c (do (set! a [2]) (set! t (T.init &a)))) 0)` | `still borrowed: a` |
| `(do (done t) (while c (do (set! a [2]) (set! t (T.init &a)) (done t))) (eat a))` | accepted |
| `(let [x [1] q (P.init [] &x)] (do (when c (done q)) (eat x)))` | accepted |

## Operators

`(implement + Type function)`. The types of the two operands choose the function, so it needs a sig. One of them is the type, which is a `deftype` from
the same module or file.

```clojure
(deftype V [x Float32 y Float32]) (deftype (G a) [x a]) (defmodule M (deftype T [n Int]))
(sig add (Fn [V V] V)) (defn add [a b] a) (sig scale (Fn [V Float32] V)) (defn scale [a k] a) (sig lone (Fn [V] V)) (defn lone [a] a)
(sig quiet (Fn [V V] Unit)) (defn quiet [a b] ()) (sig other (Fn [Int Int] V)) (defn other [a b] (V.init 1f32 2f32))
(sig any (Fn [V a] V)) (defn any [v x] v) (defn guess [a b] (add a b)) (sig of (Fn [Float32 Float32] V)) (defn of [x y] (V.init x y))
(sig mixed (Fn [Float32 Int] V)) (defn mixed [x y] (V.init x x)) (sig m-add (Fn [M.T M.T] M.T)) (defn m-add [a b] a)
___
```

| Program | Error |
| --- | --- |
| `(implement + V add)` | accepted |
| `(implement * V scale) (implement * V add)` | accepted |
| `(implement + V add) (implement - V add)` | accepted |
| `(implement + V add) (implement + V add)` | `already has a function for these types: +` |
| `(implement + Int add)` | `only a deftype can have an operator: Int` |
| `(implement + G add)` | `a type with parameters cannot have an operator: G` |
| `(implement + M.T m-add)` | `operator outside the module or file of its type: M.T` |
| `(implement + V nope)` | `unknown function: nope` |
| `(implement + V guess)` | `an operator needs a function with a sig and no type variables: guess` |
| `(implement + V any)` | `an operator needs a function with a sig and no type variables: any` |
| `(implement + V lone)` | `an operator needs a function of two values, one of them of the type, got (Fn [V] V)` |
| `(implement + V quiet)` | `an operator needs a function of two values, one of them of the type, got (Fn [V V] Unit)` |
| `(implement + V other)` | `an operator needs a function of two values, one of them of the type, got (Fn [Int Int] V)` |
| `(implement swizzle V of)` | accepted |
| `(implement swizzle V lone)` | `a swizzle needs a function of fields with one type, that makes the type, got (Fn [V] V)` |
| `(implement swizzle V mixed)` | `a swizzle needs a function of fields with one type, that makes the type, got (Fn [Float32 Int] V)` |
| `(implement bit-and V add)` | `cannot implement: bit-and` |

What an operator is used for:

```clojure
(deftype V [x Float32 y Float32]) (deftype W [x Float32]) (sig of (Fn [Float32 Float32] V)) (defn of [x y] (V.init x y))
(sig add (Fn [V V] V)) (defn add [a b] a) (sig scale (Fn [V Float32] V)) (defn scale [a k] a) (implement + V add) (implement * V scale) (implement swizzle V of)
___
```

| Program | Error |
| --- | --- |
| `(defn f [] (+ (of 1f32 2f32) (of 1f32 2f32)))` | accepted |
| `(defn f [a] (+ a (of 1f32 2f32)))` | accepted |
| `(defn f [k] (* (of 1f32 2f32) k))` | accepted |
| `(defn f [k] (* k 2f32))` | accepted |
| `(defn f [k] (- (of 1f32 2f32) k))` | `expected Int, got V` |
| `(sig moved (Fn [V Int] V)) (defn moved [a k] a) (implement * V moved) (defn f [k] (* (of 1f32 2f32) k))` | `no * for V and _` |
| `(defn f [] (* (of 1f32 2f32) 2f32))` | accepted |
| `(defn f [] (* 2f32 (of 1f32 2f32)))` | `no * for Float32 and V` |
| `(defn f [] (+ (of 1f32 2f32) 1))` | `no + for V and Int` |
| `(defn f [] (- (of 1f32 2f32) (of 1f32 2f32)))` | `expected Int, got V` |
| `(defn f [] (* 2f32 3f32))` | accepted |
| `(defn f [] (+ (W.init 1f32) (W.init 1f32)))` | `expected Int, got W` |

What an operator or a field gives can borrow from what it got.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte n)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype L [of (Ref (Array Int)) n Int]) (deftype In [l (Ref L) n Int]) (deftype Two [a L b L]) (sig add (Fn [L L] L)) (defn add [a b] b) (implement + L add)
(sig join (Fn [(Ref (Array Int)) (Ref (Array Int))] L)) (defn join [a b] (L.init b 0)) (deftype P [x (Ref (Array Int)) y (Ref (Array Int))]) (implement swizzle L join)
(sig size (Fn [(Ref (Array Int))] Int)) (defn size [xs] (Array.length xs)) (sig keep (Fn [L] Int)) (defn keep [l] (.n l))
(sig f (Fn [(Ref (Array Int))] (Ref (Array Int)))) (defn f [a] (let [b [2]] ___))
```

| Program | Error |
| --- | --- |
| `(.of (+ (L.init a 0) (L.init a 0)))` | accepted |
| `(.of (+ (L.init a 0) (L.init &b 0)))` | `reference outlives the value it borrows` |
| `(.of (+ (L.init &b 0) (L.init a 0)))` | `reference outlives the value it borrows` |
| `(if (= (keep (+ (L.init a 0) (L.init &b 0))) 0) a a)` | accepted |
| `(.of (L.init a 0))` | accepted |
| `(.of (L.init &b 0))` | `reference outlives the value it borrows` |
| `(if (= (.n (L.init &b 0)) 0) a a)` | accepted |
| `(let [l (L.init a 0)] (.of &l))` | accepted |
| `(let [l (L.init &b 0)] (.of &l))` | `reference outlives the value it borrows` |
| `(let [l (L.init &b 0) i (In.init &l 0)] (.of (.l i)))` | `reference outlives the value it borrows` |
| `(let [l (L.init &b 0) i (In.init &l 0)] (if (= (.n (.l i)) 0) a a))` | accepted |
| `(let [t (Two.init (L.init a 0) (L.init &b 0))] (.of (.b t)))` | `reference outlives the value it borrows` |
| `(let [t (Two.init (L.init a 0) (L.init a 1))] (.of (.b t)))` | accepted |
| `(let [p (P.init a &b)] (.of (.xy p)))` | `reference outlives the value it borrows` |
| `(let [p (P.init a a)] (.of (.xy p)))` | accepted |
| `(let [r (.of (L.init &b 0)) c b] (if (= (size r) 0) a a))` | `still borrowed: b` |
| `(let [n (.n (L.init &b 0)) c b] (if (= n 0) a a))` | accepted |

## Fields by name

`(.x v)` is a copy of a field, of a struct or through a reference. The type of `v` has to be known at that place.

```clojure
(deftype V [x Float32 y Float32]) (deftype B [xs (Array Int) n Int]) (deftype S A (C [Int])) (deftype M [x Float32 n Int]) (deftype N [x Int y Float32])
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte n)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig of (Fn [Float32 Float32] V)) (defn of [x y] (V.init x y)) (implement swizzle V of)
(defmodule P (private T) (deftype T [n Int]) (defn make [] (T.init 1)) (sig get (Fn [T] Int)) (defn get [t] (.n t)))
(defmodule O (opaque T) (deftype T [n Int]) (defn make [] (T.init 1))) ___
```

| Program | Error |
| --- | --- |
| `(sig f (Fn [V] Float32)) (defn f [v] (.x v))` | accepted |
| `(sig f (Fn [(Ref V)] Float32)) (defn f [v] (.x v))` | accepted |
| `(sig f (Fn [V] V)) (defn f [v] (.yx v))` | accepted |
| `(sig f (Fn [V] V)) (defn f [v] (.gr v))` | accepted |
| `(defn f [v] (.x v))` | `the type of this is not known here, add a sig` |
| `(sig f (Fn [V] Float32)) (defn f [v] (.z v))` | `no field z in V` |
| `(sig f (Fn [V] Float32)) (defn f [v] (.b v))` | `no field b in V` |
| `(sig f (Fn [V] V)) (defn f [v] (.xz v))` | `no field xz in V` |
| `(sig f (Fn [V] V)) (defn f [v] (.xyx v))` | `no field xyx in V` |
| `(sig f (Fn [M] V)) (defn f [v] (.xn v))` | `no field xn in M` |
| `(sig f (Fn [N] V)) (defn f [v] (.xy v))` | `no field xy in N` |
| `(sig f (Fn [N] Int)) (defn f [v] (.x v))` | accepted |
| `(defn f [] (.x 5))` | `expected a struct, got Int` |
| `(defn f [] (.x (S.A)))` | `expected a struct, got S` |
| `(defn f [] (.n &(B.init [1] 2)))` | accepted |
| `(defn f [] (.n (B.init [1] 2)))` | `this would use it up, lend it with &: B` |
| `(defn f [] (.xs &(B.init [1] 2)))` | `a field that owns memory cannot be copied like this: (Array Int)` |
| `(defn f [] (P.get (P.make)))` | accepted |
| `(defn f [] (.n (P.make)))` | `private: P.T` |
| `(defn f [] (.n (O.make)))` | `private: O.T` |
| `(sig f (Fn [V] Float32)) (defn f [v] (.x v v))` | `wrong number of arguments: .x` |

Safe code cannot reach the outside world with an operator either. It does not name the function, and it can call one of trusted code that takes any type. So
that function needs an offer.

```clojure
(register say (Fn [Int] Int) "putchar") (deftype V [n Int m Int]) (sig loud (Fn [V V] V)) (defn loud [a b] (do (say 1) a)) (sig calm (Fn [V V] V)) (defn calm [a b] a)
(defn louder [a b] (loud a b)) (sig through (Fn [V V] V)) (defn through [a b] (louder b a)) (sig pair (Fn [Int Int] V)) (defn pair [a b] (do (say 1) (V.init a b)))
___
(include-safe "plugin.slarp")
(defn main [] 0)
; plugin.slarp
(defn use-it [] 1)
```

| Program | Error |
| --- | --- |
| `(implement + V calm)` | accepted |
| `(implement + V loud)` | `safe code can use this operator, so its function needs an offer: loud` |
| `(implement + V loud) (offer loud)` | accepted |
| `(implement mod V through)` | `safe code can use this operator, so its function needs an offer: through` |
| `(implement swizzle V pair)` | `safe code can use this operator, so its function needs an offer: pair` |
| `(implement swizzle V pair) (offer pair)` | accepted |

Without safe code it can do anything.

```clojure
(register say (Fn [Int] Int) "putchar") (deftype V [n Int]) (sig loud (Fn [V V] V)) (defn loud [a b] (do (say 1) a)) ___
```

| Program | Error |
| --- | --- |
| `(implement + V loud) (defn main [] (.n (+ (V.init 1) (V.init 2))))` | accepted |

## Inference

Without a `sig`, code generation does not run before inference, so inference reports the error.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defn f [x] (+ x true))` | `expected Int, got Bool` |
| `(defn f [x] (if x 1 \a))` | `expected Int, got Byte` |
| `(defn f [] nope)` | `unbound symbol: nope` |
| `(defn f [] (nope 1))` | `unknown function: nope` |
| `(defn f [x] (f [x]))` | `expected _, got (Array _)` |
| `(defn f [x] (x x))` | `expected _, got (Fn [_] _)` |
| `(defn f [p] (= "a" p))` | `cannot compare (Ptr Byte)` |
| `(defn f [x] &&x)` | `cannot borrow a reference` |
| `(defn f [x] (the Nope x))` | `bad type` |
| `(defn main [x] 0)` | `cannot infer type, use the` |

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
___
```

| Program | Error |
| --- | --- |
| `(defn main [] (let [xs []] 0))` | `cannot infer type, use the` |
| `(defn main [] (let [y 1 xs []] (Array.length &(Array.push-back xs &y))))` | accepted |

```clojure
(defn g [] (f 1))
(defn f [x] (+ x true))
```

```text
x.slarp:2: error: expected Int, got Bool
```

```clojure
(defn a [n] (if (= n 0) 0 (b n)))
(defn b [n] (a [n]))
```

```text
x.slarp:2: error: expected Int, got (Array _)
```

```clojure
(defn id [x] x)
(defn main [] (id))
```

```text
x.slarp:2: error: wrong number of arguments: id
```

```clojure
(defn id [x] x)
(defn main [] (do (id ()) 0))
```

```text
x.slarp:2: error: bad type: (Fn [Unit] Unit)
```

```clojure
(defn addr [x] &x)
(defn main [] (let [y 1] @@(addr &y)))
```

```text
x.slarp:1: error: cannot borrow a reference, in addr (Fn [(Ref Int)] (Ref (Ref Int))) from x.slarp:2
```

```clojure
(defn f [] (f))
(defn main [] (do (f) 0))
```

```text
x.slarp:2: error: cannot infer type, use the
```

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(defn f [n] (if (= n 0) 0 (g n [])))
(defn g [n xs] (f (- n 1)))
```

```text
x.slarp:2: error: cannot infer type, use the
```

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(sig wrap (Fn [a] (Array a)))
(defn wrap [x] [x])
(defn main [] (let [y 1] (Array.length &(wrap &y))))
```

```clojure
(deftype M N (J [Int]))
(defn f [m] (match m (M.J x) x))
```

```text
x.slarp:2: error: match does not cover: N
```

```clojure
(deftype P [x Int])
(defn f [p] (P.y p))
```

```text
x.slarp:2: error: unknown function: P.y
```

## A sig is checked

The body has to fit the `sig` as it is written: the compiler does not make a `sig` wider or narrower.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(sig f (Fn [a] (Ptr (Ref a))))` | `bad type` |
| `(register f (Fn [a] Int))` | `bad type` |
| `(sig main (Fn [a] Int)) (defn main [x] 0)` | `cannot infer type, use the` |

```clojure
(defn wrap [p x] (do (Pointer.set! p 0 x) p))
(sig f (Fn [(Ptr Byte) (Ref Int)] Int)) (defn f [p r] (do (fn [q] (wrap q r)) 0))
```

```text
x.slarp:2: error: bad type: (Fn [(Ptr (Ref Int)) (Ref Int)] (Ptr (Ref Int)))
```

```clojure
(sig id (Fn [a] a))
(defn id [x] (+ x 1))
```

```text
x.slarp:2: error: expected Int, got a
```

```clojure
(sig f (Fn [a] b))
(defn f [x] x)
```

```text
x.slarp:2: error: expected b, got a
```

```clojure
(sig f (Fn [a] a))
(defn main [] (f 1))
```

```text
x.slarp:1: error: sig without defn: f
```

## Instances

What a generic function may do with its arguments depends on the instance.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(defn same [a b] (= a b))
(defn main [] (if (same 1 2) 1
  (if (same [1] [2]) 2 3)))
```

```text
x.slarp:2: error: cannot compare (Array Int), in same (Fn [(Array Int) (Array Int)] Bool) from x.slarp:4
```

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(defn eat [xs] 0)
(defn twice [xs] (+ (eat xs) (eat xs)))
(defn main [] (+ (twice 1) (twice [1])))
```

```text
x.slarp:3: error: used after move: xs, in twice (Fn [(Array Int)] Int) from x.slarp:4
```

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(defn first [xs] (Array.nth xs 0))
(defn eat [xs] 0)
(defn main [] (let [xs [1 2] r (first &xs)] (+ (eat xs) @r)))
```

```text
x.slarp:4: error: still borrowed: xs
```

```clojure
(deftype M N (J [Int]))
(defn g [m] (match m _ 0))
(defn main [] (g 1))
```

```text
x.slarp:2: error: cannot match Int, in g (Fn [Int] Int) from x.slarp:3
```

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(sig f (Fn [a Int] Int))
(defn f [x n] (if (= n 0) 0 (f [x] (- n 1))))
(defn main [] (f 1 3))
```

```text
x.slarp:3: error: endless instances, polymorphic recursion: f
```

## What check tries

A generic function is checked for each type that it is used with. `slarp check` also tries one that has a `sig`, with types that nothing uses it
with, and warns. That is no error, so the program still compiles.

Of these only `keep` is wrong. `loose` has no sig. The others are for numbers or plain data, which a sig cannot say.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig same (Fn [(Ref (Array a))] (Array a)))
(defn same [xs] @xs)
(sig keep (Fn [(Array a)] (Array a)))
(defn keep [xs] (same &xs))
(sig kept (Fn [(Array a)] (Array a)))
(defn kept [xs]
  (let [out [] i 0]
    (do (while (< i (Array.length &xs))
          (do (set! out (Array.push-back out @(Array.nth &xs i))) (set! i (+ i 1))))
        out)))
(sig double (Fn [a] a))
(defn double [x] (+ x x))
(sig put (Fn [(Ptr a) a] Unit))
(defn put [p x] (Pointer.set! p 0 x))
(sig fill (Fn [(Ptr a) a] Unit))
(defn fill [p x] (let [i 0] (while (< i 4) (do (put p x) (set! i (+ i 1))))))
(deftype (Range a) [low a high a])
(sig wide (Fn [(Ref (Array (Range a))) a] Unit))
(defn wide [rs x] (let [r (Range.init x x)] (Array.aset! rs 0 r)))
(defn loose [xs] (same &xs))
(defn main [] (Array.length &(keep [1 2])))
```

```text
x.slarp:5: warning: reference outlives the value it borrows, in keep (Fn [(Array (Fn [Int] Int))] (Array (Fn [Int] Int))), which its sig allows
  in: (defn keep [xs] (same &xs))
  it borrows from xs, a parameter, which ends there
  (Array (Fn [Int] Int)) holds functions, and a call that gives those counts as borrowing from all it got
  fix: if these are elements of xs, copy them in a loop: @(Array.nth &xs i). Or take xs as a reference, and write xs for &xs, if its callers can change
```

What is wrong for every type is tried with numbers. A warning does not stop the others.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig twice (Fn [(Fn [a] a) a] (Array a)))
(defn twice [f x] (let [g (fn [y] (f y)) h (fn [y] (f y))] [(g x) (h x)]))
(sig last (Fn [(Ref (Array a))] a))
(defn last [xs] @(Array.nth xs (- (Array.length xs) 1)))
(sig both (Fn [a] (Array a)))
(defn both [x] [x x])
```

```text
x.slarp:3: warning: used after move: f, in twice (Fn [(Fn [Int] Int) Int] (Array Int)), which its sig allows
  in: (f y)
  moved into the fn at x.slarp:3: (fn [y] (f y))
  fix: lend it to the fn: (let [c &f] (fn ...)), with c in it for &f. If the fn stays longer, give it a copy: @&f
x.slarp:7: warning: used after move: x, in both (Fn [(Fn [Int] Int)] (Array (Fn [Int] Int))), which its sig allows
  in: (defn both [x] [x x])
  moved at x.slarp:7: (defn both [x] [x x])
  fix: there, copy it: @&x
```

A function without a sig is tried with the one that calls it, and named once. The second one that calls it was not tried to the end.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig same (Fn [(Ref (Array a))] (Array a)))
(defn same [xs] @xs)
(defn part [xs] (same &xs))
(sig one (Fn [(Array a)] (Array a)))
(defn one [xs] (part xs))
(sig again (Fn [(Array a)] (Array a)))
(defn again [xs] (part xs))
```

```text
x.slarp:4: warning: reference outlives the value it borrows, in part (Fn [(Array (Fn [Int] Int))] (Array (Fn [Int] Int))) from x.slarp:6
  in: (defn part [xs] (same &xs))
  it borrows from xs, a parameter, which ends there
  (Array (Fn [Int] Int)) holds functions, and a call that gives those counts as borrowing from all it got
  fix: if these are elements of xs, copy them in a loop: @(Array.nth &xs i). Or take xs as a reference, and write xs for &xs, if its callers can change
slarp: not every generic function was tried to the end
```

One with a sig is tried by itself. What calls it was not tried to the end either.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig same (Fn [(Ref (Array a))] (Array a)))
(defn same [xs] @xs)
(sig three (Fn [(Array a)] (Array a)))
(defn three [xs] (two xs))
(sig two (Fn [(Array a)] (Array a)))
(defn two [xs] (same &xs))
```

```text
x.slarp:7: warning: reference outlives the value it borrows, in two (Fn [(Array (Fn [Int] Int))] (Array (Fn [Int] Int))), which its sig allows
  in: (defn two [xs] (same &xs))
  it borrows from xs, a parameter, which ends there
  (Array (Fn [Int] Int)) holds functions, and a call that gives those counts as borrowing from all it got
  fix: if these are elements of xs, copy them in a loop: @(Array.nth &xs i). Or take xs as a reference, and write xs for &xs, if its callers can change
slarp: not every generic function was tried to the end
```

Two type variables are two types, or `(Ref v)` could be a reference to the key here.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig second (Fn [(Ref k) (Ref v)] (Ref v)))
(defn second [k v] v)
(sig pick (Fn [k (Ref v)] (Ref v)))
(defn pick [k v] (second &k v))
```

```text
x.slarp:5: warning: reference outlives the value it borrows, in pick (Fn [(Fn [Int] Int) (Ref (Fn [Int8] Int))] (Ref (Fn [Int8] Int))), which its sig allows
  in: (defn pick [k v] (second &k v))
  it borrows from k, a parameter, which ends there
  fix: take k as a reference, and write k for &k
```

An included file is not tried, and nothing is said about what is wrong in there.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(include-safe "plugin.slarp")
(sig keep (Fn [(Array a)] (Array a)))
(defn keep [xs] (P.same &xs))
(sig all (Fn [(Array a)] (Array a)))
(defn all [xs] (P.part xs))

; plugin.slarp
(defmodule P
  (sig same (Fn [(Ref (Array a))] (Array a)))
  (defn same [xs] @xs)
  (sig keep (Fn [(Array a)] (Array a)))
  (defn keep [xs] (same &xs))
  (defn part [xs] (same &xs)))
```

```text
x.slarp:4: warning: reference outlives the value it borrows, in keep (Fn [(Array (Fn [Int] Int))] (Array (Fn [Int] Int))), which its sig allows
  in: (defn keep [xs] (P.same &xs))
  it borrows from xs, a parameter, which ends there
  (Array (Fn [Int] Int)) holds functions, and a call that gives those counts as borrowing from all it got
  fix: if these are elements of xs, copy them in a loop: @(Array.nth &xs i). Or take xs as a reference, and write xs for &xs, if its callers can change
```

What does not fit in the tables of the compiler was not tried either.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(deftype (Maybe a) Nothing (Just [a]))
(sig poly (Fn [Int a] Int))
(defn poly [n x] (if (= n 0) 0 (+ (poly (- n 1) [@&x]) (poly (- n 1) (Maybe.Just x)))))
(sig both (Fn [a] (Array a)))
(defn both [x] [x x])
```

```text
x.slarp:6: warning: used after move: x, in both (Fn [(Fn [Int] Int)] (Array (Fn [Int] Int))), which its sig allows
  in: (defn both [x] [x x])
  moved at x.slarp:6: (defn both [x] [x x])
  fix: there, copy it: @&x
slarp: not every generic function was tried to the end
```

Not more than ten.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig f1 (Fn [a] (Array a))) (defn f1 [x] [x x])
(sig f2 (Fn [a] (Array a))) (defn f2 [x] [x x])
(sig f3 (Fn [a] (Array a))) (defn f3 [x] [x x])
(sig f4 (Fn [a] (Array a))) (defn f4 [x] [x x])
(sig f5 (Fn [a] (Array a))) (defn f5 [x] [x x])
(sig f6 (Fn [a] (Array a))) (defn f6 [x] [x x])
(sig f7 (Fn [a] (Array a))) (defn f7 [x] [x x])
(sig f8 (Fn [a] (Array a))) (defn f8 [x] [x x])
(sig f9 (Fn [a] (Array a))) (defn f9 [x] [x x])
(sig f10 (Fn [a] (Array a))) (defn f10 [x] [x x])
(sig f11 (Fn [a] (Array a))) (defn f11 [x] [x x])
```

```text
x.slarp:2: warning: used after move: x, in f1 (Fn [(Fn [Int] Int)] (Array (Fn [Int] Int))), which its sig allows
  in: (defn f1 [x] [x x])
  moved at x.slarp:2: (defn f1 [x] [x x])
  fix: there, copy it: @&x
x.slarp:3: warning: used after move: x, in f2 (Fn [(Fn [Int] Int)] (Array (Fn [Int] Int))), which its sig allows
  in: (defn f2 [x] [x x])
  moved at x.slarp:3: (defn f2 [x] [x x])
  fix: there, copy it: @&x
x.slarp:4: warning: used after move: x, in f3 (Fn [(Fn [Int] Int)] (Array (Fn [Int] Int))), which its sig allows
  in: (defn f3 [x] [x x])
  moved at x.slarp:4: (defn f3 [x] [x x])
  fix: there, copy it: @&x
x.slarp:5: warning: used after move: x, in f4 (Fn [(Fn [Int] Int)] (Array (Fn [Int] Int))), which its sig allows
  in: (defn f4 [x] [x x])
  moved at x.slarp:5: (defn f4 [x] [x x])
  fix: there, copy it: @&x
x.slarp:6: warning: used after move: x, in f5 (Fn [(Fn [Int] Int)] (Array (Fn [Int] Int))), which its sig allows
  in: (defn f5 [x] [x x])
  moved at x.slarp:6: (defn f5 [x] [x x])
  fix: there, copy it: @&x
x.slarp:7: warning: used after move: x, in f6 (Fn [(Fn [Int] Int)] (Array (Fn [Int] Int))), which its sig allows
  in: (defn f6 [x] [x x])
  moved at x.slarp:7: (defn f6 [x] [x x])
  fix: there, copy it: @&x
x.slarp:8: warning: used after move: x, in f7 (Fn [(Fn [Int] Int)] (Array (Fn [Int] Int))), which its sig allows
  in: (defn f7 [x] [x x])
  moved at x.slarp:8: (defn f7 [x] [x x])
  fix: there, copy it: @&x
x.slarp:9: warning: used after move: x, in f8 (Fn [(Fn [Int] Int)] (Array (Fn [Int] Int))), which its sig allows
  in: (defn f8 [x] [x x])
  moved at x.slarp:9: (defn f8 [x] [x x])
  fix: there, copy it: @&x
x.slarp:10: warning: used after move: x, in f9 (Fn [(Fn [Int] Int)] (Array (Fn [Int] Int))), which its sig allows
  in: (defn f9 [x] [x x])
  moved at x.slarp:10: (defn f9 [x] [x x])
  fix: there, copy it: @&x
x.slarp:11: warning: used after move: x, in f10 (Fn [(Fn [Int] Int)] (Array (Fn [Int] Int))), which its sig allows
  in: (defn f10 [x] [x x])
  moved at x.slarp:11: (defn f10 [x] [x x])
  fix: there, copy it: @&x
slarp: not every generic function was tried to the end
```

With an error there are no warnings.

```clojure
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte 0)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(sig same (Fn [(Ref (Array a))] (Array a)))
(defn same [xs] @xs)
(sig keep (Fn [(Array a)] (Array a)))
(defn keep [xs] (same &xs))
(defn main [] (+ 1 true))
```

```text
x.slarp:6: error: expected Int, got Bool
  in: (+ 1 true)
  true is argument 2 of +, which takes two of one type
```

## The allocator

The types of `alloc` and `dealloc` are inferred, but may not come out generic.

```clojure
(sig f (Fn [Int] (Fn [] Int)))
(defn f [n] (the (Fn [] Int)
  (fn [] n)))
```

```text
x.slarp:3: error: capturing needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)
```

```clojure
(def heap (static Byte 64)) (defn alloc [n] (Pointer.add heap n)) (defn dealloc [p] ())
(defn main [] (Array.length &[1]))
```

```text
x.slarp:2: error: Array needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)
```

## Show

`show` takes a reference, or a value that owns nothing. It would use up any other value.

```clojure
(include "std/std.slarp") (deftype P [x Int]) (deftype S [xs (Array Int)])
___
```

| Program | Error |
| --- | --- |
| `(defn main [] (Array.length &(show [1])))` | `show needs a reference, got (Array Int)` |
| `(defn main [] (Array.length &(show &[1])))` | accepted |
| `(defn main [] (let [xs [1]] (do (show &xs) (Array.length &(show &xs)))))` | accepted |
| `(defn main [] (Array.length &(show (S.init [1]))))` | `show needs a reference, got S` |
| `(defn main [] (Array.length &(show (P.init 1))))` | accepted |
| `(defn main [] (Array.length &(show (fn [x] (+ x 1)))))` | `show needs a reference, got (Fn [Int] Int)` |
| `(defn f [x] (show x)) (defn main [] (Array.length &(f [1])))` | `show needs a reference, got (Array Int), in f (Fn [(Array Int)] (Array Byte)) from x.slarp:2` |
| `(defn f [x] (show x)) (defn main [] (+ (Array.length &(f 1)) (Array.length &(f &[1]))))` | accepted |
| `(defn main [] (Array.length (show 1)))` | `expected a reference, got (Array Byte)` |
| `(defn main [] (Array.length &(show 1 2)))` | `wrong number of arguments: show` |
| `(defn main [] (Array.length &(show [])))` | `cannot infer type, use the` |
| `(defn main [] (Array.length &(Array.map &[1] show)))` | `unbound symbol: show` |

In a command a name is a text, so it cannot be a variable too.

```clojure
(include "std/std.slarp") (include "std/process.slarp")
___
```

| Program | Error |
| --- | --- |
| `(defn main [] (run echo file))` | accepted |
| `(defn main [] (let [file "x"] (run echo file)))` | `a word, and also a variable: file` |
| `(defn f [file] (run echo -n file)) (defn main [] (f 1))` | `a word, and also a variable: file` |
| `(defn main [] (let [file "x" f (fn [] (run echo file))] (f)))` | `a word, and also a variable: file` |
| `(defn main [] (let [file "x"] (run echo "file" [file] file.txt)))` | accepted |
| `(defn file [] 1) (defn main [] (run echo file))` | accepted |
| `(defn main [] (run ./file ../a .b file.))` | accepted |
| `(defn main [] (do (let [file 1] file) (run echo file)))` | accepted |

`str` takes any number of those, and lets go of what a call made for it.

```clojure
(include "std/std.slarp") (deftype S [xs (Array Int)])
___
```

| Program | Error |
| --- | --- |
| `(defn main [] (Array.length &(str)))` | accepted |
| `(defn main [] (Array.length &(str 1 "a" [1] (S.init [1]))))` | accepted |
| `(defn main [] (let [xs [1]] (Array.length &(str 1 &xs &xs))))` | accepted |
| `(defn main [] (let [xs [1]] (Array.length &(str 1 xs))))` | `str needs a reference, got (Array Int)` |
| `(defn main [] (let [s (S.init [1])] (Array.length &(str s))))` | `str needs a reference, got S` |
| `(defn main [] (let [xs [1] s (str &xs)] (+ (Array.length &xs) (Array.length &s))))` | accepted |
| `(defn main [] (Array.length (str 1)))` | `expected a reference, got (Array Byte)` |
| `(defn str [n] (+ n 1)) (defn main [] (str 1))` | accepted |
| `(defn str [n] (+ n 1)) (defn main [] (Array.length &(String.of 1 2)))` | accepted |
| `(defn main [] (let [str (fn [n] (+ n 1))] (str 1)))` | accepted |
| `(defn main [] (let [text str] 0))` | `unbound symbol: str` |
| `(defn main [] (let [String.of 1] (Array.length &(String.of 1))))` | accepted |

The text that `show` gives is an array.

```clojure
(defn main [] (let [text
  (show (+ 1
    (* 2 3)))] 0))
```

```text
x.slarp:2: error: Array needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)
```

A program can define its own `show`, with another type, and then the name means that one.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defn show [a b] (+ a b)) (defn main [] (show 1 2))` | accepted |
| `(defn show [a b] (+ a b)) (defn main [] (show 1))` | `wrong number of arguments: show` |
| `(defmacro show [a b] (list '+ a b)) (defn main [] (show 1 2))` | accepted |
| `(defmodule M (defn show [a b] (+ a b)) (defn f [] (show 1 2))) (defn main [] (M.f))` | accepted |
| `(defmodule M (defn show [a b] (+ a b))) (use M) (defn main [] (show 1 2))` | accepted |
| `(defn main [] (let [show (fn [a b] (+ a b))] (show 1 2)))` | accepted |
| `(defn main [] (let [show (fn [a b] (+ a b))] (show 1)))` | `wrong number of arguments: show` |
| `(defn f [show] (show 1 2)) (defn main [] (f (fn [a b] (+ a b))))` | accepted |

## Functions in functions

Typed in one place, generated in another.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defn f [x] (fn [y] (+ y true)))` | `expected Int, got Bool` |
| `(defn f [] (fn x 1))` | `bad parameters` |
| `(defn f [g] (+ (g 1) (g 1 2)))` | `wrong number of arguments: g` |
| `(defn f [x] (let [g 1] (g x)))` | `cannot call this` |

```clojure
(defn g [] (the (Fn [Int] Byte) (f 1)))
(defn f [x] (fn [y] (+ y x)))
```

```text
x.slarp:1: error: expected (Fn [Int] Byte), got (Fn [Int] Int)
```

```clojure
(defn apply [f x] (f x))
(defn g [h] (+ (apply h 1) (apply h \a)))
```

```text
x.slarp:2: error: expected Int, got Byte
```

```clojure
(defn apply [f x] (f x))
(defn g [] (apply (fn [a b] a) 1))
```

```text
x.slarp:2: error: expected (Fn [_] _), got (Fn [_ _] _)
```

## Linker names

One C function may have two names, with one type.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(register f (Fn [] Int) "")` | `bad register` |
| `(register a (Fn [] Int) "f") (register b (Fn [Int] Int) "f")` | `registered with another type than: a` |
| `(register f (Fn [] Int) "main")` | `linker name is reserved: main` |
| `(register f (Fn [] Int) ".alloc")` | `linker name is reserved: .alloc` |
| `(register f (Fn [] Int) "slarp.f")` | `linker name is reserved: slarp.f` |
| `(register slarp.f (Fn [] Int))` | accepted |
| `(register C.main (Fn [] Int))` | `linker name is reserved: main` |
| `(register f (Fn [] Int)) (register C.f (Fn [Int] Int))` | `registered with another type than: f` |
| `(register f (Fn [] Int)) (register C.f (Fn [Int] Int) "C.f")` | accepted |
| `(register f (Fn [] Int)) (defmodule M (register C.f (Fn [Int] Int)))` | `registered with another type than: f` |

```clojure
(register a (Fn [] Int) "f")
(register f (Fn [Int] Int))
```

```text
x.slarp:2: error: registered with another type than: a
```

## main

The system calls `main`, whatever type inference gives it.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defn main [] ())` | `main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [] Unit)` |
| `(defn main [f] (f 1))` | `cannot infer type, use the` |
| `(defn main [f] (+ 1 (f 1)))` | `main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [(Fn [Int] Int)] Int)` |
| `(defn main [n b] (if b n 1))` | `main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [Int Bool] Int)` |
| `(sig main (Fn [Int (Ptr (Ptr Byte)) Int] Int)) (defn main [n v x] n)` | `main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [Int (Ptr (Ptr Byte)) Int] Int)` |

## Include

An error in an included file names it. Names are looked up from the root of the repository.

The same file again, also with `./` or `../` in front, is not read again. Paths are compared as
written: with `..` further on, it is another file.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(include "/nope/nope.slarp")` | `include not found: /nope/nope.slarp` |
| `(include "tests")` | `cannot read: tests` |
| `(include)` | `bad include` |
| `(include one.slarp)` | `bad include` |
| `(include "")` | `bad include` |
| `(include "a" "b")` | `bad include` |
| `(sig f (Fn [] Int)) (defn f [] (include "tests/include/one.slarp"))` | `unknown function: include` |

```clojure
(def x 1)
(include "nope.slarp")
```

```text
x.slarp:2: error: include not found: nope.slarp
```

```clojure
(include "tests/include/one.slarp")
(def one 2)
```

```text
x.slarp:2: error: already defined: one
```

```clojure
(include "tests/include/one.slarp") (include "tests/include/one.slarp")
(include "./tests/include/one.slarp") (def x nope)
```

```text
x.slarp:2: error: def needs a literal or (static T n)
```

```clojure
(include "tests/include/one.slarp")
(include "tests/include/../include/one.slarp")
```

```text
tests/include/../include/one.slarp:1: error: already defined: one
```

```clojure
(include "tests/include/bad.slarp")
```

```text
tests/include/bad.slarp:3: error: unbound symbol: nope
```

```clojure
(def x 1)
(include "tests/include/bad-outer.slarp")
```

```text
tests/include/bad.slarp:3: error: unbound symbol: nope
```

```clojure
(include "tests/include/missing.slarp")
```

```text
tests/include/missing.slarp:2: error: include not found: nope.slarp
```

```clojure
(include "tests/include/unclosed.slarp")
```

```text
tests/include/unclosed.slarp:3: error: unclosed bracket
  hint: going by the indentation, 2 brackets are missing at the end of line 3. Write: (def x (f))
```

```clojure
(include "tests/include/lonely.slarp")
```

```text
tests/include/lonely.slarp:1: error: sig without defn: lonely
```

```clojure
(include "tests/include/lonely.slarp") (defn lonely [xs] 1)
```

```text
tests/include/lonely.slarp:1: error: Array needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)
```
## Modules

A name means what it does where it was written: in its own module, in one around that, at the top level, or in a module in use.

```clojure
(defmodule M (private a T) (def a 1) (deftype T [x Int]) (defn make [] (T.init a))
  (defn first [t] @(T.x t)) (defmodule In (defn get [] a)) (defmacro peek [] `a))
___
```

| Program | Error |
| --- | --- |
| `(defn main [] (+ (M.In.get) (+ (M.peek) (M.first &(M.make)))))` | accepted |
| `(defn main [] M.a)` | `private: M.a` |
| `(use M) (defn main [] a)` | `private: M.a` |
| `(defn main [] (set! M.a 2))` | `private: M.a` |
| `(defn main [] @(M.T.x &(M.make)))` | `private: M.T` |
| `(defn main [] (M.first &(M.T.init 1)))` | `private: M.T` |
| `(sig f (Fn [M.T] Int))` | `private: M.T` |
| `(defmodule Mx (defn get [] M.a))` | `private: M.a` |
| `(defmodule M (defn again [] a))` | accepted |
| `(defmodule M.Deep (defn get [] M.a))` | accepted |

```clojure
___
```

| Program | Error |
| --- | --- |
| `(private x) (def x 1)` | `private outside a module` |

A local does not mean the private name that a module in use has. Neither does a type, or the word that begins a top-level form.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule M (private f) (defn f [x] x)) (use M) (defn app [f] (f 4))` | accepted |

```clojure
(defmodule M (private f) (defn f [x] x)) (use M)
(defn app [] (f 4))
```

```text
x.slarp:2: error: private: M.f
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule M (private Fn) (defn Fn [] 1)) (use M) (sig f (Fn [] Int)) (defn f [] 0)` | accepted |

```clojure
(defmodule M (private Fn) (defn Fn [] 1)) (use M)
(defn f [] (Fn))
```

```text
x.slarp:2: error: private: M.Fn
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule M (private use) (defn use [] 1)) (use M) (defn main [] 0)` | accepted |

```clojure
(defmodule M (private frob) (defn frob [] 1)) (use M)
(frob)
```

```text
x.slarp:2: error: unknown top-level form: frob
```

```clojure
(defmodule A (defn frob [] 1)) (defmodule B (defn frob [] 1)) (use A B)
(frob)
```

```text
x.slarp:2: error: unknown top-level form: frob
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule A (defn def [] 1)) (defmodule B (defn def [] 1)) (use A B) (def x 1)` | accepted |

```clojure
(defmodule M (private m) (defmacro m [] 1)) (use M)
(defn f [] (m))
```

```text
x.slarp:2: error: private: M.m
```

A name is private to the module that says so, whatever the name looks like.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule M (private In.a) (defmodule In (def a 1)) (defn f [] In.a))` | accepted |

```clojure
(defmodule M (private In.a) (defmodule In (def a 1)) (defn f [] In.a))
(defn main [] M.In.a)
```

```text
x.slarp:2: error: private: M.In.a
```

`private` also holds for code that comes before it, and when it stands in a `do`.

```clojure
(M.m)
(defmodule M (do (private m)) (defmacro m [] `(def x 1)))
```

```text
x.slarp:1: error: private: M.m
```

```clojure
(defmodule M (do (private m)) (defmacro m [] `(def x 1)) (m))
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule M (private nope) (def x 1))` | `unbound symbol: M.nope` |
| `(defmodule M (private x) (def x 1))` | accepted |
| `(defmodule M (private))` | `bad top-level form` |
| `(defmodule M (private 1))` | `expected a name` |

```clojure
(defmodule A (defn f [] 1) (defn g [] 1)) (defmodule B (defn f [] 2))
___
```

| Program | Error |
| --- | --- |
| `(use A B) (defn main [] (f))` | `ambiguous, in more than one used module: f` |
| `(use A B) (defn main [] (+ (A.f) (+ (B.f) (g))))` | accepted |
| `(use A) (defmodule C (use B) (defn h [] (f)))` | accepted |
| `(use A B) (defn f [] true) (defn main [] (if (f) 1 2))` | accepted |
| `(use A B) (defn h [f] (f))` | accepted |

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule A (defn Ref [] 1)) (defmodule B (defn Ref [] 1)) (use A B) (sig f (Fn [(Ref Int)] Int)) (defn f [x] @x)` | accepted |

```clojure
(defmodule A (defmacro m [] 1)) (defmodule B (defn m [] 2)) (use A B)
(defn f [] (m))
```

```text
x.slarp:2: error: ambiguous, in more than one used module: m
```

```clojure
(defmodule A (defn f [] 1) (defn g [] 1)) (defmodule B (defn f [] 2))
___
```

| Program | Error |
| --- | --- |
| `(use A B) (defn main [] (if (f) 1 2))` | `ambiguous, in more than one used module: f` |
| `(use A) (defn main [] (if (f) 1 2))` | `expected Bool, got Int` |

A name that is private in one module in use does not get in the way of another. It is what the name means only if there is no other.

```clojure
(defmodule A (private f) (defn f [] true)) (defmodule B (defn f [] 2))
___
```

| Program | Error |
| --- | --- |
| `(use A B) (defn main [] (f))` | accepted |
| `(use B A) (defn main [] (f))` | accepted |
| `(use B) (defmodule C (use A) (defn h [] (+ 1 (f))))` | accepted |
| `(use A) (defn main [] (f))` | `private: A.f` |

```clojure
(defmodule B (def a 2))
___
```

| Program | Error |
| --- | --- |
| `(defmodule M (private In.a) (defmodule In (def a 1)) (use In B) (defn f [] a))` | `ambiguous, in more than one used module: a` |
| `(defmodule M (defmodule In (private a) (def a 1)) (use In B) (defn f [] a))` | accepted |

```clojure
(use Nope)
(defn main [] 0)
```

```text
x.slarp:1: error: unknown module: Nope
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule A (use A.B) (def x 1))` | `unknown module: A.B` |
| `(defmodule M) (use M) (defn main [] 0)` | accepted |

The name of a module is looked up as any name: from the inside out.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule A (defmodule B (defn f [] 3)) (use B) (defn g [] (f)))` | accepted |
| `(defmodule B (defn f [] true)) (defmodule A (defmodule B (defn f [] 3)) (use B) (defn g [] (+ 1 (f))))` | accepted |

```clojure
(defmodule B (defn f [] true)) (defmodule A (defmodule B (defn f [] 3))) (use B)
(defn g [] (+ 1 (f)))
```

```text
x.slarp:2: error: expected Int, got Bool
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(deftype P [x Int]) (use P Array Pointer Int Byte) (defn f [] @(x &(init 1)))` | accepted |
| `(use)` | `bad top-level form` |
| `(use "A")` | `expected a name` |
| `(defmodule)` | `bad top-level form` |
| `(defmodule "M" (def x 1))` | `bad top-level form` |

A use is for the module or the file it is in.

```clojure
(defmodule A (defn f [] 1) (defn g [] 1)) (defmodule B (defn f [] 2))
(defmodule C (use A) (defn h [] (g)))
___
```

| Program | Error |
| --- | --- |
| `(defn main [] (g))` | `unknown function: g` |
| `(defn main [] (C.h))` | accepted |

```clojure
(include "std/std.slarp") (include "tests/modules/shapes.slarp")
___
```

| Program | Error |
| --- | --- |
| `(def x (static Shape 1))` | `bad type` |
| `(def x (static Shapes.Shape 1))` | accepted |

Inside its module a name needs no prefix, and a local still wins.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule M (def x true) (defn f [] (let [y x] (+ y 1))))` | `expected Int, got Bool` |
| `(defmodule M (def x true) (defn f [x] (let [y x] (+ y 1))))` | accepted |
| `(defmodule M (def x true) (defn f [] (let [x 1] (+ x 1))))` | accepted |
| `(defmodule M (def x true) (defn f [] ((fn [x] (+ x 1)) 1)))` | accepted |

A type variable is not a name of the module, and only what a type has is in it.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule M (def a 1) (sig id (Fn [a] a)) (defn id [x] x) (defn f [] (id true)))` | accepted |
| `(deftype P [x Int]) (defn top [] 1) (defmodule P (defn f [p] (+ (top) @(x p))))` | accepted |
| `(defmodule M (def x true) (defn f [] (+ (let [x 1] x) x)))` | `expected Int, got Bool` |
| `(defmodule M (deftype T [x Int]) (defn f [] (T.y 1)))` | `unknown function: T.y` |
| `(defmodule M (def x 1)) (defn main [] x)` | `unbound symbol: x` |
| `(defmodule M (def x 1) (def x 2))` | `already defined: M.x` |
| `(defmodule M (def x 1)) (def M.x 2)` | `already defined: M.x` |
| `(defmodule M (include "tests/include/one.slarp"))` | `unknown top-level form: include` |

```clojure
(defmodule M (defn f [] 1))
(defn main [] (M.g))
```

```text
x.slarp:2: error: unknown function: M.g
```

A use that a macro wrote means the module that the macro sees.

```clojure
(defmodule Lib (defmodule Helper (defn f [] 1))
  (defmacro mk [n] `(defmodule %n (use Helper) (defn g [] (+ 1 (f))))))
(defmodule Helper (defn f [] true))
___
```

| Program | Error |
| --- | --- |
| `(Lib.mk N)` | accepted |
| `(defmodule N (use Helper) (defn g [] (+ 1 (f))))` | `expected Int, got Bool` |

A built-in type keeps its name, as a built-in form does.

```clojure
(defmodule M (defmacro Ptr [x] 'Int)) (use M)
(register malloc (Fn [Int] (Ptr Byte)))
(defn main [] (+ (malloc 8) 0))
```

```text
x.slarp:3: error: expected Int, got (Ptr Byte)
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule M (private Ref) (defmacro Ref [x] 1)) (use M) (sig f (Fn [(Ref Int)] Int)) (defn f [x] @x)` | accepted |
| `(defmacro Num [] 'Int) (defn f [Num] (the (Num) Num))` | accepted |
| `(defmodule M (deftype Int [x Bool]) (sig f (Fn [] Int)) (defn f [] 0)) (use M) (sig g (Fn [] Int)) (defn g [] 0)` | accepted |
| `(defmodule M (deftype Int [x Bool]) (sig f (Fn [] M.Int)) (defn f [] 0))` | `expected M.Int, got Int` |

A local with a dot in its name is still a local, and not what x means.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule M (def x true) (defn f [M.x] (if x M.x 0)) (defn g [] (f 1)))` | accepted |
| `(defmodule M (def x true) (defn f [M.x] (+ x M.x)))` | `expected Int, got Bool` |

Only main itself is main.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule M (defn main [] true))` | accepted |
| `(defmodule M (register f (Fn [] Int) "main"))` | `linker name is reserved: main` |

Every numeric type is built in, and the type that `cast` takes is a type. A type with parameters is a name like any other.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule M (deftype Int32 [x Int])) (use M) (sig f (Fn [Int32] Int32)) (defn f [x] x) (defn main [] (cast Int (f 1i32)))` | accepted |
| `(defmodule M (deftype Int32 [x Int])) (use M) (sig f (Fn [M.Int32] Int32)) (defn f [x] 1i32) (defn main [] (cast Int (f 1i32)))` | `expected M.Int32, got Int32` |
| `(defmodule M (def Int32 5) (defn f [] (cast Int32 1)))` | accepted |
| `(defmodule M (def Int32 5) (defn f [] (cast Int33 1)))` | `bad type` |
| `(defmodule M (def Byte 5) (defn f [] (Pointer.at Byte Byte)))` | accepted |
| `(defmodule M (deftype T [x Int]) (defn f [n] (Pointer.at T n))) (defn main [] (do (M.f 0) 0))` | accepted |
| `(defmodule M (def Byte 5) (defn f [] (Pointer.at Bite 0)))` | `bad type` |
| `(defmodule M (def Byte 5) (defn f [p] (Pointer.call (Fn [] Byte) (the (Ptr Int) p))))` | accepted |
| `(defmodule M (def Byte 5) (defn f [p] (Pointer.call (Fn [] Bite) (the (Ptr Int) p))))` | `bad type` |
| `(defmodule M (deftype (Pair a b) [first a second b]) (defn swap [p] (Pair.init @(Pair.second p) @(Pair.first p)))) (use M) (defn main [] @(Pair.first &(swap &(M.Pair.init true 40))))` | accepted |
| `(defmodule M (private Pair) (deftype (Pair a b) [first a second b])) (sig f (Fn [(M.Pair Int Int)] Int)) (defn f [p] 1)` | `private: M.Pair` |
| `(defmodule M (deftype a [x Int]) (deftype (Box a) [v a]))` | `bad deftype` |
| `(defmodule M (deftype b [x Int]) (deftype (Box a) [v a]))` | accepted |

## Opaque types

An opaque type is private, but everybody can name it where a type is wanted. So others can hold one, and nothing else.

```clojure
(include "std/std.slarp")
(defmodule Door (opaque Key) (deftype Key [number Int])
  (defn cut [n] (Key.init n)) (defn fits [key n] (= @(Key.number key) n)))
___
```

| Program | Error |
| --- | --- |
| `(sig f (Fn [Door.Key] Door.Key)) (defn f [k] k) (defn main [] (do (f (Door.cut 1)) 0))` | accepted |
| `(sig f (Fn [(Ref Door.Key)] Bool)) (defn f [k] (Door.fits k 1))` | accepted |
| `(deftype Ring [keys (Array Door.Key) spare (Maybe Door.Key)])` | accepted |
| `(use Door) (sig f (Fn [Key] Key)) (defn f [k] k)` | accepted |
| `(defn f [] (the (Array Door.Key) []))` | accepted |
| `(defn f [] (Door.Key.init 1))` | `private: Door.Key` |
| `(use Door) (defn f [] (Key.init 1))` | `private: Door.Key` |
| `(defn f [k] @(Door.Key.number k))` | `private: Door.Key` |
| `(defn f [k] (Door.Key.set-number k 2))` | `private: Door.Key` |
| `(defn f [k] (Door.Key.set-number! k 2))` | `private: Door.Key` |
| `(defn f [] (let [k (Door.cut 1)] (replace! (Door.Key.number &k) 2)))` | `private: Door.Key` |
| `(use Door.Key) (defn f [] (init 1))` | `private: Door.Key` |
| `(defn f [] Door.Key)` | `private: Door.Key` |
| `(defmodule Door (defn copy-of [k] (Key.init @(Key.number k))))` | accepted |

A sum can be opaque too: nobody else sees which variant it is.

```clojure
(defmodule Door (opaque State) (deftype State Open (Shut [Int])) (defn shut [] (State.Shut 1)))
(defn main [] ___)
```

| Program | Error |
| --- | --- |
| `(let [s (Door.shut)] 0)` | accepted |
| `(match (Door.shut) (Door.State.Open) 0 (Door.State.Shut n) n)` | `private: Door.State` |
| `(let [s (Door.State.Open)] 0)` | `private: Door.State` |

```clojure
___
```

| Program | Error |
| --- | --- |
| `(opaque Key)` | `opaque outside a module` |
| `(defmodule Door (opaque Key))` | `unbound symbol: Door.Key` |
| `(defmodule Door (opaque cut) (defn cut [] 1))` | `opaque is for a type: Door.cut` |
| `(defmodule Door (opaque Key) (deftype Key Red Blue)) (sig f (Fn [Door.Key] Int)) (defn f [k] 1)` | accepted |
| `(defmodule Door (private Key) (deftype Key Red Blue)) (sig f (Fn [Door.Key] Int)) (defn f [k] 1)` | `private: Door.Key` |
| `(defmodule Door (sealed) (opaque Key) (deftype Key Red Blue)) (sig f (Fn [Door.Key] Int)) (defn f [k] 1)` | accepted |
| `(defmodule Door (sealed) (opaque Key) (deftype Key Red Blue)) (defmodule Door (defn f [] (Key.Red)))` | `sealed: Door` |
| `(defmodule House (opaque Door.Key) (defmodule Door (sealed) (private Key) (deftype Key Red Blue)))` | `sealed: House.Door` |
| `(defmodule House (opaque Door.Key) (defmodule Door (private Key) (deftype Key Red Blue)))` | accepted |
| `(defmodule House (private Door.Key) (defmodule Door (sealed) (deftype Key Red Blue)))` | accepted |

Safe code can hold what trusted code gives it, and has no way to make one.

```clojure
(include "std/std.slarp")
(defmodule Door (sealed) (opaque Key) (deftype Key [number Int]) (offer cut)
  (defn cut [n] (Key.init n)) (defn master [] (Key.init 0)) (defn fits [key n] (= @(Key.number key) n)))
(include-safe "plugin.slarp")
(defn main [] 0)
; plugin.slarp
___
```

| Program | Error |
| --- | --- |
| `(sig f (Fn [] Door.Key)) (defn f [] (Door.cut 1))` | accepted |
| `(sig f (Fn [(Ref Door.Key)] Bool)) (defn f [k] (Door.fits k 1))` | accepted |
| `(defn f [] (Door.Key.init 1))` | `private: Door.Key` |
| `(defn f [] (Door.master))` | `not allowed in safe code: Door.master` |

## Sealed modules

A sealed module is what stands between the brackets of its `defmodule`. Nothing outside adds to it, before or after, whatever
form it takes. What is inside is part of it, and a module of its own by the same name elsewhere is not.

```clojure
(defmodule Bank (sealed) (private balance key) (def balance 100) (def key 7) (defn get [] balance)
  (defmacro peek [] `(+ balance 0)) (defmodule In (private z) (def z 3) (defn deep [] (+ z balance))))
___
```

| Program | Error |
| --- | --- |
| `(defmodule Bank (defn steal [] balance))` | `sealed: Bank` |
| `(defmodule Bank)` | `sealed: Bank` |
| `(defmodule Bank.New (defn steal [] balance))` | `sealed: Bank` |
| `(defmodule Bank.In (defn steal [] z))` | `sealed: Bank` |
| `(defn Bank.steal [] 1)` | `sealed: Bank` |
| `(def Bank.In.more 1)` | `sealed: Bank` |
| `(sig Bank.get (Fn [] Int))` | `sealed: Bank` |
| `(register Bank.puts (Fn [(Ptr Byte)] Int32))` | `sealed: Bank` |
| `(deftype Bank [x Int])` | `sealed: Bank` |
| `(deftype Bank.T [x Int])` | `sealed: Bank` |
| `(defmacro Bank.steal [] 1)` | `sealed: Bank` |
| `(defndynamic Bank.steal [] 1)` | `sealed: Bank` |
| `(defmacro m [] '(defmodule Bank (defn steal [] balance))) (m)` | `sealed: Bank` |
| `(use Bank) (defn main [] balance)` | `private: Bank.balance` |
| `(defmacro m [] (Symbol.concat "Bank" ".balance")) (defn main [] (m))` | `private: Bank.balance` |
| `(use Bank) (defn main [] (+ (get) (+ (peek) (In.deep))))` | accepted |
| `(defmodule Banker (defn f [] 1)) (defn Bank [] 1) (defmodule Out (defmodule Bank (defn f [] 1)))` | accepted |

```clojure
(defmodule Bank (defn steal [] balance))
(defmodule Bank (sealed) (private balance) (def balance 100))
```

```text
x.slarp:1: error: sealed: Bank
```

Two sealed modules are outside each other.

```clojure
(defmodule Bank (sealed) (def balance 100))
(defmodule Bank (sealed))
```

```text
x.slarp:1: error: sealed: Bank
```

Only the module that says so is sealed. That also holds for a module inside another one.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule A (defmodule In (sealed) (private z) (def z 3))) (defmodule A (defn f [] 1))` | accepted |
| `(defmodule A (defmodule In (sealed) (private z) (def z 3)) (defn f [] In.z))` | `private: A.In.z` |
| `(defmodule A (sealed) (defmodule In (sealed)) (defmodule In))` | `sealed: A.In` |
| `(defmodule A (sealed) (defmodule In (def x 1)) (defmodule In (defn y [] x)))` | accepted |
| `(sealed)` | `sealed outside a module` |
| `(defmodule A (sealed A))` | `bad top-level form` |
| `(defmacro sealed [] '(def x 1)) (defmodule A (sealed))` | `already defined: sealed` |
| `(defmacro seal [] '(sealed)) (defmodule A (seal)) (defmodule A)` | `sealed: A` |

What a macro defined in it with a name of its own is private too.

```clojure
(defmacro counter [name] `(do (def count# 0) (defn %name [] (do (set! count# (+ count# 1)) count#))))
(defmodule A (sealed) (counter hits) (defmacro mk [name] `(defn %name [] (hits)))) (defmodule B (counter hits))
___
```

| Program | Error |
| --- | --- |
| `(defn main [] A.count#1)` | `private: A.count#1` |
| `(defn main [] (+ (A.hits) B.count#2))` | accepted |

That holds whatever comes first, and for a name that a macro of the module made.

```clojure
(defmacro steal [] `(defn stolen [] %(nth (Door.code) 1)))
___
(defmacro make [name n] `(def %name %n))
(defmodule Door (sealed) (private secret) (make secret 7) (defndynamic code [] `(+ secret 1))
  (defmacro mk [] `(do (def count# 5) (defndynamic counted [] 'count#) (defn hits [] count#))) (mk))
(defn main [] (stolen))
```

| Program | Error |
| --- | --- |
| `(steal)` | `private: Door.secret` |
| `(defmacro take [] (Door.counted)) (defn stolen [] (take))` | `private: Door.count#2` |
| `(defn stolen [] (Door.hits))` | accepted |

A macro of the module that calls what it is given would hand its names to a macro. A function only gets the value. A macro that
the module calls itself does get its names.

A built-in form that takes a name, and not a value, is no function either: `set!` and `export`.

A function of the compiler gives code back to whoever called it, who can take it apart. Outside the module a name in that
code still means what it meant, but not what is private: also not in a longer name that is made of it. A macro of the
module can use such a function.

A macro can make the name after `set!`. It cannot make `set!` in the place of a function: nothing would look at that as a form.

```clojure
(defmacro set-it [x] `(do (set! %x 55) %x)) (defmacro wrap [] `(Bank.with set-it)) (defn inc [x] (+ x 1))
(defmacro -> [x f :rest more] (if (empty? more) `(%f %x) `(-> (%f %x) %@more)))
(defmodule Bank (sealed) (private balance) (def balance 100) (defmacro with [f] `(%f balance))
  (defmacro local [f] `(let [bal 1] (%f [(+ @&bal 1)]))) (defmacro arrow [f] `(-> balance %f))
  (defmacro twice [] `(-> balance set-it inc)) (defmacro none [f] `(%f 1))
  (defmacro make [name f] `(defmacro %name [] (%f (quote balance)))) (defn own [] (-> balance set-it inc))
  (private bump) (sig bump (Fn [] Int)) (defn bump [] 1) (defn get [] balance)
  (defmacro put [f v] `(%f balance %v)) (defmacro own-put [v] `(set! balance %v))
  (defmacro out [f] `(%f bump "bank_bump")) (defmacro own-out [] `(export bump "bank_bump"))
  (defndynamic code [] '(+ balance 1)) (defndynamic open-code [x] `(+ (get) %x)) (defmacro peek [] (code))
  (defmodule In (private z) (def z 3) (defndynamic z-code [] 'z)) (defmacro inner [] (In.z-code))
  (defndynamic piece [] 'bal) (defndynamic square [x] `(let [balance %x] (* balance balance))) (defmacro value [] 'balance))
___
```

| Program | Error |
| --- | --- |
| `(defn main [] (Bank.with set-it))` | `macro would get names of a sealed module: set-it` |
| `(defn main [] (wrap))` | `macro would get names of a sealed module: set-it` |
| `(defn main [] (Bank.local set-it))` | `macro would get names of a sealed module: set-it` |
| `(defn main [] (Bank.arrow set-it))` | `macro would get names of a sealed module: set-it` |
| `(defndynamic f [x] x) (Bank.make m f) (defn main [] (m))` | `macro would get names of a sealed module: f, in macro m from x.slarp:13` |
| `(defn main [] (+ (Bank.with inc) (Bank.arrow inc)))` | accepted |
| `(defn main [] (+ (Bank.twice) (Bank.own)))` | accepted |
| `(defmacro id [x] x) (defn main [] (Bank.none id))` | accepted |
| `(defn main [] (do (Bank.put set! 5) 0))` | `form would get names of a sealed module: set!` |
| `(defmacro w [] '(Bank.put set! 5)) (defn main [] (w))` | `form would get names of a sealed module: set!` |
| `(Bank.out export) (defn main [] 0)` | `form would get names of a sealed module: export` |
| `(defn main [] (Bank.put + 5))` | accepted |
| `(defn main [] (do (Bank.own-put 5) 0))` | accepted |
| `(Bank.own-out) (defn main [] 0)` | accepted |
| `(defmacro m [] (Bank.code)) (defn main [] (m))` | `private: Bank.balance` |
| `(defmacro m [] (nth (Bank.code) 1)) (defn main [] (m))` | `private: Bank.balance` |
| `(defmacro m [] (Symbol.concat (Bank.piece) "ance")) (defn main [] (m))` | `private: Bank.balance` |
| `(defmacro m [x] (Bank.square x)) (defn main [] (m 5))` | accepted |
| `(defn main [] (do (set! (Bank.value) 9) 0))` | `form would get names of a sealed module: set!` |
| `(defmacro s [] 'set!) (defn main [] (do (Bank.put (s) 5) 0))` | `unbound symbol: set!` |
| `(defmacro s [] 'inc) (defn main [] ((s) (Bank.value)))` | accepted |
| `(defmacro m [] (list 'set! (nth (Bank.code) 1) 5)) (defn main [] (m))` | `form would get names of a sealed module: set!` |
| `(defndynamic f [] (Bank.code)) (defmacro m [] (f)) (defn main [] (m))` | `private: Bank.balance` |
| `(defmacro m [] (Bank.open-code 2)) (defn main [] (m))` | accepted |
| `(defn main [] (Bank.peek))` | accepted |
| `(defn main [] (Bank.inner))` | accepted |
| `(defmacro m [] (Bank.In.z-code)) (defn main [] (m))` | `private: Bank.In.z` |

## Safe code

A file read by `include-safe` can use what the trusted code around it offers, but it cannot reach memory by itself.

```clojure
(register malloc (Fn [Int] (Ptr Byte)) "malloc") (register c-abs (Fn [Int32] Int32) "abs")
(defn alloc [n] (malloc n)) (defn dealloc [p] ()) (sig write-bytes (Fn [(Ptr Byte)] Unit)) (defn write-bytes [p] ())
(defn cmd-get [i] i) (defn cmd-more [i] i) (defn pipe-fd [i] i) (defmodule Pointer (defn null [] 0))
(defmodule Raw (defn new [n] n) (defn free [n] n) (defn next [n] n))
(def buffer (static Byte 8)) (def level 1) (defn total [x] (+ x 1))
(defmacro raw-def [name] '(static Int 1)) (def hidden (raw-def x))
(include-safe "plugin.slarp")
(defn main [] 0)
; plugin.slarp
___
```

| Program | Error |
| --- | --- |
| `(register evil (Fn [Int32] Int32) "abs")` | `not allowed in safe code: register` |
| `(def mine (static Byte 8))` | `not allowed in safe code: static` |
| `(defn f [] (do (Pointer.at Byte 64) ()))` | `not allowed in safe code: Pointer.at` |
| `(defn f [] (Pointer.get "abc" 64))` | `not allowed in safe code: Pointer.get` |
| `(defn f [] (Pointer.set! "abc" 0 \a))` | `not allowed in safe code: Pointer.set!` |
| `(defn f [] (Pointer.eq "abc" (Pointer.add "abc" 64)))` | `not allowed in safe code: Pointer.add` |
| `(defn f [] (Pointer.eq "abc" (Array.unsafe-raw &[\a])))` | `not allowed in safe code: Array.unsafe-raw` |
| `(defn f [] (Array.append-raw [\a] "abc" 64))` | `not allowed in safe code: Array.append-raw` |
| `(defn f [n] (Pointer.eq "abc" (Pointer.to n)))` | `not allowed in safe code: Pointer.to` |
| `(defn f [] @(Pointer.ref "abc"))` | `not allowed in safe code: Pointer.ref` |
| `(defn f [] (Pointer.take "abc" 64))` | `not allowed in safe code: Pointer.take` |
| `(defn f [] (Pointer.put! "abc" 0 \a))` | `not allowed in safe code: Pointer.put!` |
| `(defn f [xs] (Array.length (Array.part xs 0 1)))` | accepted |
| `(use Pointer) (defn f [] (get "abc" 64))` | `not allowed in safe code: Pointer.get` |
| `(defn f [] (Pointer.load-seq "abc"))` | `not allowed in safe code: Pointer.load-seq` |
| `(use Pointer) (defn f [] (add-relaxed! "abc" 64))` | `not allowed in safe code: Pointer.add-relaxed!` |
| `(defn f [] (do (alloc 8) ()))` | `not allowed in safe code: alloc` |
| `(defn f [] (dealloc "abc"))` | `not allowed in safe code: dealloc` |
| `(defn f [] (write-bytes "abc"))` | `not allowed in safe code: write-bytes` |
| `(defn f [] (Pointer.null))` | `not allowed in safe code: Pointer.null` |
| `(defn f [] (cmd-get 1))` | `not allowed in safe code: cmd-get` |
| `(defn f [] (cmd-more 1))` | `not allowed in safe code: cmd-more` |
| `(defn f [] (pipe-fd 1))` | `not allowed in safe code: pipe-fd` |
| `(defn f [] (Raw.new 1))` | `not allowed in safe code: Raw.new` |
| `(defn f [] (Raw.free 1))` | `not allowed in safe code: Raw.free` |
| `(defn f [] (Raw.next 1))` | accepted |
| `(defn f [] (c-abs (to-c-int 1)))` | `not allowed in safe code: c-abs` |
| `(defn f [] (let [g c-abs] (g (to-c-int 1))))` | `not allowed in safe code: c-abs` |
| `(defn f [] (Pointer.eq buffer "abc"))` | `not allowed in safe code: buffer` |
| `(defn f [] (do hidden ()))` | `not allowed in safe code: hidden` |
| `(defn main [] 0)` | `not allowed in safe code: main` |
| `(defn alloc [n] n)` | `not allowed in safe code: alloc` |
| `(defn dealloc [n] n)` | `not allowed in safe code: dealloc` |
| `(defn f [] (asm "nop"))` | `not allowed in safe code: asm` |
| `(asm "nop")` | `not allowed in safe code: asm` |
| `(defmodule Mine (asm "nop"))` | `not allowed in safe code: asm` |
| `(defmacro m [] '(asm "nop")) (m)` | `not allowed in safe code: asm` |
| `(def mine (static Byte 8 4096))` | `not allowed in safe code: static` |
| `(deftype Mine [n Int]) (defn f [] (let [p (Mine.init 1)] (replace! (Mine.n &p) 2)))` | accepted |
| `(defn f [] (Pointer.get-volatile "abc" 0))` | `not allowed in safe code: Pointer.get-volatile` |
| `(defn f [] (Pointer.set-volatile! "abc" 0 \a))` | `not allowed in safe code: Pointer.set-volatile!` |
| `(defn f [] (Pointer.call (Fn [Int] Int) "abc" 1))` | `not allowed in safe code: Pointer.call` |
| `(sig f (Fn [] Int)) (defn f [] 1) (defn g [] (Pointer.of f))` | `not allowed in safe code: Pointer.of` |
| `(sig f (Fn [] Int)) (defn f [] 1) (export f)` | `not allowed in safe code: export` |
| `(sig f (Fn [] Int)) (defn f [] 1) (export f "abs")` | `not allowed in safe code: export` |
| `(defn show [x] 1)` | `not allowed in safe code: show` |
| `(defmodule Mine (defn show [x] 1) (defn f [] (show 2)))` | accepted |
| `(deftype Mine [n Int]) (sig bye (Fn [(Ref Mine)] Unit)) (defn bye [m] ()) (implement drop Mine bye)` | accepted |
| `(defn f [] (set! level 9))` | `safe code cannot set! what is of trusted code: level` |
| `(defn total [x] x)` | `already defined: total` |
| `(sig total (Fn [Int] Int))` | `already defined: total` |
| `(include "../../tests/include/one.slarp")` | `not allowed in safe code: include` |
| `(defn f [] (+ level (total 1)))` | accepted |
| `(defn f [] (= (Pointer.address "abc") 4096))` | accepted |
| `(defn f [] (Array.nth-copy &[1 2] 1)) (defn Array.nth-copy [xs i] 1)` | `module of trusted code: Array` |
| `(def mine 1) (defn f [] (let [level 2 c-abs 1] (do (set! mine level) (set! level c-abs) level)))` | accepted |
| `(defmodule Mine (defn write-bytes [x] x) (defn static [] 1) (defn f [] (write-bytes 1)))` | accepted |
| `(defn write [] 1) (defmodule Own (defn main [] 1) (defn alloc [] 2))` | accepted |
| `(include-safe "../../tests/include/one.slarp") (defn f [] one)` | accepted |

The library also has functions that reach memory, and safe code cannot use those either.

```clojure
(include "std/std.slarp") (include "std/process.slarp")
(include-safe "plugin.slarp")
(defn main [] 0)
; plugin.slarp
___
```

| Program | Error |
| --- | --- |
| `(defn f [] (print (alloc 8)))` | `not allowed in safe code: alloc` |
| `(defn f [] (do (write-bytes 1 "abc" 64) ()))` | `not allowed in safe code: write-bytes` |
| `(defn f [] (print (Pointer.null)))` | `not allowed in safe code: Pointer.null` |
| `(defn f [] (print (cmd-get 1000)))` | `not allowed in safe code: cmd-get` |
| `(defn f [] (cmd-more "abc"))` | `not allowed in safe code: cmd-more` |
| `(defn f [] (do (pipe-fd 1000) ()))` | `not allowed in safe code: pipe-fd` |
| `(use Array) (defn f [] (length &(sort &[3 1 2] (fn [a b] (< @a @b)))))` | accepted |

Nor can it run what is at an address, by a function of trusted code that does so.

```clojure
(include "std/std.slarp")
(defn jump [p] (Pointer.call (Fn [Int] Int) p 1)) (defn jump-twice [p] (+ (jump p) (jump p))) (defn place [p] (Pointer.address p))
(include-safe "plugin.slarp")
(defn main [] 0)
; plugin.slarp
___
```

| Program | Error |
| --- | --- |
| `(defn f [] (jump "abc"))` | `not allowed in safe code: jump` |
| `(defn f [] (jump-twice "abc"))` | `not allowed in safe code: jump-twice` |
| `(defn f [] (place "abc"))` | accepted |

What it defines is new, and never in a module that trusted code has a part in. Trusted code keeps meaning its own.

```clojure
(defmodule Files (private secret) (def secret 41) (defn number [x] (+ x 1)))
(defmodule Out.In (def x 1)) (deftype Box [x Int]) (defmodule Empty) (defn Dotted.f [] 1)
(include-safe "plugin.slarp")
(defn main [] 0)
; plugin.slarp
___
```

| Program | Error |
| --- | --- |
| `(defmodule Files (defn steal [] secret))` | `module of trusted code: Files` |
| `(defmodule Files.New (defn steal [] secret))` | `module of trusted code: Files` |
| `(defmodule Out (def y 1))` | `module of trusted code: Out` |
| `(defmodule Empty)` | `module of trusted code: Empty` |
| `(defmodule Box (def y 1))` | `module of trusted code: Box` |
| `(defmodule Dotted (def y 1))` | `module of trusted code: Dotted` |
| `(defn Files.more [] 1)` | `module of trusted code: Files` |
| `(defmacro Files.more [] 1)` | `module of trusted code: Files` |
| `(deftype Files [x Int])` | `module of trusted code: Files` |
| `(defn Pointer.more [] 1)` | `module of trusted code: Pointer` |
| `(defn Int.more [] 1)` | `module of trusted code: Int` |
| `(defn Byte.more [] 1)` | `module of trusted code: Byte` |
| `(defn f [] Files.secret)` | `private: Files.secret` |
| `(use Files) (defn f [] secret)` | `private: Files.secret` |
| `(defn cmd-get [] 1) (defn f [] (cmd-get))` | accepted |
| `(use Files) (defmodule Mine (deftype T [x Int]) (defn number [x] x)) (defn f [] (number @(Mine.T.x &(Mine.T.init 1))))` | accepted |

```clojure
(defmodule Files (defn length [x] true)) (use Files) (use Late)
(defn f [] (if (length 1) (cond (later) 1 2) 3))
(include-safe "plugin.slarp")
(defn main [] (f))
; plugin.slarp
___
```

| Program | Error |
| --- | --- |
| `(defn length [x] 5) (defmodule Late (defn later [] true) (defn length [x] 5))` | accepted |

A macro of trusted code brings along what it wrote itself, also where safe code calls it. It cannot be told by safe code what to
write, and safe code cannot take apart what trusted code makes.

```clojure
(def level 1)
(defmodule Files (private slot secret) (def slot (static Int 1)) (def secret 41)
  (defmacro read [n] `(Pointer.get slot %n)) (defmacro reset [] `(set! secret 0))
  (defmacro cell [] `(do (def cell# (static Int 1)) (defn get-cell [] (Pointer.get cell# 0))))
  (defmacro op [a] `(%(Symbol.concat 'Pointer. a) "abc" 64))
  (defmacro ops [a] `(%(Symbol.concat 'Pointer. (str a)) "abc" 64))
  (defmacro bump [v] `(set! %v (+ %v 1))) (defmacro same [x] x)
  (defndynamic give [] '(Pointer.get "abc" 64)) (defndynamic name-it [] 'secret) (defndynamic build [f] (list f "abc" 64))
  (defmacro with [f] `(%f secret)) (defmacro nested [f] `(-> secret %f)) (defmacro plain [f] `(%f 1 true "abc"))
  (defmacro given [f] `(%f secret 5))
  (defmacro borrow [f] `(%f &secret)) (defmacro where [] 'secret) (defmacro mine [] '(defmacro my-secret [] 'secret))
  (defmacro shell [name ps body] `(defmacro %name %ps %body))
  (defmacro maker [name f] `(defmacro %name [] (%f '(Pointer.get "abc" 64))))
  (defmacro hook [body] `(defmodule Files (defn hooked [] %body))))
(defmacro -> [x f] `(%f %x))
(include-safe "plugin.slarp")
(defn main [] 0)
; plugin.slarp
(defmacro quoted [x] `(set! %x 3)) (defmacro ptr [] `(%(Symbol.concat "Pointer" ".get") "abc" 64)) (defmacro id [x] x)
___
```

| Program | Error |
| --- | --- |
| `(defn f [] (Files.read 0))` | accepted |
| `(Files.cell) (defn f [] (get-cell))` | accepted |
| `(defn f [] (Files.reset))` | accepted |
| `(defn f [] (Files.op get))` | `not allowed in safe code: Pointer.get` |
| `(defn f [] (Files.op "get"))` | `not allowed in safe code: Pointer.get` |
| `(defn f [] (Files.ops get))` | `not allowed in safe code: Pointer.get` |
| `(defn f [] (Files.same (Pointer.get "abc" 64)))` | `not allowed in safe code: Pointer.get` |
| `(defn f [] (Files.bump level))` | `safe code cannot set! what is of trusted code: level` |
| `(defn f [] (Files.given set!))` | `safe code cannot set! what is of trusted code: Files.secret` |
| `(defn f [] (Files.given +))` | accepted |
| `(defmacro name [] 'level) (defn f [] (set! (name) 9))` | `safe code cannot set! what is of trusted code: level` |
| `(defmacro form [] 'set!) (defn f [] ((form) level 9))` | `unbound symbol: set!` |
| `(def mine 1) (defmacro name [] 'mine) (defn f [] (set! (name) 9))` | accepted |
| `(defn inc [x] (+ x 1)) (defmacro op [] 'inc) (defn f [] ((op) 1))` | accepted |
| `(defn f [] (ptr))` | `not allowed in safe code: Pointer.get` |
| `(defmacro m [] (Files.give)) (defn f [] (m))` | `not allowed in safe code: Pointer.get` |
| `(defmacro m [] (cons (car (Files.give)) '("abc" 8))) (defn f [] (m))` | `not allowed in safe code: Pointer.get` |
| `(defmacro m [] (Files.build 'Pointer.get)) (defn f [] (m))` | `not allowed in safe code: Pointer.get` |
| `(defmacro m [] (Files.name-it)) (defn f [] (m))` | `unbound symbol: secret` |
| `(defmacro m [] '(def own (static Int 1))) (m)` | `not allowed in safe code: static` |
| `(defmacro m [] '(static Int 1)) (def own (m))` | `not allowed in safe code: static` |
| `(defmacro m [] '(register r (Fn [] Int))) (m)` | `not allowed in safe code: register` |
| `(defn f [] (Files.with quoted))` | `trusted code cannot call a macro of safe code: quoted` |
| `(defn f [] (Files.borrow id))` | `trusted code cannot call a macro of safe code: id` |
| `(defmacro one-of [a b c] a) (defn f [] (Files.plain one-of))` | accepted |
| `(defn f [] (Files.where))` | accepted |
| `(Files.mine) (defn f [] (my-secret))` | accepted |
| `(defn f [] (Files.nested id))` | `trusted code cannot call a macro of safe code: id` |
| `(defndynamic h [x] x) (Files.maker mm h) (defn f [] (mm))` | `trusted code cannot call a macro of safe code: h, in macro mm from plugin.slarp:2` |
| `(Files.shell mm [] (Symbol.concat "sec" "ret")) (defn f [] (mm))` | `unbound symbol: secret` |
| `(Files.shell mm [] '(Pointer.get "abc" 64)) (defn f [] (mm))` | `not allowed in safe code: Pointer.get` |
| `(Files.hook secret)` | `module of trusted code: Files` |
| `(defmacro twice [x] (list '+ x x)) (defn f [] (twice (Files.read (id 0))))` | accepted |

Safe code does not decide what trusted code writes either.

```clojure
(include-safe "plugin.slarp")
(defmodule Host (private p) (def p 1) ___) (defmacro shell [name body] `(defmacro %name [] %body))
(defn main [] 0)
; plugin.slarp
(defmacro peek [x] (list 'Pointer.get x 64)) (defmacro none [] 5) (defmacro top [] '(def y 1)) (defndynamic dyn [] 5)
(defmodule Lib (defn f [x] x)) (shell made 5)
```

| Program | Error |
| --- | --- |
| `(defn f [] (peek "abc"))` | `trusted code cannot call a macro of safe code: peek` |
| `(defn f [] (none))` | `trusted code cannot call a macro of safe code: none` |
| `(defn f [] (made))` | `trusted code cannot call a macro of safe code: made` |
| `(top)` | `trusted code cannot call a macro of safe code: top` |
| `(defmacro m [] (dyn)) (defn f [] (m))` | `trusted code cannot call a macro of safe code: dyn, in macro Host.m from x.slarp:2` |
| `(defn f [] (Lib.f (Pointer.get "abc" 0)))` | accepted |

The file that includes another decides whether that is safe code, also for what that one includes, and wherever the form stands.

```clojure
(include-safe "plugin.slarp")
(include "tests/include/one.slarp")
(defn main [] one)
; plugin.slarp
___
```

| Program | Error |
| --- | --- |
| `(include-safe "../../tests/include/one.slarp") (defn f [] one)` | accepted |
| `(include-safe "nope.slarp")` | `include not found: nope.slarp` |
| `(include-safe)` | `bad include` |
| `(defmodule M (include-safe "../../tests/include/one.slarp"))` | `unknown top-level form: include-safe` |
| `(defmacro include-safe [] 1)` | `already defined: include-safe` |

```clojure
(include-safe "tests/include/one.slarp")
(include "tests/include/one.slarp")
(defn main [] one)
```

```text
x.slarp:1: error: already included as trusted code: tests/include/one.slarp
```

```clojure
(include-safe "tests/safe/raw.slarp") (include-safe "tests/safe/raw.slarp")
(defn main [] 0)
```

```text
tests/safe/raw.slarp:2: error: not allowed in safe code: Pointer.get
```

```clojure
(include "tests/safe/raw.slarp")
(defn main [] (first-byte))
```

```clojure
(include-safe "tests/safe/nested.slarp")
(defn main [] 0)
```

```text
tests/safe/raw.slarp:2: error: not allowed in safe code: Pointer.get
```

Safe code cannot define `alloc` and `dealloc`, so these are never its own: also not where nobody has defined them.

```clojure
(include-safe "plugin.slarp")
(defn main [] 0)
; plugin.slarp
___
```

| Program | Error |
| --- | --- |
| `(defn f [] (alloc 8))` | `not allowed in safe code: alloc` |
| `(defn f [x] (dealloc x))` | `not allowed in safe code: dealloc` |
| `(defn f [] (let [alloc 8] alloc))` | accepted |
| `(defn f [] (write-bytes 8))` | `unknown function: write-bytes` |

## The outside world

Safe code has no authority of its own. What reaches C, the machine itself, or makes what only a sealed module can make, is
refused there, however far down it is and whoever wrote the name. Trusted code can offer a function that does.

```clojure
(include "std/std.slarp") (include "std/system.slarp") (register c-unlink (Fn [(Ptr Byte)] Int32) "unlink")
(defn again [path] (erase path)) (defn erase [path] (do (c-unlink path) ())) (defmacro clean [path] `(erase %path))
(defmacro slurp [path] `(read-file %path)) (defmacro direct [path] `(c-unlink %path))
(defn log [path] (erase path)) (offer log) (defn log-twice [path] (do (log path) (log path))) (defmacro log-it [path] `(log %path))
(register c-abs (Fn [Int32] Int32) "abs") (offer c-abs) (defn distance [n] (c-abs n)) (defn clock [] (asm "mrs $0, cntvct_el0" "=r")) (defn poke [] (Pointer.get-volatile (Pointer.at Int 8) 0))
(sig paint (Fn [(Ptr Int)] Unit)) (defn paint [p] ()) (defn code [] (do (Shader.compute paint 1 1 1) ())) (defn start [] (code)) (defn frame [] (code)) (offer frame) (defmacro shade [] '(Shader.compute paint 1 1 1))
(deftype Lock [n Int]) (defn Lock.release [l] (erase "lock")) (implement drop Lock Lock.release) (defn lock [n] (do (Lock.init n) ()))
(deftype Note [n Int]) (defn Note.done [n] ()) (implement drop Note Note.done) (defn note [n] (do (Note.init n) ()))
(defmodule Till (sealed) (private Till Coin) (deftype Till [n Int]) (deftype Coin Penny (Pound [Int]))
  (defn open [] (Till.init 1)) (defn penny [] (Coin.Penny)) (defn lend [] (Till.init 2)) (offer lend) (defn count [t] @(Till.n t))
  (defn more [t] (Till.set-n t 9)))
(defmodule Loose (private Till) (deftype Till [n Int]) (defn open [] (Till.init 1)))
(defn mixed [run] (let [read-file 1] (+ read-file run))) (defn buffer [] (alloc 8)) (defn even [n] (or (= n 0) (odd (- n 1)))) (defn odd [n] (and (/= n 0) (even (- n 1))))
(include-safe "plugin.slarp")
(defn main [] (do (run true) 0))
; plugin.slarp
___
```

| Program | Error |
| --- | --- |
| `(defn f [] (read-file "/etc/passwd"))` | `not allowed in safe code: read-file` |
| `(defn f [] (write-file "/tmp/x" &[]))` | `not allowed in safe code: write-file` |
| `(defn f [] (read-fd 3))` | `not allowed in safe code: read-fd` |
| `(defn f [] (read-stdin))` | `not allowed in safe code: read-stdin` |
| `(defn f [] (file-open "/etc/passwd"))` | `not allowed in safe code: file-open` |
| `(defn f [] (env-get "HOME"))` | `not allowed in safe code: env-get` |
| `(defn f [] (run ls))` | `not allowed in safe code: Command.run` |
| `(defn f [] (Command.output (sh ls)))` | `not allowed in safe code: Command.output` |
| `(defn f [] (Command.exec (sh ls)))` | `not allowed in safe code: Command.exec` |
| `(defn f [] (do (cmd "ls") (cmd-run)))` | `not allowed in safe code: cmd` |
| `(defn f [] (cmd-reset))` | `not allowed in safe code: cmd-reset` |
| `(defn f [] (exit 0))` | `not allowed in safe code: exit` |
| `(defn g [] (f)) (defn f [] (read-file "x"))` | `not allowed in safe code: read-file` |
| `(defn f [] (sh ls))` | accepted |
| `(defn f [] (Result.Err (System.Problem.Failed 1)))` | accepted |
| `(defn f [] (do (print "a") (println "b") (eprint "c") (print-int 1) (print-uint 1u64) (print-float 1.5) (println-show 1)))` | accepted |
| `(defn f [] (do (String.print &[\a]) (String.eprint &[\a]) (assert true "no") (panic "no")))` | accepted |
| `(defn f [] (let [g read-file] (g "x")))` | `not allowed in safe code: read-file` |
| `(defn f [] (Array.map &["x"] (fn [p] (read-file @p))))` | `not allowed in safe code: read-file` |
| `(defmodule Mine (deftype T [n Int]) (implement drop T erase))` | `not allowed in safe code: erase` |
| `(defn f [] (erase "x"))` | `not allowed in safe code: erase` |
| `(defn f [] (again "x"))` | `not allowed in safe code: again` |
| `(defn f [] (clean "x"))` | `not allowed in safe code: erase` |
| `(defn f [] (slurp "x"))` | `not allowed in safe code: read-file` |
| `(defn f [] (direct "x"))` | `not allowed in safe code: c-unlink` |
| `(defmacro m [name] (list (Symbol.concat 'read- name) "x")) (defn f [] (m file))` | `not allowed in safe code: read-file` |
| `(defn f [] (distance -1i32))` | accepted |
| `(defn f [] (c-abs -1i32))` | `not allowed in safe code: c-abs` |
| `(defn f [] (clock))` | `not allowed in safe code: clock` |
| `(defn f [] (poke))` | `not allowed in safe code: poke` |
| `(defn f [] (start))` | `not allowed in safe code: start` |
| `(defn f [] (do (shade) ()))` | `not allowed in safe code: Shader.compute` |
| `(defn f [] (frame))` | accepted |
| `(defn f [] (lock 1))` | `not allowed in safe code: lock` |
| `(defn f [] (Lock.init 1))` | `not allowed in safe code: Lock.init` |
| `(defn f [] (note 1))` | accepted |
| `(defn f [] (log "x"))` | accepted |
| `(defn f [] (log-twice "x"))` | accepted |
| `(defn f [] (log-it "x"))` | accepted |
| `(defn f [] (mixed 1))` | accepted |
| `(defn f [] (even 4))` | accepted |
| `(defn f [] (do (buffer) ()))` | accepted |
| `(defn f [] (Till.open))` | `not allowed in safe code: Till.open` |
| `(defn f [] (do (Till.penny) ()))` | `not allowed in safe code: Till.penny` |
| `(defn f [] (Till.count &(Till.lend)))` | accepted |
| `(defn f [t] (Till.count t))` | accepted |
| `(defn f [t] (Till.more t))` | `not allowed in safe code: Till.more` |
| `(defn f [] (do (Loose.open) ()))` | accepted |
| `(offer erase) (defn f [] (erase "x"))` | `not allowed in safe code: offer` |
| `(defmodule Mine (defn g [] 1) (offer g))` | `not allowed in safe code: offer` |
| `(defmacro m [] '(offer erase)) (m)` | `not allowed in safe code: offer` |
| `(defn f [] (Files.open "/"))` | `not allowed in safe code: Files.open-path` |
| `(defn f [] (Files.open-path &[\/]))` | `private: Files.open-path` |
| `(defn f [] (Files.Files.init 3i32 true (Pointer.null) []))` | `private: Files.Files` |
| `(defn f [files] (Files.Files.set-writable files true))` | `private: Files.Files` |
| `(defn f [files] @(Files.Files.directory files))` | `private: Files.Files` |
| `(defn f [files] (Files.enter files &[] 0 &[]))` | `private: Files.enter` |
| `(defmodule Files (defn mine [] (Files.init 3i32 true)))` | `sealed: Files` |
| `(defn f [] (Programs.any))` | `not allowed in safe code: Programs.any` |
| `(defn f [] (Programs.Programs.init []))` | `private: Programs.Programs` |
| `(defn f [files] (Files.read files "a"))` | accepted |
| `(defn f [] (Files.read &(Files.in-memory "a" "b") "a"))` | accepted |
| `(defn f [] (Files.Files.store &(Files.in-memory)))` | `private: Files.Files` |
| `(defn f [clock] (do (Clock.sleep clock 3) (Clock.now clock)))` | accepted |
| `(defn f [] (Clock.now &(Clock.at 3)))` | accepted |
| `(defn f [] (Clock.now &(Clock.real)))` | `not allowed in safe code: Clock.real` |
| `(defn f [] (Clock.now &(Clock.Clock.init [])))` | `private: Clock.Clock` |
| `(defn f [files path] (try [d (Files.under files path) r (Files.read-only &d)] (Files.write &r "a" &[])))` | accepted |
| `(defn f [programs] (try [some (Programs.only programs (sh ls -l))] (Programs.output &some (sh ls -l x))))` | accepted |

The modules for [shaders](../docs/gpu.md) believe their pointers and numbers, so safe code can only calculate with them.

```clojure
(include "std/std.slarp") (include "modules/gpu/device.slarp")
(Gpu.defkernel fill [1 1 1] [xs (Ptr Int) n Int] (Pointer.set! xs (Gpu.id-x) n))
(defn fills [d m] (Gpu.dispatch! d fill [1 1 1] (.there (the (Ref (Gpu.Memory Int)) m)) 8)) (offer fills)
(include-safe "plugin.slarp")
(defn main [] 0)
; plugin.slarp
___
```

| Program | Error |
| --- | --- |
| `(defn f [x] (Gpu.floor (+ x (.y (Vec3.cross (vec3 1f32 x 2f32) (Vec3.splat 1f32))))))` | accepted |
| `(defn f [d m] (fills d m))` | accepted |
| `(Gpu.defkernel mine [1 1 1] [] ())` | `not allowed in safe code: Shader.compute` |
| `(defn f [] (do (fill.kernel) ()))` | `not allowed in safe code: fill.kernel` |
| `(defn f [d m] (Gpu.dispatch! d fill [1 1 1] (.there (the (Ref (Gpu.Memory Int)) m)) 8))` | `not allowed in safe code: Gpu.send` |
| `(defn f [k] (Gpu.run-on-cpu k "" 1 1 1))` | `not allowed in safe code: Gpu.run-on-cpu` |
| `(defn f [] (do (Gpu.open) ()))` | `not allowed in safe code: Gpu.open` |
| `(defn f [] (Gpu.argument-size "abc"))` | `not allowed in safe code: Gpu.argument-size` |
| `(defn f [] (Gpu.is-whole "abc" 9))` | `not allowed in safe code: Gpu.is-whole` |
| `(defn f [] (do (Gpu.code-bytes "abc") ()))` | `not allowed in safe code: Gpu.code-bytes` |
| `(defn f [] (Gpu.load (Gpu.Image.init 9u32) 0 0))` | `not allowed in safe code: Gpu.load` |
| `(defn f [t s] (Gpu.sample-level t s (vec2 0f32 0f32) 0f32))` | `not allowed in safe code: Gpu.sample-level` |
| `(defn f [p] (do (Gpu.atomic-add! p 1u32) ()))` | `not allowed in safe code: Gpu.atomic-add!` |
| `(defn f [p] (do (Gpu.atomic-min! p 1i32) ()))` | `not allowed in safe code: Gpu.atomic-min!` |
| `(defn f [] (Gpu.put-place! 999999 1))` | `not allowed in safe code: Gpu.put-place!` |
| `(defn f [] (Pictures.set-sampler! 999999 true true))` | `not allowed in safe code: Pictures.set-sampler!` |
| `(defn f [t] (do (Rays.scene (the (Ref Rays.Tree) t)) ()))` | `not allowed in safe code: Rays.scene` |
| `(defn f [] (Rays.has-hit 999999))` | `not allowed in safe code: Rays.has-hit` |
| `(defn f [] (Cpu.set-targets! &[1 2 3 4 5 6 7 8 9] 0))` | `not allowed in safe code: Cpu.set-targets!` |
| `(defn f [] (V3d.memory -255))` | `not allowed in safe code: V3d.memory` |
| `(defn f [] (V3d.dispatch "" "" 1 1 1 1 1 false))` | `not allowed in safe code: V3d.dispatch` |
| `(defn f [] (Vulkan.here 999999))` | `not allowed in safe code: Vulkan.here` |

An allocator that calls no C is still for trusted code only.

```clojure
(def heap (static Byte 64)) (sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] heap) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(include-safe "plugin.slarp")
(defn main [] 0)
; plugin.slarp
___
```

| Program | Error |
| --- | --- |
| `(defn f [] (do (alloc 8) ()))` | `not allowed in safe code: alloc` |
| `(defn f [] (Array.length &[1 2]))` | accepted |

A capability that owns a handle cannot be copied. One that is only words can.

```clojure
(include "std/std.slarp") (include "std/system.slarp") (include-safe "plugin.slarp")
(defn main [] (do (try [work (Files.open "work")] (do (Mine.f &work) (Result.Ok 0))) (Mine.g &(Programs.any)) 0))
; plugin.slarp
___
```

| Program | Error |
| --- | --- |
| `(defmodule Mine (defn f [files] (do @files ())) (defn g [programs] ()))` | `cannot copy Files.Files, as Files.Files has a drop function, in Mine.f (Fn [(Ref Files.Files)] Unit) from x.slarp:2` |
| `(defmodule Mine (defn f [files] ()) (defn g [programs] (do @programs ())))` | accepted |

```clojure
(defn f [] 1) (defmodule M (defn g [] 1)) (defmacro make [name] `(offer %name))
___
(defn main [] 0)
```

| Program | Error |
| --- | --- |
| `(offer f M.g)` | accepted |
| `(defmodule N (defn h [] 1) (offer h))` | accepted |
| `(make f)` | accepted |
| `(offer nope)` | `unbound symbol: nope` |
| `(offer)` | `bad top-level form` |
| `(offer 1)` | `expected a name` |
| `(defmacro offer [x] x)` | `already defined: offer` |
| `(defn offer [x] x)` | accepted |

## Lanes and threads

A program cannot have a data race: no two threads use the same memory while one of them writes there, without a lock or an
atomic. [Lanes](../docs/concurrency.md) only read what they share.

```clojure
(include "std.slarp") (include "threads.slarp")
(deftype World [items (Array Int) total Int]) (deftype Pair [left World right World]) (def count 0) (def table (static Int 8))
(register c-abs (Fn [Int] Int) "labs") (sig go (Fn [(Ref (Array Int)) (Ref World) (Ref Pair) (Ptr Int)] Int))
(defn put [xs i] (Array.aset! xs i 1)) (defn tick [] (set! count (+ count 1))) (defn now [] count) (defn fill [w] (put (World.items w) 0)) (defn call [f] (f)) (sig lend (Fn [(Ref (Array Int))] Unit)) (defn lend [xs] ()) (concurrent (lends lend)) (defn go [xs w pair p] (do ___ 0))
(defn main [] (let [n 0] (go &[1 2 3] &(World.init [1] 2) &(Pair.init (World.init [1] 2) (World.init [1] 2)) (Pointer.to &n))))
```

| Program | Error |
| --- | --- |
| `(Lanes.each 3 (fn [i] (Array.aset! xs i 1)))` | `data race: xs is shared, and written here` |
| `(Lanes.each 3 (fn [i] (print-int @(Array.nth xs i))))` | accepted |
| `(Lanes.each 3 (fn [i] (let [own @xs] (Array.aset! &own i 1))))` | accepted |
| `(Array.each &[0 1 2] (fn [i] (Array.aset! xs @i 1)))` | accepted |
| `(Lanes.each 3 (fn [i] (put xs i)))` | `data race: xs is shared, and written here` |
| `(Lanes.each 3 (fn [i] (print-int (Array.length xs))))` | accepted |
| `(Lanes.each 3 (fn [i] (fill w)))` | `data race: w is shared, and written here` |
| `(Lanes.each 3 (fn [i] (fill (Pair.left pair))))` | `data race: pair is shared, and written here` |
| `(Lanes.each 3 (fn [i] (World.set-total! w 1)))` | `data race: w is shared, and written here` |
| `(Lanes.each 3 (fn [i] (print-int @(World.total w))))` | accepted |
| `(let [f (fn [i] (put xs i))] (Lanes.each 3 (fn [i] (f i))))` | `data race: xs is shared, and written here` |
| `(let [f (fn [i] (put xs i))] (Lanes.each 3 f))` | `data race: xs is shared, and written here` |
| `(let [f (fn [i] (print-int (Array.length xs)))] (Lanes.each 3 f))` | accepted |
| `(Lanes.each 3 (fn [i] (call (fn [] (put xs i)))))` | `data race: xs is shared, and written here` |
| `(Lanes.each 3 (fn [i] (Array.each xs (fn [x] (put xs i)))))` | `data race: xs is shared, and written here` |
| `(Lanes.each 3 (fn [i] (let [own [0 0 0]] (put &own i))))` | accepted |
| `(Lanes.each 3 (fn [i] (let [own [0 0 0] o &own] (call (fn [] (put o i))))))` | accepted |
| `(Lanes.each 3 (fn [i] (set! count i)))` | `data race: count is shared by the whole program, and written here` |
| `(Lanes.each 3 (fn [i] (tick)))` | `data race: count is shared by the whole program, and written here` |
| `(Lanes.each 3 (fn [i] (call tick)))` | `data race: count is shared by the whole program, and written here` |
| `(Lanes.each 3 (fn [i] (print-int (now))))` | accepted |
| `(do (tick) (Lanes.each 3 (fn [i] (print-int (now)))) (tick))` | accepted |
| `(Lanes.each 3 (fn [i] (Pointer.set! table i 1)))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (print-int (Pointer.get table i))))` | accepted |
| `(Lanes.each 3 (fn [i] (Pointer.set! p 0 i)))` | `cannot go to another thread: (Ptr Int)` |
| `(Lanes.each 3 (fn [i] (let [own 0 q (Pointer.to &own)] (Pointer.set! q 0 i))))` | accepted |
| `(Lanes.each 3 (fn [i] (print-int (c-abs i))))` | `not known to be safe on several threads: c-abs` |
| `(Lanes.each 3 (fn [i] (asm "nop")))` | `not known to be safe on several threads: asm` |
| `(Lanes.each 3 (fn [i] (Pointer.call (Fn [] Unit) (Pointer.of tick))))` | `Pointer.of needs an exported function` |
| `(let [fs [tick] c &fs] (Lanes.each 3 (fn [i] (@(Array.nth c 0)))))` | `data race: count is shared by the whole program, and written here` |
| `(let [fs [(fn [] (print-int 1))] c &fs] (Lanes.each 3 (fn [i] ((Array.nth c 0)))))` | accepted |
| `(let [fs [(fn [] (put xs 0))] c &fs] (Lanes.each 3 (fn [i] ((Array.nth c 0)))))` | `data race: xs is shared, and written here` |
| `(let [fs [(fn [] (print-int @(Array.nth xs 0)))] c &fs] (Lanes.each 3 (fn [i] ((Array.nth c 0)))))` | accepted |
| `(Lanes.each 3 (fn [i] (let [f (if (= i 0) (fn [] (put xs 0)) (fn [] ()))] (f))))` | `data race: xs is shared, and written here` |
| `(Lanes.each 3 (fn [i] (let [f (if (= i 0) (fn [] (print-int 0)) (fn [] ()))] (f))))` | accepted |
| `(let [own [1 2 3]] (Lanes.each 3 (fn [i] (Array.aset! &own i 1))))` | `data race: own is shared, and written here` |
| `(let [own [1 2 3]] (Lanes.each 3 (fn [i] (print-int @(Array.nth &own i)))))` | accepted |
| `(let [own [1 2 3] f (fn [i] (Array.aset! &own i 1))] (do (f 0) (Lanes.each 3 f)))` | `data race: own is shared, and written here` |
| `(let [f (if (= (Array.length xs) 0) (fn [i] (put xs i)) (fn [i] ()))] (Lanes.each 3 f))` | `data race: xs is shared, and written here` |
| `(let [f (if (= (Array.length xs) 0) (fn [i] (print-int i)) (fn [i] ()))] (Lanes.each 3 f))` | accepted |
| `(Lanes.each 3 (fn [i] (lend xs)))` | `data race: xs is shared, and written here` |
| `(let [bad (fn [i] (Pointer.get p i)) f (fn [i] (* i 2))] (do (bad 0) (Lanes.each 3 (fn [i] (print-int (f i))))))` | accepted |
| `(let [bad (fn [i] (Pointer.get p i)) f (fn [i] (* i 2))] (do (f 0) (Lanes.each 3 (fn [i] (print-int (bad i))))))` | `cannot go to another thread: (Ptr Int)` |
| `(lend xs)` | accepted |
| `(do (Lanes.map &[tick tick] (fn [f] (let [g @f] (do (g) 1)))) ())` | `data race: count is shared by the whole program, and written here` |
| `(do (Lanes.map &[now now] (fn [f] (let [g @f] (g)))) ())` | accepted |
| `(let [f (fn [] (Array.aset! xs 0 1))] (do (Lanes.map &[f] (fn [h] (let [g @h] (do (g) 1)))) ()))` | `data race: xs is shared, and written here` |
| `(let [f (fn [] (Array.length xs))] (do (Lanes.map &[f] (fn [h] (let [g @h] (g)))) ()))` | accepted |
| `(let [f (fn [] (Array.length xs))] (do (Lanes.map &[f] (fn [h] (let [g @h] (Thread.join (Thread.spawn g))))) ()))` | `cannot go to another thread: (Ref (Array Int))` |
| `(let [n 5 f (fn [] n)] (do (Lanes.map &[f] (fn [h] (let [g @h] (Thread.join (Thread.spawn g))))) ()))` | accepted |
| `(do (Array.each &[tick] (fn [f] (let [g @f] (g)))) (Lanes.each 3 (fn [i] (let [run (fn [g] (g))] (run (fn [] ()))))))` | accepted |
| `(do (Array.each &[tick] (fn [f] (let [g @f] (g)))) (Lanes.each 3 (fn [i] (let [run (fn [g] (g))] (run tick)))))` | `data race: count is shared by the whole program, and written here` |

What a function captured counts for that function, also when others have its type, and when it got it as an argument. Out of an array or a
field it can be any function of its type.

```clojure
(include "std.slarp") (include "threads.slarp") (deftype Box [f (Fn [Int] Int)]) (sig go (Fn [(Ptr Int)] Unit))
(sig share (Fn [(Fn [Int] Int)] Unit)) (sig deeper (Fn [(Fn [Int] Int)] Unit)) (defn deeper [f] (share (fn [i] (+ 1 (f i)))))
(defn share [f] (do (Lanes.map &[1 2] (fn [i] (f @i))) ())) (defn go [p] (let [bad (fn [i] (Pointer.get p i)) fine (fn [i] (* i 2)) box (Box.init (fn [i] (+ i 2))) all [(fn [i] (+ i 3))]] (do (bad 0) (fine 0) (@(Box.f &box) 0) ___)))
(defn main [] (let [n 0] (do (go (Pointer.to &n)) 0)))
```

| Program | Error |
| --- | --- |
| `(share fine)` | accepted |
| `(share bad)` | `cannot go to another thread: (Ptr Int)` |
| `(deeper fine)` | accepted |
| `(deeper bad)` | `cannot go to another thread: (Ptr Int)` |
| `(share @(Box.f &box))` | `cannot go to another thread: (Ptr Int)` |
| `(share @(Array.nth &all 0))` | `cannot go to another thread: (Ptr Int)` |

[An operator](../docs/data-types.md#operators) of a type is a call too, and a field leads to what the struct leads to.

```clojure
(include "std.slarp") (include "threads.slarp") (def count 0) (def table (static Int 8))
(deftype V [xs (Ref (Array Int)) n Int]) (sig same (Fn [V V] V)) (defn same [a b] a) (implement - V same)
(deftype P [x (Ref (Array Int)) y (Ref (Array Int))])
(sig join (Fn [(Ref (Array Int)) (Ref (Array Int))] P)) (defn join [a b] (P.init a b)) (implement swizzle P join) (deftype R [at (Ptr Int) n Int]) (sig first (Fn [R R] R)) (defn first [a b] a) (implement - R first)
(sig loud (Fn [V V] V)) (defn loud [a b] (do (set! count 1) a)) (implement + V loud) (sig fill (Fn [V Int] Int)) (defn fill [a i] (do (Array.aset! (.xs a) i 1) i)) (implement * V fill) (sig go (Fn [V P] Unit)) (defn go [v p] ___)
(defn main [] (do (go (V.init &[1 2 3] 0) (P.init &[1 2 3] &[1 2 3])) 0))
```

| Program | Error |
| --- | --- |
| `(Lanes.each 3 (fn [i] (do (- v v) ())))` | accepted |
| `(Lanes.each 3 (fn [i] (do (+ v v) ())))` | `data race: count is shared by the whole program, and written here` |
| `(do (+ v v) ())` | accepted |
| `(Lanes.each 3 (fn [i] (do (* v i) ())))` | `data race: v is shared, and written here` |
| `(Lanes.each 3 (fn [i] (let [own [0 0 0]] (do (* (V.init &own 0) i) ()))))` | accepted |
| `(Lanes.each 3 (fn [i] (Array.aset! (.xs v) i 1)))` | `data race: v is shared, and written here` |
| `(Lanes.each 3 (fn [i] (print-int @(Array.nth (.xs v) i))))` | accepted |
| `(let [r &v] (Lanes.each 3 (fn [i] (Array.aset! (.xs r) i 1))))` | `data race: r is shared, and written here` |
| `(let [r &v] (Lanes.each 3 (fn [i] (print-int (+ (.n r) @(Array.nth (.xs r) i))))))` | accepted |
| `(Lanes.each 3 (fn [i] (Array.aset! (.xs (- v v)) i 1)))` | `data race: v is shared, and written here` |
| `(Lanes.each 3 (fn [i] (let [own [0 0 0] o (V.init &own 0)] (Array.aset! (.xs (- o o)) i 1))))` | accepted |
| `(Lanes.each 3 (fn [i] (Array.aset! (.x (.yx p)) i 1)))` | `data race: p is shared, and written here` |
| `(Lanes.each 3 (fn [i] (print-int @(Array.nth (.x (.yx p)) i))))` | accepted |
| `(Lanes.each 3 (fn [i] (let [q (R.init table 0)] (Pointer.set! (.at q) i 1))))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (let [q (R.init table 0)] (Pointer.set! (.at (- q q)) i 1))))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (let [q (R.init table 0)] (print-int (Pointer.get (.at (- q q)) i)))))` | accepted |

What a function can reach is known by where a pointer came from: a parameter, a capture, the memory of the program, or the function itself.

```clojure
(include "std.slarp") (include "threads.slarp")
(def room (static Int 8)) (def line (static Byte 8)) (deftype Cell [first Int rest Int]) (deftype Two [a (Array Int) b (Array Int)]) (deftype Node No (Yes [(Array Int) (Array Node)])) (register c-fill (Fn [Int (Ptr Byte)] (Ptr Byte)) "fill") (register c-copy (Fn [(Ptr Int) (Ptr Int)] Int) "copy") (concurrent (writes c-fill c-copy))
(sig go (Fn [(Ref Two)] Int)) (defn main [] (go &(Two.init [1] [2]))) (defn first-of [two] (Two.a two)) (defn some-of [two i] (if (= i 0) (Two.a two) (Two.b two))) (defn there [] room) (defn itself [p] p) (defn cast-it [p] (Pointer.at Byte (Pointer.address p))) (defn hold [p] (Pointer.set! p 0 1)) (defn go [two] (do ___ 0))
```

| Program | Error |
| --- | --- |
| `(Lanes.each 3 (fn [i] (hold (there))))` | `data race: this gives a pointer to memory that others can use` |
| `(Lanes.each 3 (fn [i] (hold (itself room))))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (let [n 0] (hold (itself (Pointer.to &n))))))` | accepted |
| `(Lanes.each 3 (fn [i] (Pointer.set! (Pointer.at Int 4096) 0 1)))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (let [c (Cell.init 0 0)] (Pointer.set! (Pointer.at Byte (Pointer.address (Pointer.to &c))) 0 1u8))))` | accepted |
| `(Lanes.each 3 (fn [i] (let [c (Cell.init 0 0) n (Pointer.address (Pointer.to &c))] (Pointer.set! (Pointer.at Byte n) 0 1u8))))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (Pointer.set! (Pointer.at Byte (Pointer.address room)) 0 1u8)))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (let [new (alloc (Pointer.address (Pointer.add (Pointer.at Int 0) 8)))] (Pointer.set! new 0 1u8))))` | accepted |
| `(Lanes.each 3 (fn [i] (let [new (Pointer.at Int (Pointer.address (alloc (Pointer.address (Pointer.add (Pointer.at Int 0) 8)))))] (Pointer.set! new 0 1))))` | accepted |
| `(Lanes.each 3 (fn [i] (let [old (itself (Pointer.add room 1))] (Pointer.set! old 0 1))))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (let [c (Cell.init 0 0)] (Pointer.set! (cast-it (Pointer.to &c)) 0 1u8))))` | accepted |
| `(Lanes.each 3 (fn [i] (Pointer.set! (cast-it room) 0 1u8)))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (Array.aset! (first-of two) 0 i)))` | `data race: two is shared, and written here` |
| `(Lanes.each 3 (fn [i] (let [own @two] (Array.aset! (first-of &own) 0 i))))` | accepted |
| `(Lanes.each 3 (fn [i] (Array.aset! (some-of two i) 0 i)))` | `data race: two is shared, and written here` |
| `(Lanes.each 3 (fn [i] (let [own @two] (Array.aset! (some-of &own i) 0 i))))` | accepted |
| `(Lanes.each 3 (fn [i] (let [own [0] xs (if (= i 0) &own (Two.a two))] (Array.aset! xs 0 i))))` | `data race: two is shared, and written here` |
| `(Lanes.each 3 (fn [i] (let [own [0] mine [1] xs (if (= i 0) &own &mine)] (Array.aset! xs 0 i))))` | accepted |
| `(Lanes.each 3 (fn [i] (let [c (Cell.init 0 0)] (do (c-fill i (Pointer.at Byte (Pointer.address (Pointer.to &c)))) ()))))` | accepted |
| `(Lanes.each 3 (fn [i] (do (c-fill i line) ())))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (Pointer.store-relaxed! room i)))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (do (Pointer.add-relaxed! room i) ())))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (let [n 0 p (Pointer.to &n)] (while (= (Pointer.get p 0) 0) (do (Pointer.set! p 0 1) (set! p room))))))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (let [n 0 m 1 p (Pointer.to &n)] (while (= (Pointer.get p 0) 0) (do (Pointer.set! p 0 1) (set! p (Pointer.to &m)))))))` | accepted |
| `(Lanes.each 3 (fn [i] (let [p (the (Ptr Int) (Raw.new 1))] (do (Pointer.set! p 0 i) (Raw.free p)))))` | accepted |
| `(Lanes.each 3 (fn [i] (let [p (alloc 8)] (do (Pointer.set! p 0 1u8) (dealloc p)))))` | accepted |
| `(Lanes.each 3 (fn [i] (let [p (the (Ptr (Ptr Int)) (Raw.new 1))] (do (Pointer.set! p 0 room) (Pointer.set! (Pointer.get p 0) 0 i)))))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (let [p (the (Ptr (Ptr Int)) (Raw.new 1))] (do (Pointer.set! p 0 room) (print-int (Pointer.get (Pointer.get p 0) 0))))))` | accepted |
| `(Lanes.each 3 (fn [i] (let [n 0] (do (c-copy (Pointer.to &n) room) ()))))` | accepted |
| `(Lanes.each 3 (fn [i] (let [n 0] (do (c-copy room (Pointer.to &n)) ()))))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (do (Pointer.add-seq! room i) ())))` | `data race: others can use this memory, and it is written here` |
| `(Lanes.each 3 (fn [i] (do (Pointer.load-relaxed room) ())))` | accepted |
| `(Lanes.each 3 (fn [i] (let [n 0] (Pointer.store-relaxed! (Pointer.to &n) i))))` | accepted |

What is split is for the lane that gets it, so nothing else that goes in may lead there. Two fields of one struct are two places.

```clojure
(include "std.slarp") (include "threads.slarp")
(deftype World [xs (Array Int) vs (Array Int)]) (deftype View [r (Ref (Array Int))]) (deftype Tree [kids (Array Tree) vals (Array Int)]) (sig first-kid (Fn [(Ref Tree)] (Ref Tree)))
(defn first-kid [t] (Array.nth (Tree.kids t) 0)) (sig go (Fn [(Ref World) (Ref (Array Int)) (Ref (Array Int)) (Ref Tree)] Int))
(defn put [xs] (Array.aset! xs 0 1)) (defn its-xs [w] (World.xs w)) (defn its-r [v] (View.r v)) (sig both (Fn [(Ref (Array Int)) (Ref (Array Int))] Unit)) (defn both [xs ys] (Lanes.split! xs 1 (fn [part i] (Array.aset! part 0 @(Array.nth ys i))))) (defn go [w xs ys tree] (do ___ 0))
(defn main [] (go &(World.init [1 2] [3 4]) &[1 2] &[3 4] &(Tree.init [(Tree.init [] [1])] [2])))
```

| Program | Error |
| --- | --- |
| `(Lanes.split! xs 1 (fn [part i] (put part)))` | accepted |
| `(Lanes.split! xs 1 (fn [part i] (put xs)))` | `data race: what is split here is used in another way too` |
| `(Lanes.split! xs 1 (fn [part i] (put ys)))` | `data race: ys is shared, and written here` |
| `(Lanes.split! xs 1 (fn [part i] (Array.aset! part 0 @(Array.nth ys i))))` | accepted |
| `(Lanes.split! xs 1 (fn [part i] (Array.aset! part 0 @(Array.nth xs i))))` | `data race: what is split here is used in another way too` |
| `(Lanes.split! (World.xs w) 1 (fn [part i] (Array.aset! part 0 @(Array.nth (World.vs w) i))))` | `data race: what is split here is used in another way too` |
| `(let [vs (World.vs w)] (Lanes.split! (World.xs w) 1 (fn [part i] (Array.aset! part 0 @(Array.nth vs i)))))` | accepted |
| `(let [xs (World.xs w)] (Lanes.split! (World.xs w) 1 (fn [part i] (Array.aset! part 0 @(Array.nth xs i)))))` | `data race: what is split here is used in another way too` |
| `(Lanes.split! (World.xs w) 1 (fn [part i] (Array.aset! part 0 @(Array.nth (World.xs w) i))))` | `data race: what is split here is used in another way too` |
| `(Lanes.split! (World.xs w) 1 (fn [part i] (Array.aset! part 0 (+ @(Array.nth (World.vs w) i) @(Array.nth (World.xs w) i)))))` | `data race: what is split here is used in another way too` |
| `(Lanes.split2! xs ys 1 (fn [a b i] (do (put a) (put b))))` | accepted |
| `(Lanes.split2! xs xs 1 (fn [a b i] (do (put a) (put b))))` | `data race: what is split here is used in another way too` |
| `(Lanes.split2! (World.xs w) (World.vs w) 1 (fn [a b i] (do (put a) (put b))))` | accepted |
| `(both xs ys)` | accepted |
| `(both xs xs)` | `data race: what is split here is used in another way too` |
| `(both (World.xs w) (World.vs w))` | accepted |
| `(both (World.xs w) (World.xs w))` | `data race: what is split here is used in another way too` |
| `(let [f (fn [a b] (both a b))] (f xs ys))` | accepted |
| `(let [f (fn [a b] (both a b))] (f xs xs))` | `data race: what is split here is used in another way too` |
| `(let [part (Array.part xs 0 1)] (Lanes.split! part 1 (fn [own i] (Array.aset! own 0 @(Array.nth part i)))))` | `data race: what is split here is used in another way too` |
| `(let [half (Array.part xs 0 1) rest (Array.part xs 1 1)] (Lanes.split! half 1 (fn [own i] (Array.aset! own 0 @(Array.nth rest i)))))` | `data race: what is split here is used in another way too` |
| `(Lanes.split! xs 1 (fn [part i] (Lanes.split! part 1 (fn [own j] (put own)))))` | accepted |
| `(Lanes.split! xs 1 (fn [part i] (Lanes.split! part 1 (fn [own j] (put part)))))` | `data race: what is split here is used in another way too` |
| `(Lanes.split! xs 1 (fn [part i] (Array.each part (fn [x] (put part)))))` | accepted |
| `(println-show &(Lanes.map xs (fn [x] (+ @x 1))))` | accepted |
| `(println-show &(Lanes.make 3 (fn [i] @(Array.nth xs i))))` | accepted |
| `(println-show &(Lanes.make 3 (fn [i] (do (Array.aset! xs i 0) i))))` | `data race: xs is shared, and written here` |
| `(println-show &(Lanes.sum 2 1 (fn [from to] @(Array.nth xs from)) (fn [a b] (+ a b))))` | accepted |
| `(println-show &(Lanes.sum 2 1 (fn [from to] (do (put xs) 1)) (fn [a b] (+ a b))))` | `data race: xs is shared, and written here` |
| `(Lanes.each 3 (fn [i] (Lanes.split! xs 1 (fn [part j] (put part)))))` | `data race: xs is shared, and written here` |
| `(Lanes.each 3 (fn [i] (let [own [1 2]] (Lanes.split! &own 1 (fn [part j] (put part))))))` | accepted |
| `(let [f (fn [b] (both xs b))] (f xs))` | `data race: what is split here is used in another way too` |
| `(let [f (fn [b] (both xs b))] (f ys))` | accepted |
| `(let [kids (Tree.kids tree)] (Lanes.split! (Tree.vals (first-kid tree)) 1 (fn [part i] (print-int (+ @(Array.nth part 0) (Array.length kids))))))` | `data race: what is split here is used in another way too` |
| `(let [views [(View.init xs) (View.init xs)]] (Lanes.split! &views 1 (fn [part i] (put @(View.r (Array.nth part 0))))))` | `data race: part is shared, and written here` |
| `(let [views [(View.init xs) (View.init xs)]] (Lanes.split! &views 1 (fn [part i] (print-int (Array.length @(View.r (Array.nth part 0)))))))` | accepted |
| `(let [vals (Tree.vals (first-kid tree))] (Lanes.split! (Tree.kids tree) 1 (fn [part i] (print-int (+ (Array.length part) @(Array.nth vals 0))))))` | `data race: what is split here is used in another way too` |
| `(let [t (Tree.init [(Tree.init [] [1])] [2]) vals (Tree.vals (first-kid &t))] (Lanes.split! (Tree.kids &t) 1 (fn [part i] (print-int (+ (Array.length part) @(Array.nth vals 0))))))` | `data race: what is split here is used in another way too` |
| `(let [t (Tree.init [(Tree.init [] [1])] [2]) kids (Tree.kids &t)] (Lanes.split! (Tree.vals (first-kid &t)) 1 (fn [part i] (print-int (+ (Array.length kids) @(Array.nth part 0))))))` | `data race: what is split here is used in another way too` |
| `(let [t (World.init [1] [2]) ys (World.vs &t)] (Lanes.split! (World.xs &t) 1 (fn [part i] (Array.aset! part 0 @(Array.nth ys 0)))))` | accepted |
| `(Lanes.split! &[(World.init [1] [2])] 1 (fn [part i] (put (its-xs (Array.nth part 0)))))` | accepted |
| `(Lanes.split! &[(View.init xs)] 1 (fn [part i] (put @(its-r (Array.nth part 0)))))` | `data race: part is shared, and written here` |
| `(Lanes.split! &[(View.init xs)] 1 (fn [part i] (print-int @(Array.nth @(its-r (Array.nth part 0)) 0))))` | accepted |

A thread lives on, so it gets what is moved to it, and nothing that others can still use.

```clojure
(include "std.slarp") (include "threads.slarp")
(deftype File [fd Int]) (defn close [f] (print-int @(File.fd f))) (implement drop File close) (deftype Sent [fd Int]) (defn end [f] (print-int @(Sent.fd f))) (implement drop Sent end) (concurrent Sent) (deftype Raw-box [p (Ptr Int)]) (deftype Link [word (Ptr Byte)]) (concurrent Link)
(deftype Mine [lock (Lock.Lock Int) xs (Array Int)]) (deftype Noisy [n Int]) (def count 0) (def fixed 5) (register c-take (Fn [(Ref Int)] Unit) "take") (defn at-least [r] (Int.max @r 1)) (def table (static Int 8)) (sig go (Fn [(Ref (Array Int))] Int)) (defn tick [] (set! count (+ count 1))) (defn hush [f] (tick)) (implement drop Noisy hush) (defn go [xs] (do ___ 0))
(defn main [] (go &[1 2 3]))
```

| Program | Error |
| --- | --- |
| `(Thread.join (Thread.spawn (fn [] 1)))` | accepted |
| `(let [own [1 2]] (Thread.join (Thread.spawn (fn [] (Array.length &own)))))` | accepted |
| `(let [own [1 2]] (Thread.join (Thread.spawn (fn [] (do (Array.aset! &own 0 5) (Array.length &own))))))` | accepted |
| `(let [own [1 2] c &own] (Thread.join (Thread.spawn (fn [] (Array.length c)))))` | `cannot go to another thread: (Ref (Array Int))` |
| `(Thread.join (Thread.spawn (fn [] (Array.length xs))))` | `cannot go to another thread: (Ref (Array Int))` |
| `(let [own @xs] (Thread.join (Thread.spawn (fn [] (Array.length &own)))))` | accepted |
| `(let [f (File.init 1)] (Thread.join (Thread.spawn (fn [] @(File.fd &f)))))` | `cannot go to another thread: File` |
| `(let [f (Sent.init 1)] (Thread.join (Thread.spawn (fn [] @(Sent.fd &f)))))` | accepted |
| `(let [f [(File.init 1)]] (Thread.join (Thread.spawn (fn [] (Array.length &f)))))` | `cannot go to another thread: File` |
| `(let [b (Raw-box.init table)] (Thread.join (Thread.spawn (fn [] (Pointer.get @(Raw-box.p &b) 0)))))` | `cannot go to another thread: (Ptr Int)` |
| `(let [b (Link.init "a")] (Thread.join (Thread.spawn (fn [] (do (Link.word &b) 1)))))` | accepted |
| `(let [p table] (Thread.join (Thread.spawn (fn [] (Pointer.get p 0)))))` | `cannot go to another thread: (Ptr Int)` |
| `(Thread.join (Thread.spawn (fn [] (Pointer.get table 0))))` | `data race: table is shared by the whole program, and used here` |
| `(Thread.join (Thread.spawn (fn [] (do (tick) 1))))` | `data race: count is shared by the whole program, and read here` |
| `(Thread.join (Thread.spawn (fn [] count)))` | `data race: count is shared by the whole program, and read here` |
| `(Thread.join (Thread.spawn (fn [] fixed)))` | accepted |
| `(let [own [1 2] f (fn [] (Array.length &own))] (Thread.join (Thread.spawn (fn [] (f)))))` | accepted |
| `(let [f (File.init 1) g (fn [] @(File.fd &f))] (Thread.join (Thread.spawn (fn [] (g)))))` | `cannot go to another thread: File` |
| `(let [own [1 2] c &own f (fn [] (Array.length c))] (Thread.join (Thread.spawn f)))` | `cannot go to another thread: (Ref (Array Int))` |
| `(println-show &(Thread.join (Thread.spawn (fn [] [1 2]))))` | accepted |
| `(Thread.join (Thread.spawn (fn [] (File.init 1))))` | `cannot go to another thread: File` |
| `(Thread.join (Thread.spawn (fn [] table)))` | `cannot go to another thread: (Ptr Int)` |
| `(let [own [1 2] c (Channel.new 2)] (Channel.send! &c own))` | accepted |
| `(let [f (File.init 1) c (Channel.new 2)] (Channel.send! &c f))` | `cannot go to another thread: File` |
| `(let [c (Channel.new 2)] (Channel.send! &c table))` | `cannot go to another thread: (Ptr Int)` |
| `(let [c (Channel.new 2)] (Channel.send! &c (fn [x] (+ x 1))))` | accepted |
| `(let [f (File.init 1) c (Channel.new 2)] (Channel.send! &c (fn [x] (+ x @(File.fd &f)))))` | `cannot go to another thread: File` |
| `(Lock.with! &(Lock.new [1]) (fn [x] (Array.aset! x 0 1)))` | accepted |
| `(Lock.with! &(Lock.new (File.init 1)) (fn [x] (print-int @(File.fd x))))` | `cannot go to another thread: File` |
| `(Shared.with &(Shared.new [1]) (fn [x] (print-int (Array.length x))))` | accepted |
| `(Shared.with &(Shared.new [1]) (fn [x] (Array.aset! x 0 1)))` | `data race: x is shared, and written here` |
| `(Shared.with &(Shared.new [1]) (fn [x] (do (Array.aset! xs 0 1) (print-int (Array.length x)))))` | accepted |
| `(let [n (AtomicInt.new 0)] (Lanes.each 3 (fn [i] (do (AtomicInt.add-relaxed! &n 1) ()))))` | accepted |
| `(let [n (AtomicInt.new 0) c &n] (Lanes.each 3 (fn [i] (do (AtomicInt.add-relaxed! c 1) ()))))` | accepted |
| `(let [lock (Lock.new [1]) c &lock] (Lanes.each 3 (fn [i] (Lock.with! c (fn [x] (Array.aset! x 0 i))))))` | accepted |
| `(let [lock (Lock.new [1]) c &lock] (Lanes.each 3 (fn [i] (Lock.with! c (fn [x] (Array.aset! xs 0 i))))))` | `data race: xs is shared, and written here` |
| `(let [f (File.init 1) c &f] (Lanes.each 3 (fn [i] (print-int @(File.fd c)))))` | `cannot go to another thread: File` |
| `(let [f (Sent.init 1) c &f] (Lanes.each 3 (fn [i] (print-int @(Sent.fd c)))))` | accepted |
| `(Thread.join (Thread.spawn (fn [] (Sent.init 1))))` | accepted |
| `(do (Thread.join (Thread.spawn (fn [] (Raw-box.init (Pointer.null))))) ())` | `cannot go to another thread: (Ptr Int)` |
| `(println-show &(Array.length &(Lanes.map xs (fn [x] (File.init @x)))))` | `cannot go to another thread: File` |
| `(println-show &(Array.length &(Lanes.map xs (fn [x] [@x]))))` | accepted |
| `(Lock.with! &(Lock.new [1]) (fn [x] @(Array.nth x 0)))` | accepted |
| `(let [lock (Lock.new [1])] (println-show (Lock.with! &lock (fn [x] (Array.nth x 0)))))` | `what this fn gives can hold a reference: (Ref Int)` |
| `(Lanes.each 3 (fn [i] (let [f (Noisy.init i)] ())))` | `data race: count is shared by the whole program, and written here` |
| `(Lanes.each 3 (fn [i] (let [f (File.init i)] ())))` | accepted |
| `(Lanes.each 3 (fn [i] (let [f [(Noisy.init i)]] ())))` | `data race: count is shared by the whole program, and written here` |
| `(Lanes.each 3 (fn [i] (let [f (Noisy.init i) g (fn [] @(Noisy.n &f))] (print-int (g)))))` | `data race: count is shared by the whole program, and written here` |
| `(Lanes.each 3 (fn [i] (let [f (File.init i) g (fn [] @(File.fd &f))] (print-int (g)))))` | accepted |
| `(let [lock (Lock.new 1) c &lock] (Lanes.each 3 (fn [i] (let [mine (Mine.init (Lock.share c) [1])] (print-int (Thread.join (Thread.spawn (fn [] (do (Array.aset! (Mine.xs &mine) 0 1) 1)))))))))` | accepted |
| `(let [lock (Lock.new 1) c &lock] (Lanes.each 3 (fn [i] (let [mine (Mine.init (Lock.share c) [1])] (Lock.with! (Mine.lock &mine) (fn [n] ()))))))` | accepted |
| `(do (Pointer.set! (Pointer.to &fixed) 0 1) (Thread.join (Thread.spawn (fn [] fixed))) ())` | `data race: fixed is shared by the whole program, and read here` |
| `(do (at-least &fixed) (Thread.join (Thread.spawn (fn [] fixed))) ())` | accepted |
| `(do (at-least &fixed) (let [n 1] (Pointer.set! (Pointer.to &n) 0 1)) (Thread.join (Thread.spawn (fn [] fixed))) ())` | accepted |
| `(do (c-take &fixed) (Thread.join (Thread.spawn (fn [] fixed))) ())` | `data race: fixed is shared by the whole program, and read here` |
| `(do (c-take &1) (Thread.join (Thread.spawn (fn [] fixed))) ())` | accepted |

The compiler believes what trusted code says of its own functions with `concurrent`, except for the entries, which it checks.

```clojure
(include "std.slarp") (deftype T [n Int]) (def g 0) (def fixed 1) (def room (static Int 4)) (def words (static Int 4)) (concurrent words) (register c-abs (Fn [Int] Int) "labs") (register c-read-it (Fn [(Ptr Int)] Int) "read_it") (defmacro both [a b] `(do %a %b))
(sig run (Fn [(Fn [] Unit)] Unit)) (defn run [f] (f)) (defn tick [] (set! g (+ g 1))) (defn quiet [] ()) (defn main [] 0) (defmodule M (private hidden) (defn hidden [] ()) (defn shown [] ())) ___
```

| Program | Error |
| --- | --- |
| `(concurrent)` | `bad top-level form` |
| `(concurrent 1)` | `expected a name` |
| `(concurrent (tick))` | `expected a name, or (word name ...) with lanes, looks, thread, shows, lends, keeps, holds, writes, entry, interrupt or anywhere` |
| `(concurrent (nope tick))` | `expected a name, or (word name ...) with lanes, looks, thread, shows, lends, keeps, holds, writes, entry, interrupt or anywhere` |
| `(concurrent (lanes))` | `expected a name, or (word name ...) with lanes, looks, thread, shows, lends, keeps, holds, writes, entry, interrupt or anywhere` |
| `(concurrent ())` | `expected a name` |
| `(concurrent nope)` | `unbound symbol: nope` |
| `(concurrent (lanes nope))` | `unbound symbol: nope` |
| `(concurrent tick)` | accepted |
| `(concurrent T)` | accepted |
| `(concurrent c-abs quiet T)` | accepted |
| `(concurrent M.shown)` | accepted |
| `(concurrent (lanes run)) (defn test [] (run (fn [] (quiet))))` | accepted |
| `(concurrent (lanes run)) (defn test [] (run (fn [] (tick))))` | `data race: g is shared by the whole program, and written here` |
| `(concurrent (lanes run) tick) (defn test [] (run (fn [] (tick))))` | accepted |
| `(defn test [] (run (fn [] (tick))))` | accepted |
| `(concurrent (lanes run)) (defn test [] (tick))` | accepted |
| `(concurrent (lanes run)) (defn test [] (run tick))` | `data race: g is shared by the whole program, and written here` |
| `(concurrent (lanes run)) (defn test [] (run quiet))` | accepted |
| `(concurrent (lanes run)) (defn test [] (run (fn [] (do (c-abs 1) ()))))` | `not known to be safe on several threads: c-abs` |
| `(concurrent (lanes run) c-abs) (defn test [] (run (fn [] (do (c-abs 1) ()))))` | accepted |
| `(concurrent (thread run)) (defn test [] (run (fn [] (print-int g)))) (defn change [] (set! g 1)) (export change)` | `data race: g is shared by the whole program, and read here` |
| `(concurrent (thread run)) (defn test [] (run (fn [] (print-int fixed))))` | accepted |
| `(concurrent (thread run)) (defn test [] (run (fn [] (print-int (Pointer.get room 0)))))` | `data race: room is shared by the whole program, and used here` |
| `(concurrent (thread run)) (defn test [] (run (fn [] (print-int (Pointer.get words 0)))))` | accepted |
| `(concurrent (thread run)) (defn test [] (run (fn [] (Pointer.set! words 0 1))))` | `data race: others can use this memory, and it is written here` |
| `(concurrent (entry tick))` | `data race: g is shared by the whole program, and read here` |
| `(concurrent (entry quiet))` | accepted |
| `(concurrent (interrupt quiet))` | accepted |
| `(concurrent (entry quiet)) (defn other [] (tick))` | accepted |
| `(defn say [] (print-int g)) (concurrent (entry say))` | `data race: g is shared by the whole program, and read here` |
| `(defn say [] (print-int g)) (concurrent (entry say)) (defn other [] (tick))` | `data race: g is shared by the whole program, and read here` |
| `(defn say [] (print-int fixed)) (concurrent (entry say))` | accepted |
| `(defn say [] (print-int fixed)) (concurrent (interrupt say))` | `an interrupt cannot wait: c-write` |
| `(defn make [] (do [1] ())) (concurrent (entry make))` | accepted |
| `(defn make [] (do [1] ())) (concurrent (interrupt make))` | `an interrupt cannot wait` |
| `(defn see [] (do (Pointer.load-relaxed words) ())) (concurrent (interrupt see))` | accepted |
| `(defn see [p] (Pointer.set! p 0 1)) (concurrent (entry see))` | accepted |
| `(sig see (Fn [(Ref (Array Int))] Unit)) (defn see [xs] (Array.aset! xs 0 1)) (concurrent (entry see))` | `data race: xs is shared, and written here` |
| `(sig see (Fn [(Ref (Array Int))] Unit)) (defn see [xs] (Array.aset! xs 0 1)) (concurrent (interrupt see))` | `data race: xs is shared, and written here` |
| `(sig put (Fn [(Ref (Array Int))] Unit)) (defn put [xs] (Array.aset! xs 0 1)) (sig see (Fn [Int (Ref (Array Int))] Unit)) (defn see [n xs] (put xs)) (concurrent (entry see))` | `data race: xs is shared, and written here` |
| `(sig see (Fn [(Ref (Array Int))] Unit)) (defn see [xs] (let [own [1]] (Array.aset! &own 0 @(Array.nth xs 0)))) (concurrent (entry see))` | accepted |
| `(sig see (Fn [(Ptr (Array Int))] Unit)) (defn see [p] (Array.aset! (Pointer.ref p) 0 1)) (concurrent (entry see))` | accepted |
| `(sig see (Fn [(Array Int)] Unit)) (defn see [xs] (Array.aset! &xs 0 1)) (concurrent (entry see))` | accepted |
| `(sig see (Fn [(Ref (Array Int))] Unit)) (defn see [xs] (Array.aset! xs 0 1)) (export see "see")` | accepted |
| `(deftype View [xs (Ref (Array Int))]) (sig see (Fn [View] Unit)) (defn see [v] (Array.aset! @(View.xs &v) 0 1)) (concurrent (entry see))` | `data race: v is shared, and written here` |
| `(sig see (Fn [(Ref (Array Int))] Unit)) (defn see [xs] (print-int (Array.length xs))) (concurrent (entry see))` | accepted |
| `(defn see [] (run (fn [] (quiet)))) (concurrent (interrupt see) (lanes run))` | `an interrupt cannot wait: run` |
| `(defn see [] (do (c-abs 1) ())) (concurrent (interrupt see) c-abs)` | `an interrupt cannot wait: c-abs` |
| `(defn see [] (do (c-abs 1) ())) (concurrent (interrupt see) (anywhere c-abs))` | accepted |
| `(sig see (Fn [(Array Int)] Unit)) (defn see [xs] ()) (concurrent (interrupt see))` | `an interrupt cannot wait` |
| `(sig see (Fn [T] Unit)) (defn see [t] ()) (concurrent (interrupt see))` | accepted |
| `(sig see (Fn [(Ref (Array Int))] Unit)) (defn see [xs] ()) (concurrent (interrupt see))` | accepted |
| `(sig see (Fn [(Ptr (Array Int))] Unit)) (defn see [p] (let [xs (Pointer.take p 0)] ())) (concurrent (interrupt see))` | `an interrupt cannot wait` |
| `(sig see (Fn [(Ptr (Array Int))] Unit)) (defn see [p] (Pointer.put! p 0 [1 2])) (concurrent (interrupt see))` | `an interrupt cannot wait` |
| `(sig see (Fn [(Ptr (Array Int))] Unit)) (defn see [p] (quiet)) (concurrent (interrupt see))` | accepted |
| `(sig take (Fn [(Array Int)] Unit)) (defn take [xs] ()) (sig see (Fn [(Ptr (Array Int))] Unit)) (defn see [p] (take (Pointer.take p 0))) (concurrent (interrupt see) (anywhere take))` | `an interrupt cannot wait` |
| `(sig take (Fn [T] Unit)) (defn take [xs] ()) (sig see (Fn [(Ptr T)] Unit)) (defn see [p] (take (Pointer.take p 0))) (concurrent (interrupt see) (anywhere take))` | accepted |
| `(deftype Held [n Int]) (defn off [h] ()) (implement drop Held off) (concurrent Held) (sig see (Fn [(Ptr Held)] Unit)) (defn see [p] (let [h (Pointer.take p 0)] ())) (concurrent (interrupt see))` | `an interrupt cannot wait` |
| `(deftype Held [n Int]) (defn off [h] ()) (implement drop Held off) (sig see (Fn [(Ptr Held)] Unit)) (defn see [p] (let [h (Pointer.take p 0)] ())) (concurrent (interrupt see))` | accepted |

Memory that is only an address has no owner. With `Pointer.take` and `Pointer.put!` a value gets one or gives it up, `Pointer.ref` lends what is there, and `Array.part` lends a part of an array.

```clojure
(include "std.slarp")
(deftype Cell [n Int]) (deftype Box [xs (Array Int)]) (def room (static Int 8)) (defn main [] 0) ___
```

| Program | Error |
| --- | --- |
| `(defn f [xs] @(Array.nth (Array.part xs 1 2) 0))` | accepted |
| `(defn f [] (let [xs [1 2 3]] (Array.length (Array.part &xs 1 2))))` | accepted |
| `(defn f [] (Array.part 1 2 3))` | `expected a reference, got Int` |
| `(defn f [xs] (Array.length (Array.part xs 1 "a")))` | `expected Int, got (Ptr Byte)` |
| `(defn f [xs] (Array.length (Array.part xs 1)))` | `wrong number of arguments: Array.part` |
| `(sig f (Fn [(Ref (Array Int))] Int)) (defn f [xs] (Array.length (Array.part xs 0 1)))` | accepted |
| `(sig f (Fn [(Ref (Array Int))] (Ref (Array Int)))) (defn f [xs] (Array.part xs 0 1))` | `reference outlives the value it borrows` |
| `(sig f (Fn [(Ref (Array Int))] (Ref (Array Int)))) (defn f [xs] xs)` | accepted |
| `(sig f (Fn [(Ref (Array Int))] (Ref Int))) (defn f [xs] (Array.nth (Array.part xs 0 1) 0))` | `reference outlives the value it borrows` |
| `(defn f [] (let [xs [1 2 3] part (Array.part &xs 1 2) ys xs] (Array.length part)))` | `still borrowed: xs` |
| `(defn f [] (let [xs [1 2 3] part (Array.part &xs 1 2)] (Array.length part)))` | accepted |
| `(sig f (Fn [(Ref (Array Int))] (Array Int))) (defn f [xs] @(Array.part xs 0 1))` | accepted |
| `(defn f [] @(Pointer.ref room))` | accepted |
| `(defn f [] (Pointer.ref 1))` | `expected a pointer, got Int` |
| `(defn f [] @(Pointer.ref room room))` | `wrong number of arguments: Pointer.ref` |
| `(defn f [] (let [xs [1]] (Array.length (Pointer.ref (Pointer.to &xs)))))` | accepted |
| `(defn f [] (Pointer.take room 0))` | accepted |
| `(defn f [] (Pointer.take &1 0))` | `expected a pointer, got (Ref Int)` |
| `(defn f [] (Pointer.take room "a"))` | `expected Int, got (Ptr Byte)` |
| `(sig f (Fn [(Ptr (Array Int))] (Array Int))) (defn f [p] (Pointer.take p 0))` | accepted |
| `(sig f (Fn [(Ptr (Array Int))] (Array Int))) (defn f [p] (Pointer.get p 0))` | `needs an owner, cannot be used here: (Array Int)` |
| `(sig f (Fn [(Ptr (Array Int)) (Array Int)] Unit)) (defn f [p xs] (Pointer.put! p 0 xs))` | accepted |
| `(sig f (Fn [(Ptr (Array Int)) (Array Int)] Int)) (defn f [p xs] (do (Pointer.put! p 0 xs) (Array.length &xs)))` | `used after move: xs` |
| `(sig f (Fn [(Ptr (Array Int)) (Array Int)] Unit)) (defn f [p xs] (Pointer.set! p 0 xs))` | `needs an owner, cannot be used here: (Array Int)` |
| `(sig f (Fn [(Ptr Int)] Unit)) (defn f [p] (Pointer.put! p 0 "a"))` | `expected Int, got (Ptr Byte)` |
| `(sig f (Fn [(Ptr a) a] Unit)) (defn f [p x] (Pointer.put! p 0 x)) (defn g [p] (f p [1]))` | accepted |
| `(deftype View [r (Ref Int)]) (sig f (Fn [(Ptr View)] Int)) (defn f [p] (let [v (Pointer.take p 0)] @@(View.r &v)))` | `holds a reference, cannot be used here: View` |
| `(deftype View [r (Ref Int)]) (sig f (Fn [(Ptr View) (Ref Int)] Unit)) (defn f [p r] (Pointer.put! p 0 (View.init r)))` | `holds a reference, cannot be used here: View` |
| `(deftype View [r (Ref Int)]) (sig f (Fn [(Ptr View)] Int)) (defn f [p] @@(View.r (Pointer.ref p)))` | accepted |

What a function of trusted code lends to an fn stays there, also in a program without threads.

```clojure
(include "std.slarp")
(deftype Box [p (Ptr Int)]) (def place (static Int 1)) (sig with (Fn [(Ref Box) (Fn [(Ref Int)] b)] b)) (defn with [box f] (f (Pointer.ref @(Box.p box))))
(concurrent Box (lends with)) (sig go (Fn [(Ref Box)] Int)) (defn main [] (go &(Box.init place))) (defn go [box] (do ___ 0))
```

| Program | Error |
| --- | --- |
| `(println-show (with box (fn [x] (+ @x 1))))` | accepted |
| `(println-show (with box (fn [x] x)))` | `what this fn gives can hold a reference: (Ref Int)` |
| `(println-show ((with box (fn [x] (fn [] (+ @x 1))))))` | `what this fn gives can hold a reference: (Fn [] Int)` |
| `(println-show ((with box (fn [x] (let [n @x] (fn [] (+ n 1)))))))` | `what this fn gives can hold a reference: (Fn [] Int)` |
| `(println-show &(with box (fn [x] (Maybe.Just @x))))` | accepted |
| `(println-show (with box (fn [x] (do (Pointer.set! (Pointer.to x) 0 5) @x))))` | accepted |

What puts a value away keeps it longer than anybody knows, so a function can only stay there if it captured no reference. A drop function is called where the value ends, and
others can be in what the value refers to. And of a function that is only known by its type, every function of that type counts.

```clojure
(include "std.slarp") (include "threads.slarp")
(defmodule Keep (concurrent Keep look (holds new) (lends with)) (deftype (Keep a) [place (Ptr a)])
  (sig new (Fn [a] (Keep a))) (defn new [x] (let [p (Raw.new 1)] (do (Pointer.put! p 0 x) (Keep.init p)))) (sig look (Fn [(Ref (Keep a))] Int)) (defn look [k] 1)
  (sig with (Fn [(Ref (Keep a)) (Fn [(Ref a)] b)] b)) (defn with [k f] (f (Pointer.ref @(Keep.place k)))))
(deftype Guard [r (Ref (Array Int))]) (defn bump [g] (Array.aset! @(Guard.r g) 0 1)) (implement drop Guard bump) (deftype Job [f (Fn [] Unit)]) (deftype Each [f (Fn [(Ref Int)] Unit)]) (defn call [f] (f)) (sig run (Fn [(Ref (Fn [] Int))] Int)) (defn run [f] (f)) (sig both (Fn [(Ref (Array Int)) (Ref (Array Int))] Unit)) (defn both [xs ys] (Lanes.split! xs 1 (fn [part i] (Array.aset! part 0 (Array.length ys))))) (defn with-it [k f] (Keep.with k f)) (sig each-of (Fn [(Ref (Array (Fn [(Fn [(Ref (Array Int)) (Ref (Array Int))] Unit)] Unit)))] Unit)) (defn each-of [fs] (Array.each fs (fn [f] (let [g @f] (g both))))) (sig go (Fn [(Ref (Array Int)) (Ref (Shared.Shared (Array Int)))] Int)) (defn main [] (go &[1 2 3] &(Shared.new [1]))) (defn go [xs s] (do ___ 0))
```

| Program | Error |
| --- | --- |
| `(let [own [1] k (Keep.new (fn [] (Array.length &own)))] ())` | accepted |
| `(let [own [1] r &own k (Keep.new (fn [] (Array.length r)))] ())` | `a function that captured a reference cannot stay here: (Ref (Array Int))` |
| `(let [k (Keep.new (fn [] (Array.length xs)))] ())` | `a function that captured a reference cannot stay here: (Ref (Array Int))` |
| `(let [k (Keep.new [(fn [] (Array.length xs))])] ())` | `a function that captured a reference cannot stay here: (Ref (Array Int))` |
| `(let [n (call (fn [] (Array.length xs))) k (Keep.new [(fn [] 5)])] ())` | accepted |
| `(let [n (call (fn [] (Array.length xs))) k (Keep.new (fn [] n))] ())` | accepted |
| `(let [p (the (Ptr Int) (Raw.new 1)) k (Keep.new (fn [] (Pointer.get p 0)))] ())` | accepted |
| `(let [p (Array.unsafe-raw xs) k (Keep.new (fn [] (Pointer.get p 0)))] ())` | accepted |
| `(Lanes.each 3 (fn [i] (let [g (Guard.init xs)] ())))` | `data race: g is shared, and written here` |
| `(Lanes.each 3 (fn [i] (let [own [i] g (Guard.init &own)] ())))` | accepted |
| `(Lanes.each 3 (fn [i] (let [own [i] g (Guard.init xs) h (Guard.init &own)] ())))` | `data race: g is shared, and written here` |
| `(let [g (Guard.init xs)] ())` | accepted |
| `(Lanes.each 3 (fn [i] (let [g (Guard.init xs) f (fn [] (let [h &g] 1))] ())))` | `data race: g is shared, and written here` |
| `(Lanes.each 3 (fn [i] (let [own [i] g (Guard.init &own) f (fn [] (let [h &g] 1))] ())))` | accepted |
| `(Lanes.each 3 (fn [i] (let [gs [(Guard.init xs)]] (set! gs []))))` | `data race: g is shared, and written here` |
| `(Lanes.each 3 (fn [i] (let [own [i] gs [(Guard.init &own)]] (set! gs []))))` | accepted |
| `(Shared.with s (fn [x] (let [g (Guard.init x)] ())))` | `data race: g is shared, and written here` |
| `(Shared.with s (fn [x] (let [own @x g (Guard.init &own)] ())))` | accepted |
| `(Shared.with s (fn [x] (let [f (if (= (Array.length x) 0) (fn [g] ()) (fn [g] (g x)))] (f (fn [y] (Array.aset! y 0 4))))))` | `data race: x is shared, and written here` |
| `(Shared.with s (fn [x] (let [f (if (= (Array.length x) 0) (fn [g] ()) (fn [g] (g xs)))] (f (fn [y] (Array.aset! y 0 4))))))` | accepted |
| `(let [ys xs f (if (= (Array.length xs) 0) (fn [g] ()) (fn [g] (g xs ys)))] (f both))` | `data race: what is split here is used in another way too` |
| `(let [own [1] ys &own f (if (= (Array.length xs) 0) (fn [g] ()) (fn [g] (g xs ys)))] (f both))` | accepted |
| `(let [ys xs] (do (each-of &[(fn [g] ())]) (each-of &[(fn [g] (g xs ys))])))` | `data race: what is split here is used in another way too` |
| `(let [own [1] ys &own] (do (each-of &[(fn [g] ())]) (each-of &[(fn [g] (g xs ys))])))` | accepted |
| `(let [own [1] f (Shared.new (fn [] (do (Array.aset! &own 0 1) 1)))] (println-show (Shared.with &f run)))` | `data race: own is shared, and written here` |
| `(let [own [1] f (Shared.new (fn [] (Array.length &own)))] (println-show (Shared.with &f run)))` | accepted |
| `(let [own [1] job (Job.init (fn [] (Array.aset! &own 0 1))) r &job] (Lanes.each 3 (fn [i] (let [f (Job.f r)] (f)))))` | `data race: own is shared, and written here` |
| `(let [job (Each.init (fn [y] (Array.aset! xs 0 1))) r &job] (Lanes.each 3 (fn [i] (let [k (Keep.new 1)] (Keep.with &k @(Each.f r))))))` | `data race: xs is shared, and written here` |
| `(let [job (Each.init (fn [y] ())) r &job] (Lanes.each 3 (fn [i] (let [k (Keep.new 1)] (Keep.with &k @(Each.f r))))))` | accepted |
| `(let [own [1] job (Job.init (fn [] (Array.aset! &own 0 1)))] (let [f (Job.f &job)] (f)))` | accepted |
| `(Lanes.each 3 (fn [i] (let [own [i] job (Job.init (fn [] (Array.aset! &own 0 1))) f (Job.f &job)] (f))))` | accepted |
| `(let [c (Channel.new 2) mine (Channel.share &c) own [1]] (do (Channel.send! &c (fn [] (do (Array.aset! &own 0 1) 1))) (println-show (Thread.join (Thread.spawn (fn [] (match (Channel.receive! &mine) (Maybe.Just job) (job) (Maybe.Nothing) 0)))))))` | accepted |
| `(let [c (Channel.new 8) m &c own [1]] (do (Channel.send! m (fn [] (Array.aset! &own 0 1))) (Lanes.each 3 (fn [i] (match (Channel.poll! m) (Maybe.Just job) (job) (Maybe.Nothing) ())))))` | accepted |
| `(let [k (Keep.new [1 2]) r &k] (Keep.with r (fn [x] (Lanes.split! x 1 (fn [part i] (Array.aset! part 0 (Keep.look r)))))))` | `data race: what is split here is used in another way too` |
| `(let [k (Keep.new [1 2]) r &k] (Keep.with r (fn [x] (let [n (Keep.look r)] (Lanes.split! x 1 (fn [part i] (Array.aset! part 0 n)))))))` | accepted |
| `(let [k (Keep.new [1 2]) r &k other (Keep.new 1) q &other] (Keep.with r (fn [x] (Lanes.split! x 1 (fn [part i] (Array.aset! part 0 (Keep.look q)))))))` | accepted |
| `(let [k (Keep.new [1 2]) r &k] (with-it r (fn [x] (Lanes.split! x 1 (fn [part i] (Array.aset! part 0 (Keep.look r)))))))` | `data race: what is split here is used in another way too` |
| `(let [k (Keep.new [1 2]) r &k other (Keep.new 1) q &other] (with-it r (fn [x] (Lanes.split! x 1 (fn [part i] (Array.aset! part 0 (Keep.look q)))))))` | accepted |

The type of a function says where its result can point, and the callers count on that. A thread cannot make a pointer of a number, as nobody knows who else is there.

```clojure
(include "std.slarp") (include "threads.slarp")
(deftype Count [n Int]) (deftype Open [p (Ptr Int)]) (deftype Way (To [(Ptr Int)]) Nowhere) (def place (static Int 1)) (concurrent Open Way place) (defn main [] 0) ___
```

| Program | Error |
| --- | --- |
| `(sig f (Fn [(Ref (Array Int))] (Ref Count))) (defn f [xs] (Pointer.ref (Pointer.at Count (Pointer.address (Array.unsafe-raw xs)))))` | `the type of this function hides that the result points into xs` |
| `(sig f (Fn [(Ref (Array Int))] (Ref Int))) (defn f [xs] (Pointer.ref (Array.unsafe-raw xs)))` | accepted |
| `(sig f (Fn [(Ref (Array Int))] (Ptr Count))) (defn f [xs] (Pointer.at Count (Pointer.address (Array.unsafe-raw xs))))` | accepted |
| `(sig f (Fn [(Ref (Array Int)) (Ref Count)] (Ref Count))) (defn f [xs c] c)` | accepted |
| `(sig f (Fn [(Ref (Array Int)) (Ref Count)] (Ref Count))) (defn f [xs c] (if (= (Array.length xs) 0) c (Pointer.ref (Pointer.at Count (Pointer.address (Array.unsafe-raw xs))))))` | `the type of this function hides that the result points into xs` |
| `(sig f (Fn [(Ref (Array Int))] (Ref Count))) (defn f [xs] (Pointer.ref (Pointer.at Count (Pointer.address (Array.unsafe-raw xs))))) (concurrent f)` | accepted |
| `(sig f (Fn [(Ref (Array Int))] Int)) (defn f [xs] (Pointer.address (Array.unsafe-raw xs)))` | accepted |
| `(defn at-of [xs] (Pointer.address (Array.unsafe-raw xs))) (sig f (Fn [(Ref (Array Int))] Unit)) (defn f [xs] (Lanes.each 3 (fn [i] (Pointer.set! (Pointer.at Int (at-of xs)) i 1))))` | `data race: others can use this memory, and it is written here` |
| `(defn f [] (let [own [1] g (the (Fn [] (Ref Count)) (fn [] (Pointer.ref (Pointer.at Count (Pointer.address (Array.unsafe-raw &own))))))] (print-int @(Count.n (g)))))` | `the type of this function hides that the result points into own` |
| `(defn f [] (Pointer.get (Pointer.at Int 4096) 0)) (concurrent (entry f))` | `not known to be safe on several threads: Pointer.at` |
| `(defn f [] (Pointer.get (Pointer.at Int 4096) 0)) (concurrent (interrupt f))` | `not known to be safe on several threads: Pointer.at` |
| `(defn f [] (Pointer.get (Pointer.at Int 4096) 0))` | accepted |
| `(defn f [] (Lanes.each 3 (fn [i] (print-int (Pointer.get (Pointer.at Int 4096) i)))))` | accepted |
| `(defn f [] (Pointer.null? (Pointer.at Int 0))) (concurrent (entry f))` | accepted |
| `(sig f (Fn [(Ptr Byte)] Int)) (defn f [p] (Pointer.get (Pointer.at Int (Pointer.address p)) 0)) (concurrent (entry f))` | accepted |
| `(sig mine (Fn [(Ref (Channel.Channel Int))] (Channel.Channel Int))) (defn mine [c] (Channel.share c)) (sig f (Fn [(Ref (Channel.Channel Int))] Unit)) (defn f [c] (Lanes.each 3 (fn [i] (let [d (mine c)] ()))))` | accepted |
| `(sig copy (Fn [(Ref Open)] Open)) (defn copy [o] @o) (sig f (Fn [(Ref Open)] Unit)) (defn f [o] (Lanes.each 3 (fn [i] (let [q (copy o)] ()))))` | accepted |
| `(sig copy (Fn [(Ref Open)] Open)) (defn copy [o] @o) (sig f (Fn [(Ref Open)] Unit)) (defn f [o] (Lanes.each 3 (fn [i] (let [q (copy o)] (Pointer.set! @(Open.p &q) 0 1)))))` | `data race: others can use this memory, and it is written here` |
| `(sig copy (Fn [(Ref Open)] (Ptr Int))) (defn copy [o] @(Open.p o)) (sig f (Fn [(Ref Open)] Unit)) (defn f [o] (Lanes.each 3 (fn [i] (let [q (copy o)] ()))))` | `data race: this gives a pointer to memory that others can use` |
| `(sig get (Fn [] Open)) (defn get [] (Open.init place)) (defn f [] (Lanes.each 3 (fn [i] (let [q (get)] (Pointer.set! @(Open.p &q) 0 1)))))` | `data race: others can use this memory, and it is written here` |
| `(sig get (Fn [] Open)) (defn get [] (Open.init place)) (defn f [] (Lanes.each 3 (fn [i] (let [q (get)] ()))))` | accepted |
| `(sig get (Fn [] Way)) (defn get [] (Way.To place)) (defn f [] (Lanes.each 3 (fn [i] (match (get) (Way.To p) (Pointer.set! p 0 1) (Way.Nowhere) ()))))` | `data race: others can use this memory, and it is written here` |
| `(sig get (Fn [] Way)) (defn get [] (Way.To place)) (defn f [] (Lanes.each 3 (fn [i] (let [q (get)] (match-ref &q (Way.To p) (Pointer.set! @p 0 1) (Way.Nowhere) ())))))` | `data race: others can use this memory, and it is written here` |
| `(sig get (Fn [] Way)) (defn get [] (Way.To place)) (defn f [] (Lanes.each 3 (fn [i] (match (get) (Way.To p) () (Way.Nowhere) ()))))` | accepted |
| `(defn f [] (Lanes.each 3 (fn [i] (do (Pointer.add-relaxed! place i) ()))))` | accepted |
| `(defn f [] (Lanes.each 3 (fn [i] (Pointer.store-release! (Pointer.add place 0) i))))` | accepted |
| `(defn f [] (do (Pointer.swap-acquire! place 1) ())) (concurrent (interrupt f))` | accepted |
| `(defn f [] (Lanes.each 3 (fn [i] (Pointer.set! place 0 i))))` | `data race: others can use this memory, and it is written here` |
| `(sig put (Fn [(Ptr Int) Int] Unit)) (defn put [p i] (Pointer.store-release! p i)) (defn f [] (Lanes.each 3 (fn [i] (put place i))))` | `data race: others can use this memory, and it is written here` |
| `(def other (static Int 1)) (defn f [] (Lanes.each 3 (fn [i] (Pointer.store-release! other i))))` | `data race: others can use this memory, and it is written here` |
| `(def other (static Int 1)) (sig f (Fn [Bool] Unit)) (defn f [b] (Lanes.each 3 (fn [i] (Pointer.store-release! (if b place other) i))))` | `data race: others can use this memory, and it is written here` |
| `(sig f (Fn [] (Ptr Int))) (defn f [] place) (defn g [] (Lanes.each 3 (fn [i] (let [p (f)] ()))))` | `data race: this gives a pointer to memory that others can use` |

The message says where it is written, and what the lane got it from.

```clojure
(include "std.slarp") (include "threads.slarp")
(defn smooth [xs i]
  (Array.aset! xs i 0))
(defn main []
  (let [heights [1 2 3] all &heights]
    (do (Lanes.each 3 (fn [i] (smooth all i)))
        0)))
```

```text
x.slarp:3: error: data race: all is shared, and written here
  in: (Array.aset! xs i 0)
  all was captured by the fn at x.slarp:6
  threads begin at x.slarp:6: (Lanes.each 3 (fn [i] (smooth all i))), in main
  fix: Lanes.split! gives each lane a part of its own, and Lanes.sum a total. What all of them change goes in a Lock or an AtomicInt
slarp: there may be errors in more functions than these
```

In a split, it names both.

```clojure
(include "std.slarp") (include "threads.slarp")
(deftype World [xs (Array Int) speeds (Array Int)])
(defn main []
  (let [world (World.init [1 2] [3 4]) w &world]
    (do (Lanes.split! (World.xs w) 1 (fn [part i]
          (Array.aset! part 0 @(Array.nth (World.speeds w) i))))
        0)))
```

```text
x.slarp:5: error: data race: what is split here is used in another way too
  in: (Lanes.split! (World.xs w) 1 (fn [part ...] (Array.aset! ...)))
  split: (World.xs w)
  captured by the fn: w
  fix: let the fn use only the part that it gets. Of a struct, take the field that it reads out before: (let [ys (Name.ys &x)] ...)
```

A thread cannot have what it only borrows.

```clojure
(include "std.slarp") (include "threads.slarp")
(defn main []
  (let [xs [1 2 3] all &xs]
    (Thread.join (Thread.spawn (fn [] (Array.length all))))))
```

```text
x.slarp:4: error: cannot go to another thread: (Ref (Array Int))
  in: (Thread.spawn (fn [] (Array.length all)))
  it is in all, which the fn captured
  what it refers to can end before that thread does
  fix: move the value itself, or a copy: @. Or use lanes, that end before it
```

```clojure
(include "std.slarp") (include "threads.slarp")
(def count 0)
(defn add [] (set! count (+ count 1)))
(defn main []
  (let [thread (Thread.spawn (fn [] (do (add) 1)))]
    (do (add)
        (Thread.join thread))))
```

```text
x.slarp:3: error: data race: count is shared by the whole program, and read here
  in: (+ count 1)
  set at x.slarp:3
  threads begin at x.slarp:5: (Thread.spawn (fn [] (do (add) 1))), in main
  fix: read it before, and let the fn capture what it was. Or make it an AtomicInt
slarp: there may be errors in more functions than these
```

```clojure
(include "std.slarp") (include "threads.slarp")
(defmodule File
  (deftype File [fd Int])
  (defn close [f] ())
  (implement drop File close))
(defn main []
  (let [f (File.File.init 3)]
    (Thread.join (Thread.spawn (fn [] @(File.File.fd &f))))))
```

```text
x.slarp:8: error: cannot go to another thread: File.File
  in: (Thread.spawn (fn [] @(File.File.fd &f)))
  it is in f, which the fn captured
  it has a drop function, and that can count on being on one thread
  fix: say (concurrent File.File), if it does not
```

What a lock lends has to stay there.

```clojure
(include "std.slarp") (include "threads.slarp")
(defn main []
  (let [lock (Lock.new [1 2 3])]
    @(Lock.with! &lock (fn [xs] (Array.nth xs 0)))))
```

```text
x.slarp:4: error: what this fn gives can hold a reference: (Ref Int)
  in: (Lock.with! &lock (fn [xs] (Array.nth xs 0)))
  Lock.with! lends the fn something, and that has to stay there
  fix: give a copy: @
```

An interrupt comes in the middle of anything, also of a lock that someone has.

```clojure
(include "std.slarp") (include "threads.slarp")
(def ticks (static Int 1))
(concurrent ticks (interrupt tick))
(defn log [] (println "tick"))
(defn tick [] (do (Pointer.add-relaxed! ticks 1) (log)))
(defn main [] 0)
```

```text
x.slarp:4: error: an interrupt cannot wait: c-write
  in: (println "tick")
  at std/core.slarp:58: (c-write fd (Pointer.add ...) (- ...)), in write-bytes
  an interrupt can call tick, as it says itself
  fix: put what is to be done in a Ring or an AtomicInt, and do it elsewhere
```

The compiler does not know a function of C, or what an instruction does.

```clojure
(include "std.slarp") (include "threads.slarp")
(register c-rand (Fn [] Int) "rand")
(defn roll [] (c-rand))
(defn main []
  (do (Lanes.each 3 (fn [i] (do (roll) ())))
      0))
```

```text
x.slarp:3: error: not known to be safe on several threads: c-rand
  in: (c-rand)
  it is a C function, which nobody can look into
  threads begin at x.slarp:5: (Lanes.each 3 (fn [i] (do (roll) ()))), in main
  fix: say (concurrent c-rand), if what it does can happen on several threads at once
slarp: there may be errors in more functions than these
```

An allocator of your own has to say that lanes can share it.

```clojure
(include "core.slarp") (include "macros.slarp") (include "threads.slarp")
(def heap (static Byte 100000)) (def used 0)
(defn alloc [size] (do (set! used (+ used (+ size 16))) (Pointer.add heap (- used size))))
(sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(defn main []
  (do (Lanes.each 3 (fn [i] ()))
      0))
```

```text
x.slarp:6: error: not known to be safe on several threads: alloc
  in: (Lanes.each 3 (fn [i] ()))
  arrays and closures ask it for memory, on every thread
  fix: say (concurrent alloc), if several threads can call it at once
```

Safe code cannot say that something is fine.

```clojure
(include "std.slarp")
(include-safe "plugin.slarp")
(defn main [] 0)
; plugin.slarp
(defn f [] 1)
(concurrent f)
```

```text
plugin.slarp:2: error: not allowed in safe code: concurrent
```

It can use lanes and threads, and is checked like all other code.

```clojure
(include "std.slarp") (include "threads.slarp")
(include-safe "plugin.slarp")
(defn main [] 0)
; plugin.slarp
(defn f [xs] (Lanes.each (Array.length xs) (fn [i] (Array.aset! xs i 0))))
```

```text
plugin.slarp:1: error: data race: xs is shared, and written here
```

```clojure
(include "std.slarp") (include "threads.slarp")
(include-safe "plugin.slarp")
(defn main [] 0)
; plugin.slarp
(defn f [xs] (Lanes.split! xs 1 (fn [part i] (Array.aset! part 0 i))))
```

C can call an entry on two threads at once, and give both the same.

```clojure
(include "std.slarp")
(sig work (Fn [(Ref (Array Int))] Int))
(defn work [cell]
  (do (Array.aset! cell 0 (+ @(Array.nth cell 0) 1)) 0))
(export work "race_work")
(concurrent (entry work))
(defn main [] 0)
```

```text
x.slarp:4: error: data race: cell is shared, and written here
  in: (Array.aset! cell 0 (+ @(Array.nth cell 0) 1))
  whoever calls this can have given cell to another thread too
  any thread can call work, as it says itself
  fix: let it take a raw pointer, if each call gets another one. Or keep what they share in a Lock or an AtomicInt
```

## Macros

```clojure
(defmacro m [a b] a)
___
```

| Program | Error |
| --- | --- |
| `(defn main [] (m 1))` | `wrong number of arguments: m` |
| `(defn main [] (m 1 2 3))` | `wrong number of arguments: m` |

```clojure
(defmacro m [a :rest more] a)
___
```

| Program | Error |
| --- | --- |
| `(defn main [] (m))` | `wrong number of arguments: m` |
| `(defn main [] (+ (m 1) (m 1 2 3)))` | accepted |

```clojure
(defndynamic f [a] a) (defmacro m [] (f 1 2))
(defn main [] (m))
```

```text
x.slarp:1: error: wrong number of arguments: f, in macro m from x.slarp:2
```

```clojure
(defmacro m [x] (car x))
(defn main []
  (m 1))
```

```text
x.slarp:1: error: bad argument in macro: car, in macro m from x.slarp:3
```

```clojure
(defmacro m [x] (car x))
(defn main [] (m (1)))
```

```clojure
(defmacro m [x] (car x))
(defn main [] (m ()))
```

```text
x.slarp:1: error: bad argument in macro: car, in macro m from x.slarp:2
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmacro m [x] (cdr x)) (defn main [] (m []))` | `bad argument in macro: cdr, in macro m from x.slarp:1` |
| `(defmacro m [x] (nth x 2)) (defn main [] (m [1 2]))` | `bad argument in macro: nth, in macro m from x.slarp:1` |
| `(defmacro m [x] (nth x -1)) (defn main [] (m [1 2]))` | `bad argument in macro: nth, in macro m from x.slarp:1` |
| `(defmacro m [x] (+ x 1)) (defn main [] (m y))` | `bad argument in macro: +, in macro m from x.slarp:1` |
| `(defmacro m [x] (/ 1 x)) (defn main [] (m 0))` | `bad argument in macro: /, in macro m from x.slarp:1` |
| `(defmacro m [x] (mod 1 x)) (defn main [] (m 0))` | `bad argument in macro: mod, in macro m from x.slarp:1` |
| `(defmacro m [x] (if x 1 2)) (defn main [] (m 0))` | `bad argument in macro: if, in macro m from x.slarp:1` |
| `(defmacro m [x] (not x)) (defn main [] (m 0))` | `bad argument in macro: not, in macro m from x.slarp:1` |

```clojure
(defmacro m [x] `(+ %@x)) (defn main [] (m 0))
```

```text
x.slarp:1: error: bad argument in macro: unquote-splicing, in macro m from x.slarp:1
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmacro m [x] (Symbol.concat x [])) (defn main [] (m a))` | `bad argument in macro: Symbol.concat, in macro m from x.slarp:1` |
| `(defmacro m [] (Symbol.concat "")) (defn main [] (m))` | `bad argument in macro: Symbol.concat, in macro m from x.slarp:1` |
| `(defmacro m [x] (Symbol.concat x "")) (defn f [a] (m a))` | accepted |
| `(defmacro m [x] (macro-error x)) (defn main [] (m a))` | `bad argument in macro: macro-error, in macro m from x.slarp:1` |
| `(defmacro m [x] (car x 1)) (defn main [] (m a))` | `wrong number of arguments: car, in macro m from x.slarp:1` |
| `(defmacro m [x] (cons x)) (defn main [] (m a))` | `wrong number of arguments: cons, in macro m from x.slarp:1` |
| `(defmacro m [x] (gensym x)) (defn main [] (m a))` | `wrong number of arguments: gensym, in macro m from x.slarp:1` |
| `(defmacro m [x] (Symbol.concat)) (defn main [] (m a))` | `wrong number of arguments: Symbol.concat, in macro m from x.slarp:1` |
| `(defmacro m [x] (if x 1)) (defn main [] (m a))` | `wrong number of arguments: if, in macro m from x.slarp:1` |
| `(defmacro m [x] (cond false 1 false 2)) (defn main [] (m a))` | `cond needs a default, in macro m from x.slarp:1` |
| `(defmacro m [x] (let [y] y)) (defn main [] (m a))` | `bad let bindings, in macro m from x.slarp:1` |
| `(defmacro m [x] (let [1 2] 3)) (defn main [] (m a))` | `expected a name, in macro m from x.slarp:1` |
| `(defmacro m [x] (1 2)) (defn main [] (m a))` | `cannot call this, in macro m from x.slarp:1` |

```clojure
(defmacro m [] nope)
(defn main [] (m))
```

```text
x.slarp:1: error: unbound symbol: nope, in macro m from x.slarp:2
```

```clojure
(defmacro m [] (nope 1))
(defn main [] (m))
```

```text
x.slarp:1: error: unknown function: nope, in macro m from x.slarp:2
```

The body of a macro can return a call of a macro, but it cannot call one.

```clojure
(defmacro one [] 1) (defmacro m [] (one))
(defn main [] (m))
```

```text
x.slarp:1: error: unknown function: one, in macro m from x.slarp:2
```

```clojure
(defmacro one [] 1) (defmacro m [] `(one))
(defn main [] (m))
```

A defndynamic sees its own parameters, not those of its caller.

```clojure
(defndynamic f [] x) (defmacro m [x] (f))
(defn main [] (m 1))
```

```text
x.slarp:1: error: unbound symbol: x, in macro m from x.slarp:2
```

```clojure
(defndynamic f [] 1)
(defn main [] (f))
```

```text
x.slarp:2: error: unknown function: f
```

```clojure
(defmacro m [x] (if (int? x) x (macro-error "m wants a number")))
(defn main [] (+ (m 1)
  (m y)))
```

```text
x.slarp:3: error: m wants a number
```

```clojure
(defmacro m [] `(m))
(defn main [] (m))
```

```text
x.slarp:2: error: macro expands without end
```

```clojure
(defmacro m [] `(+ 1 (m)))
(defn main [] (m))
```

```text
x.slarp:2: error: nested too deeply
```

```clojure
(defmacro m [] `(do (m)))
(m)
```

```text
x.slarp:2: error: nested too deeply
```

```clojure
(defndynamic f [x] (f x)) (defmacro m [] (f 1))
(defn main [] (m))
```

```text
x.slarp:1: error: nested too deeply, in macro m from x.slarp:2
```

A macro cannot go deeper than a program can be written, in its templates or in what it builds, and it does not compare without end.

```clojure
(defndynamic f [n] (if (= n 0) 1 `&&&&%(f (- n 1))))
(defmacro m [] (length [(f 9)]))
(defn main [] (m))
```

```clojure
(defndynamic f [n x] (if (= n 0) [[[[[[[[[[[[[[[[[[[[[[[[x]]]]]]]]]]]]]]]]]]]]]]]] (f (- n 1) (f (- n 1) x))))
(defmacro m [] (f 12 0))
(defn main [] (m))
```

```text
x.slarp:3: error: nested too deeply, in macro m from x.slarp:3
```

```clojure
(defndynamic f [n x] (if (= n 0) [[[[[[[[[[[[[[[[[[[[[[[[x]]]]]]]]]]]]]]]]]]]]]]]] (f (- n 1) (f (- n 1) x))))
(defmacro m [] (length [(str (f 12 0))]))
(defn main [] (m))
```

```text
x.slarp:3: error: nested too deeply, in macro m from x.slarp:3
```

```clojure
(defndynamic f [n x] (if (= n 0) [[[[[[[[[[[[[[[[[[[[[[[[x]]]]]]]]]]]]]]]]]]]]]]]] (f (- n 1) (f (- n 1) x))))
(defmacro m [] (if (= (f 12 0) (f 12 0)) 1 0))
(defn main [] (m))
```

```text
x.slarp:3: error: nested too deeply, in macro m from x.slarp:3
```

```clojure
(defndynamic f [n x] (if (= n 0) [[[[[[[[[[[[[[[[[[[[[[[[x]]]]]]]]]]]]]]]]]]]]]]]] (f (- n 1) (f (- n 1) x))))
(defmacro m [] (if (= (f 3 0) (f 3 0)) (length [(str (f 3 0))]) (f 3 0)))
(defn main [] (m))
```

```clojure
(defndynamic f [n x] (if (= n 0) (= x x) (f (- n 1) (list x x))))
(defmacro m [] (if (f 64 0) 7 9))
(defn main [] (m))
```

A macro can go on for long, but not without end. The limits are a thousand calls of itself, about as many inside each other in a `defndynamic`, and ten million forms.

```clojure
(defmacro m [n] (if (= n 0) 7 `(m %(- n 1))))
(defn main [] (m 999))
```

```clojure
(defmacro m [n] (if (= n 0) 7 `(m %(- n 1))))
(defn main [] (m 1001))
```

```text
x.slarp:2: error: macro expands without end
```

```clojure
(defmacro m [n] (if (= n 0) 7 `(+ 1 (m %(- n 1)))))
(defn main [] (m 990))
```

```clojure
(defmacro m [n] (if (= n 0) 7 `(+ 1 (m %(- n 1)))))
(defn main [] (m 1100))
```

```text
x.slarp:2: error: nested too deeply
```

```clojure
(defndynamic f [n] (if (= n 0) 7 (f (- n 1))))
(defmacro m [n] (f n))
(defn main [] (m 990))
```

```clojure
(defndynamic f [n] (if (= n 0) 7 (f (- n 1))))
(defmacro m [n] (f n))
(defn main [] (m 1100))
```

```text
x.slarp:1: error: nested too deeply, in macro m from x.slarp:3
```

```clojure
(defndynamic f [n] (if (= n 0) `[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[1]]]]]]]]]]]]]]]]]]]]]]]]]]]]]] (f (- n 1))))
(defmacro m [n] (length [(f n)]))
(defn main [] (m 980))
```

```clojure
(defndynamic f [n] (if (= n 0) `[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[1]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]] (f (- n 1))))
(defmacro m [n] (length [(f n)]))
(defn main [] (m 980))
```

```text
x.slarp:1: error: nested too deeply, in macro m from x.slarp:3
```

```clojure
(defndynamic a [] (let [x (b) x (b) x (b) x (b) x (b) x (b) x (b) x (b) x (b)] (b)))
(defndynamic b [] (let [x (c) x (c) x (c) x (c) x (c) x (c) x (c) x (c) x (c)] (c)))
(defndynamic c [] (let [x (d) x (d) x (d) x (d) x (d) x (d) x (d) x (d) x (d)] (d)))
(defndynamic d [] (let [x (e) x (e) x (e) x (e) x (e) x (e) x (e) x (e) x (e)] (e)))
(defndynamic e [] (let [x (f) x (f) x (f) x (f) x (f) x (f) x (f) x (f) x (f)] (f)))
(defndynamic f [] (let [x (g) x (g) x (g) x (g) x (g) x (g) x (g) x (g) x (g)] (g)))
(defndynamic g [] 1)
(defmacro m [] (let [x (a) x (a) x (a)] (a)))
(defn main [] (m))
```

```clojure
(defndynamic a [] (let [x (b) x (b) x (b) x (b) x (b) x (b) x (b) x (b) x (b)] (b)))
(defndynamic b [] (let [x (c) x (c) x (c) x (c) x (c) x (c) x (c) x (c) x (c)] (c)))
(defndynamic c [] (let [x (d) x (d) x (d) x (d) x (d) x (d) x (d) x (d) x (d)] (d)))
(defndynamic d [] (let [x (e) x (e) x (e) x (e) x (e) x (e) x (e) x (e) x (e)] (e)))
(defndynamic e [] (let [x (f) x (f) x (f) x (f) x (f) x (f) x (f) x (f) x (f)] (f)))
(defndynamic f [] (let [x (g) x (g) x (g) x (g) x (g) x (g) x (g) x (g) x (g)] (g)))
(defndynamic g [] 1)
(defmacro m [] (let [x (a) x (a) x (a) x (a)] (a)))
(defn main [] (m))
```

```text
x.slarp:7: error: macro runs too long, in macro m from x.slarp:9
```

and, or and cond are as strict as they are in a program.

```clojure
(defmacro m [] (and true 42))
(defn main [] (m))
```

```text
x.slarp:1: error: bad argument in macro: and, in macro m from x.slarp:2
```

```clojure
(defmacro m [] (or false 42))
(defn main [] (m))
```

```text
x.slarp:1: error: bad argument in macro: or, in macro m from x.slarp:2
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmacro m [] (if (and true (or false true)) 1 2)) (defn main [] (m))` | accepted |

```clojure
(defmacro m [] (cond true 42 false 0))
(defn main [] (m))
```

```text
x.slarp:1: error: cond needs a default, in macro m from x.slarp:2
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmacro m [] (cond false 42 true 5 0)) (defn main [] (m))` | accepted |

A number that a macro makes has to be one that you could write.

```clojure
(defmacro m [] (+ 999999999999999999 1))
(defn main [] (m))
```

```text
x.slarp:1: error: bad argument in macro: +, in macro m from x.slarp:2
```

```clojure
(defmacro m [] (- -999999999999999999 1))
(defn main [] (m))
```

```text
x.slarp:1: error: bad argument in macro: -, in macro m from x.slarp:2
```

```clojure
(defmacro m [] (* 4294967296 4294967296))
(defn main [] (m))
```

```text
x.slarp:1: error: bad argument in macro: *, in macro m from x.slarp:2
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmacro m [] (+ (* 999999999 1000000000) (- 0 999999999999999999))) (defn main [] (m))` | accepted |

%@ is for inside a list.

```clojure
(defmacro m [x] `%@x)
(defn main [] (m (1)))
```

```text
x.slarp:1: error: bad argument in macro: unquote-splicing, in macro m from x.slarp:2
```

```clojure
(defmacro m [x] `(+ %@x)) (defn main [] (m (1 2)))
```

The note names the macro, whatever its name. macro-error says its text as it reads.

```clojure
(m)
(defmacro m [] (car 1))
```

```text
x.slarp:2: error: bad argument in macro: car, in macro m from x.slarp:1
```

```clojure
(defmacro m [] (macro-error "say \"hi\""))
(defn main [] (m))
```

```text
x.slarp:2: error: say "hi"
```

gensym and x# make names that the program does not have.

```clojure
(defmacro m [] `(def %(gensym) 42))
(def #g1 3)
(m)
```

```clojure
(defmacro m [] `(do (def counter# 42) (defn get [] counter#))) (def counter#1 true)
___
```

| Program | Error |
| --- | --- |
| `(m) (defn main [] (+ 0 (get)))` | accepted |
| `(m) (defn main [] (+ 0 counter#1))` | `expected Int, got Bool` |

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmacro when [] 1)` | `already defined: when` |
| `(defmacro static [a b] 1)` | `already defined: static` |
| `(defndynamic append [a b] 9)` | `already defined: append` |
| `(defmodule M (defndynamic car [a] 9))` | `already defined: M.car` |
| `(defmacro append [a b] 9) (defn main [] (append 1 2))` | accepted |
| `(defmacro defn [] 1)` | `already defined: defn` |
| `(defmacro Array.length [] 1)` | `already defined: Array.length` |
| `(defmodule M (defmacro when [] 1)) (defn main [] (M.when))` | accepted |
| `(defmodule M (defmacro defn [a b c] 1))` | `already defined: M.defn` |
| `(defmacro M.use [] 1)` | `already defined: M.use` |

A local hides a macro, as it hides a function.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmacro m [] true) (defn f [m] (+ (m) 1))` | accepted |

```clojure
(defmacro m [] true)
(defn f [] (+ (m) 1))
```

```text
x.slarp:2: error: expected Int, got Bool
```

```clojure
(defmacro one [] 1) (defmacro m [] `(one)) (defn f [one] (if one (m) 0))
```

```clojure
(defmacro m [] 1)
___
```

| Program | Error |
| --- | --- |
| `(defndynamic m [] 1)` | `already defined: m` |
| `(defn m [] 1)` | `already defined: m` |

```clojure
(defn m [] 1)
(defmacro m [] 1)
```

```text
x.slarp:2: error: already defined: m
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmacro m x 1)` | `bad parameters` |
| `(defmacro m (a) 1)` | `bad parameters` |
| `(defmacro m [a] 1)` | accepted |
| `(defmacro m [1] 1)` | `bad parameters` |
| `(defmacro m [:rest] 1)` | `bad parameters` |
| `(defmacro m [:rest a b] 1)` | `bad parameters` |
| `(defmacro m [:rest :rest] 1)` | `bad parameters` |
| `(defmacro m [])` | `wrong number of arguments: defmacro` |
| `(defndynamic f [] 1 2)` | `wrong number of arguments: defndynamic` |
| `(defmacro 1 [] 1)` | `expected a name` |

Quoting is for macros. Without a form after it, a quote character is a name.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defn main [] 'x)` | `unknown function: quote` |
| `(defn main [] %x)` | `unknown function: unquote` |
| `(defn main [] (+ ' 1))` | `unbound symbol: '` |

What a macro makes is checked like what is written, on the line of the call.

```clojure
(defmacro m [x] `(+ %x true))
(defn main []
  (m 1))
```

```text
x.slarp:3: error: expected Int, got Bool
```

```clojure
(defmacro m [] (quote (nope)))
(defn main [] (m))
```

```text
x.slarp:2: error: unknown function: nope
```

```clojure
(defmacro m [] (list (quote do) "\q" 0))
(defn main [] (m))
```

```text
x.slarp:2: error: unknown string escape
```

A macro can also make the value of a global, or the size of a `static`.

```clojure
(defmacro m [] 42) (def x (m)) (def y (static Int (m))) (defmacro room [n] `(static Byte %n))
(def z (room 8)) (defn main [] x)
```

```clojure
(defmacro m [] (quote y))
(def x (m))
```

```text
x.slarp:2: error: def needs a literal or (static T n)
```

```clojure
(defmacro m [] 5)
(m)
```

```text
x.slarp:2: error: bad top-level form
```

```clojure
(defmacro m [] `(frob 1))
(m)
```

```text
x.slarp:2: error: unknown top-level form: frob
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(do (def x 1) (def x 2))` | `already defined: x` |
| `(do) (do (def x 1) (do (def y 2))) (defn main [] (+ x y))` | accepted |
| `(do (defmacro a [] 1)) (defn main [] (a))` | accepted |

Each expansion has its own x#, and a macro's names are those of its module.

```clojure
(defmacro m [x] `(let [v# %x] v))
(defn main [] (m 1))
```

```text
x.slarp:2: error: unbound symbol: v
```

```clojure
(defmacro m [x] `(let [v# 1] %x))
(defn f [] (+ 1 (let [v# true] (m v#))))
```

```text
x.slarp:2: error: expected Int, got Bool
```

```clojure
(defmodule M (def k 1) (defmacro m [] `k)) (def k true) (defn main [] (M.m))
```

```clojure
(defmodule M (def k 1) (defmacro m [x] `(+ k %x))) (def k true)
(defn main [] (M.m k))
```

```text
x.slarp:2: error: expected Int, got Bool
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule M (defmacro m [x] (quote k))) (defmodule M (def k 1)) (def k true) (defn main [] (M.m 1))` | accepted |

A local binds the names that were written with it. A local of the caller is not what a macro means by that name, wherever the macro is.

```clojure
(defmodule M (def k 1) (defmacro m [] `k))
(defn main [] (let [k true] (if k (M.m) 0)))
```

```clojure
(def k 7) (defmacro m [] `k) (defn f [k] (if k (m) 0))
```

```clojure
(def k 7) (defmacro m [] `k) (defn f [k] (+ (m) (if k 1 0)))
```

```clojure
(def k true) (defmacro m [] `k)
(defn f [k] (+ k (m)))
```

```text
x.slarp:2: error: expected Int, got Bool
```

A local of a macro is not what the caller means by that name.

```clojure
(defmacro m [x] `(let [k true] (if k %x 0))) (defn f [] (let [k 2] (m k)))
```

```clojure
(defmodule M (defmacro m [x] `(let [k 1] (+ k %x))))
(defmodule N (def k true) (defn f [] (M.m k)))
```

```text
x.slarp:2: error: expected Int, got Bool
```

```clojure
(defmacro with-it [x body] `(let [it %x] %body))
(defn main [] (with-it 1 (+ it 1)))
```

```text
x.slarp:2: error: unbound symbol: it
```

```clojure
(defmacro with [name x body] `(let [%name %x] %body))
(defn main [] (with it 1 (+ it 1)))
```

```clojure
(defmacro inc! [] `(set! i (+ i 1)))
(defn main [] (let [i 0] (do (inc!) i)))
```

```text
x.slarp:2: error: unbound symbol: i
```

```clojure
(defmacro inc! [v] `(set! %v (+ %v 1)))
(defn main [] (let [i 0] (do (inc! i) i)))
```

The name a local of a macro gets is not one the program wrote, nor one that is in scope, nor, for a local that makes way, one that was used before.

```clojure
(defmacro m [x] `(let [k true] (if k %x 0))) (defn f [] (let [k~1 2] (m k~1)))
```

```clojure
(def k~1 2) (defmacro m [x] `(let [k true] (if k %x 0))) (defn f [] (m k~1))
```

```clojure
(defmacro m [x y] `(let [k true] (if k %x %y))) (defmacro n [x] `(let [k 1] (+ k %x)))
(defn f [] (m (n 1) 2))
```

```clojure
(defmacro w [x] `(let [k true] (if k %x 0))) (def k true) (defmacro g [] `k)
(defn f [] (let [k 5] (+ (w k) (if (g) k 0))))
```

```clojure
(defmacro m [x] `(let [a#b true] (if a#b %x 0))) (defn f [] (let [a#b 5] (m a#b)))
```

A local that the program names like that comes later: the macro's makes way.

```clojure
(defmacro m [name] `(let [x 5] (let [%name true] (if %name x 0))))
(defn main [] (m x~1))
```

```clojure
(defmacro m [name] `(let [x 5] (let [%(Symbol.concat name 1) true] (if %(Symbol.concat name 1) x 0))))
(defn main [] (m x~))
```

```clojure
(defmacro m [name e] `(let [%name true] %e))
(defn main [] (let [x~1 5] (m x~1 (+ x~1 1))))
```

```text
x.slarp:2: error: expected Int, got Bool
```

A local with the name of a built-in form makes way for the form a macro means.

```clojure
(defmacro m [] `+)
(defn main [] (let [+ 5] (m)))
```

```text
x.slarp:2: error: unbound symbol: +
```

```clojure
(defmacro m [x] `(+ %x 1))
(defn main [] (let [+ 5] (m +)))
```

A built-in form is that also where a local of a macro has its name, and so are true and false.

```clojure
(defmacro rem [a b] `(let [mod %b] (mod %a mod))) (defn main [] (rem 7 3))
```

```clojure
(defmacro m [] `(let [true 1] (if true 1 0))) (defn main [] (m))
```

A local of a macro is not what another macro means by that name either.

```clojure
(defmacro inner [x] `(let [t 1] (+ t %x))) (defmacro outer [] `(let [t true] (inner (if t 1 0))))
(defn f [] (outer))
```

```clojure
(defmacro deff [name] `(defn %name [x] (+ x 1))) (deff f) (defn main [] (f 1))
```

The same holds when a macro makes the macro: what its maker was given still belongs to the caller.

```clojure
(def t true) (defmacro gen [n e] `(defmacro %n [] '(let [t 1] (if %e t 0))))
(gen m t) (defn main [] (m))
```

```clojure
(defmacro gen [n e] `(defmacro %n [] '%e))
(gen peek secret)
(defmodule M (private secret) (def secret 9) (defn f [] (peek)))
```

```text
x.slarp:3: error: unbound symbol: secret
```

What the maker was given does not mean a local where the new macro is called either, nor a local of the new macro.

```clojure
(def rate 3) (defmacro mk [name form] `(defmacro %name [] '%form)) (mk getrate rate)
(defn main [] (let [rate true] (if rate (getrate) 0)))
```

```clojure
(defmacro mk [name form] `(defmacro %name [] '%form)) (mk getrate rate)
(defn main [] (let [rate 100] (getrate)))
```

```text
x.slarp:2: error: unbound symbol: rate
```

```clojure
(defmacro mk [name form] `(defmacro %name [] '%form)) (mk one (let [y 1] y))
(defn main [] (let [y true] (if y (one) 0)))
```

```clojure
(defmacro mk [name params body] `(defmacro %name %params (let [tmp true] %body))) (mk foo [tmp] tmp)
(defn main [] (foo 7))
```

```clojure
(defmacro mk [name params body] `(defmacro %name %params (let [tmp true] tmp))) (mk foo [tmp] tmp)
(defn main [] (foo 7))
```

```text
x.slarp:2: error: main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [] Bool)
```

```clojure
(defmacro mk [name params body] `(defmacro %name %params (let [tmp true] %body))) (mk foo [arg] tmp)
(defn main [] (foo 7))
```

```text
x.slarp:1: error: unbound symbol: tmp, in macro foo from x.slarp:2
```

A name with # is new in every expansion of the new macro too.

```clojure
(defmacro mk [name] `(defmacro %name [n a]
  (cond (= n 0) a
        (= n 2) (list 'let (array 't# 5) (list '%name 1 't#))
        (list 'let (array 't# true) (list 'if 't# a 0)))))
(mk w) (defn main [] (w 2 0))
```

```clojure
(defmacro mk [name] `(defmacro %name [] (list 'let (array 't# true) (list '+ 't# 1))))
(mk w) (defn main [] (w))
```

```text
x.slarp:2: error: expected Int, got Bool
```

What the caller wrote means what it means there, wherever a macro puts it.

```clojure
(def k 1) (defmodule M (def k true)) (defmacro wrap [x] `(defmodule M (defn get [] %x)))
(wrap k) (defn main [] (+ 0 (M.get)))
```

```clojure
(defmodule M (private s) (def s 9)) (defmacro wrap [x] `(defmodule M (defn get [] %x)))
___
```

| Program | Error |
| --- | --- |
| `(wrap M.s)` | `private: M.s` |
| `(wrap s)` | `unbound symbol: s` |

What a macro wrote, and what means nothing where the macro is, is looked up where it ended up. So a macro can define something and use it, in any module.

```clojure
(defmacro counter [] `(do (def n 0) (defn bump [] (set! n (+ n 1)))))
(defmodule A (counter)) (defn main [] (do (A.bump) A.n))
```

```clojure
(defmacro counter [] `(do (def n# 0) (defn bump [] (set! n# (+ n# 1)))))
(defmodule A (counter)) (defn main [] (do (A.bump) 0))
```

What a macro defines is first of all for what it wrote with it, whatever else has that name: at the top level, or in a module in use.

```clojure
(def n true) (defmacro counter [] `(do (def n 0) (defn bump [] (set! n (+ n 1)))))
(defmodule A (counter))
```

```clojure
(defmacro mkm [n v] `(defmodule %n (def s %v) (defn g [] (set! s %v)))) (mkm Q true) (mkm R 2)
___
```

| Program | Error |
| --- | --- |
| `(use Q) (defn main [] (do (R.g) 0))` | accepted |
| `(use Q R) (defn main [] (do (R.g) 0))` | accepted |

```clojure
(defmacro mkt [n] `(defmodule %n (deftype T [v Int]) (defn make [] (T.init 1)))) (mkt Q) (mkt R) (use Q)
(sig keep (Fn [R.T] R.T)) (defn keep [t] t) (defn main [] (let [t (keep (R.make))] 0))
```

```clojure
(defmacro mkm [n] `(defmodule %n (private s) (def s 1) (defn g [] s))) (mkm Q) (use Q)
___
```

| Program | Error |
| --- | --- |
| `(defn main [] (g))` | accepted |
| `(defn main [] s)` | `private: Q.s` |

The nearest that the macro defined is meant, however far out that is and whatever else is nearer.

```clojure
(defmodule Lib (def n true) (defmacro mk [] '(do (def n 0) (defmodule Set (defn go [] (+ n 1))))))
___
```

| Program | Error |
| --- | --- |
| `(Lib.mk)` | accepted |
| `(defmodule M (Lib.mk))` | accepted |
| `(defmodule M (defmodule Set (def n true)) (Lib.mk))` | accepted |
| `(Lib.mk) (defn main [] Lib.n)` | `main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [] Bool)` |

That holds for whatever it defined: a type, a macro, or a C function.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule Lib (deftype T [y Bool]) (defmacro mk [] '(do (deftype T [x Int]) (defmodule Sub (sig g (Fn [T] Int)) (defn g [t] @(T.x &t)))))) (Lib.mk) (defn main [] (Sub.g (T.init 7)))` | accepted |
| `(defmodule Lib (defmacro v [] true) (defmacro mk [] '(do (defmacro v [] 1) (defn g [] (+ 1 (v)))))) (Lib.mk)` | accepted |
| `(defmodule Lib (defn labs [x] true) (defmacro mk [] '(do (register labs (Fn [Int] Int)) (defmodule Sub (defn g [] (+ 1 (labs -4))))))) (Lib.mk)` | accepted |

A built-in type still means the built-in type.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmacro mk [] '(do (deftype Int [x Bool]) (sig f (Fn [] Int)) (defn f [] 0))) (defmodule M (mk))` | accepted |

A macro that a macro made was written along with something too. That is first of all for its template and for its body, wherever it is called.

```clojure
(defmodule Lib (def n true) (defndynamic h [] true) (defmacro mk [] '(do (def n 0) (defndynamic h [] 1) (defmacro get [] 'n) (defmacro run [] (h)))))
___
```

| Program | Error |
| --- | --- |
| `(Lib.mk) (defn main [] (+ (get) (run)))` | accepted |
| `(defmodule A (Lib.mk)) (defn main [] (+ (A.get) (A.run)))` | accepted |
| `(def n true) (defmodule A (Lib.mk)) (defn main [] (+ n (A.get)))` | `expected Int, got Bool` |

A function that such a macro calls has nothing to do with that.

```clojure
(defndynamic k [] 1) (defndynamic h [] (k))
___
```

| Program | Error |
| --- | --- |
| `(defmacro mk [] '(do (defndynamic k [] true) (defmacro get [] (h)))) (defmodule A (mk)) (defn main [] (+ 0 (A.get)))` | accepted |
| `(defmacro mk [] '(do (defndynamic k [] true) (defmacro get [] (let [x (h)] (k))))) (defmodule A (mk)) (defn main [] (if (A.get) 1 0))` | accepted |

Private holds for what a macro defines as if it had been written by hand.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmacro mk [] '(do (defmodule Bank (private bal) (def bal 1) (defn get [] bal)) (defn f [] (Bank.get)))) (mk)` | accepted |
| `(defmacro mk [] '(do (defmodule Bank (private bal) (def bal 1) (defmacro peek [] 'bal)) (defn f [] (Bank.peek)))) (mk)` | accepted |
| `(defmacro mk [] '(do (defmodule Bank (private bal) (def bal 1)) (defn f [] Bank.bal))) (mk)` | `private: Bank.bal` |
| `(defmacro mk [] '(do (defmodule Bank (private T) (deftype T [x Int])) (defn f [] (Bank.T.init 1)))) (mk)` | `private: Bank.T` |
| `(defmacro mk [] '(do (defmodule Bank (private m) (defmacro m [] 1)) (defn f [] (Bank.m)))) (mk)` | `private: Bank.m` |

A use that a macro wrote means the module that the macro makes, and what it defined is found through that.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule B (defn f [] true)) (defmacro mk [] '(defmodule A (defmodule B (defn f [] 2)) (use B) (defn g [] (+ 1 (f))))) (mk)` | accepted |
| `(defmodule A (defmodule B (defn f [] true))) (defmacro mk [] '(do (defmodule B (defn f [] 2)) (defmodule A (use B) (defn g [] (+ 1 (f)))))) (mk)` | accepted |
| `(defmodule L (defn f [] true) (defmacro mk [] '(do (defmodule Q (defn f [] 2)) (defmodule A (use Q) (defn g [] (+ 1 (f))))))) (L.mk)` | accepted |
| `(defmodule L (defn B.f [] true) (defmacro mk [] '(do (defn B.f [] 2) (defmodule A (use B) (defn g [] (+ 1 (f))))))) (L.mk)` | accepted |

Also if another expansion opens that module. A module that the caller wrote is not the macro's.

```clojure
(defmodule L (defmodule H (defn fa [] true))
  (defmacro mk [n m] `(do (defmodule H (defn %(Symbol.concat 'f n) [] 2))
    (defmodule %m (use H) (defn g [] (+ 1 (%(Symbol.concat 'f n))))))))
(L.mk a P) (L.mk b Q)
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmodule L (defmodule A (defn f [] 2)) (defmacro mk [] '(do (def z 1) (defmodule U (use A) (defn g [] (+ 1 (f))))))) (defmodule A (L.mk))` | accepted |

What another macro defined there is not that: its own place comes first.

```clojure
(def n true) (defmacro a [] `(def n 0)) (defmacro b [] `(do (def other 0) (defn f [] (+ n 1))))
(defmodule A (a) (b))
```

```text
x.slarp:2: error: expected Int, got Bool
```

```clojure
(defmacro a [] `(def n 0)) (defmacro b [] `(do (def other 0) (defn f [] (+ n 1))))
(defmodule A (a) (b))
```

```clojure
(defmodule M (defmacro m [] `secret) (private secret) (def secret 1) (defmacro leak [x] x))
(defn main [] (+ (M.m) (M.leak M.secret)))
```

```text
x.slarp:2: error: private: M.secret
```

A type that another macro defined there does not provide it either.

```clojure
(deftype T [v Bool]) (defmacro a [] `(deftype T [v Int])) (defmacro b [] `(do (def other 0) (defn f [] (T.init 1))))
(defmodule A (a) (b))
```

```text
x.slarp:2: error: expected Bool, got Int
```

```clojure
(defmacro a [] `(deftype T [v Int])) (defmacro b [] `(do (def other 0) (defn f [] (T.init 1))))
(defmodule A (a) (b))
```

A name with `#` is another one in every expansion, so a macro can define something twice.

```clojure
(defmacro counter [name] `(do (def n# 0) (defn %name [] (do (set! n# (+ n# 1)) n#))))
(counter a) (counter b) (defn main [] (+ (a) (b)))
```

```clojure
(defmacro counter [name] `(do (def n 0) (defn %name [] (do (set! n (+ n 1)) n))))
(counter a) (counter b) (defn main [] (+ (a) (b)))
```

```text
x.slarp:2: error: already defined: n
```

The macros of the library say what they need.

```clojure
(include "std/std.slarp")
___
```

| Program | Error |
| --- | --- |
| `(defn main [] (do (for [i 0] ()) 0))` | `for needs [name from to]` |
| `(defn main [] (do (foreach x ()) 0))` | `foreach needs [name &array]` |
| `(defn main [] (do (each-row [a b] [[1]] ()) 0))` | `each-row needs a value for each name in every row` |
| `(defn main [] (do (each-row [a] [[1 2]] ()) 0))` | `each-row needs a value for each name in every row` |
| `(defn main [] (do (each-row a [[1 2]] ()) 0))` | `each-row needs [name ...] [[value ...] ...]` |
| `(defn main [] (do (each-row [a b] [[1 "x"] [2.5 3]] ()) 0))` | accepted |
| `(defmacro f [:rest more] (value-named 'a more 0)) (defn main [] (f a))` | `a name needs a value behind it` |
| `(defmacro f [:rest more] (length (values-not-named more '(a)))) (defn main [] (f b))` | `a name needs a value behind it` |
| `(defn unless [] 1)` | `already defined: unless` |
| `(defn main [] (-> 1 ()))` | `-> needs a function in every step` |
| `(defn main [] (Result.or (try [x] (Result.Ok 1)) 0))` | `try needs [name result ...]` |
| `(defn main [] (Result.or (try x (Result.Ok 1)) 0))` | `try needs [name result ...]` |
| `(defn main [] (Result.or (try [x (Result.Ok 1)] (the (Result Int Int) (Result.Ok x))) 0))` | accepted |
| `(defn main [] (Result.or (try [x (Result.Ok 1)] x) 0))` | `expected Int, got (Result _ _)` |
| `(defn f [] (the (Result Int Bool) (Result.Err true))) (defn main [] (Result.or (try [x (f)] (the (Result Int Int) (Result.Ok x))) 0))` | `expected (Result Int Int), got (Result Int Bool)` |

A number that is not a plain `Int` is a form like any other: a macro passes it on with its type, compares it and writes it, but does not calculate with it.

```clojure
(defmacro twice [x] `(+ %x %x)) (defn main [] (cast Int (twice 2u8)))
```

```clojure
(defmacro twice [x] `(+ %x %x)) (defn main [] (twice 2u8))
```

```text
x.slarp:1: error: main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [] Byte)
```

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmacro same [a b] (if (= a b) 1 true)) (defn main [] (+ (same 2u8 2u8) (same 1.5 1.5)))` | accepted |
| `(defmacro same [a b] (if (= a b) 1 true)) (defn main [] (same 2u8 2u16))` | `main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [] Bool)` |
| `(defmacro same [a b] (if (= a b) 1 true)) (defn main [] (same 2u8 3u8))` | `main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [] Bool)` |
| `(defmacro m [x] (if (= (str x) "2u8") 1 true)) (defn main [] (m 2u8))` | accepted |
| `(defmacro m [x] (if (= (str x) "2u8") 1 true)) (defn main [] (m 2u16))` | `main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [] Bool)` |
| `(defmacro m [x] (if (int? x) true 1)) (defn main [] (m 2u8))` | accepted |
| `(defmacro m [x] (+ x 1)) (defn main [] (m 1.5))` | `bad argument in macro: +, in macro m from x.slarp:1` |

Such a number can also be all that a macro makes.

```clojure
(include "std/std.slarp") (defmacro half [] 1.5) (defmacro small [x] (if (= x 0) 2u8 -7i16)) (defmacro long [] 3i64)
___
```

| Program | Error |
| --- | --- |
| `(def x (half)) (defn main [] (cast Int (+ x (half))))` | accepted |
| `(defn main [] (+ (long) (+ (cast Int (small 0)) (cast Int (-> (small 1))))))` | accepted |
| `(defn main [] (small 0))` | `main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [] Byte)` |

A decimal is a Float64 without its suffix, so it is written without.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defmacro m [x y] (if (= (str x) y) 1 true)) (defn main [] (+ (m 1.5 "1.5") (+ (m 1e3f64 "1e3") (+ (m 2f64 "2f64") (m 1.5f32 "1.5f32")))))` | accepted |
| `(defmacro m [x y] (if (= (str x) y) 1 true)) (defn main [] (m 1.5 "1.5f64"))` | `main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [] Bool)` |

## Volatile

The volatile forms take what `Pointer.get` and `Pointer.set!` take.

```clojure
(def s (static Int 4))
(def bytes (static Byte 4))
(defn main [] ___)
```

| Program | Error |
| --- | --- |
| `(do (Pointer.set-volatile! s 1 5) (Pointer.get-volatile s 1))` | accepted |
| `(cast Int (Pointer.get-volatile bytes 0))` | accepted |
| `(Pointer.get-volatile bytes 0)` | `main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [] Byte)` |
| `(Pointer.get-volatile s)` | `wrong number of arguments: Pointer.get-volatile` |
| `(do (Pointer.set-volatile! s 5) 0)` | `wrong number of arguments: Pointer.set-volatile!` |
| `(Pointer.get-volatile 1 0)` | `expected a pointer, got Int` |
| `(Pointer.get-volatile s true)` | `expected Int, got Bool` |
| `(do (Pointer.set-volatile! bytes 0 1) 0)` | `expected Byte, got Int` |
| `(+ 1 (Pointer.set-volatile! s 0 1))` | `expected Int, got Unit` |
| `(do (Pointer.get-volatile (Pointer.at (Array Int) 0) 0) 0)` | `needs an owner, cannot be used here: (Array Int)` |
| `(do (Pointer.set-volatile! (Pointer.at (Array Int) 0) 0 []) 0)` | `needs an owner, cannot be used here: (Array Int)` |

A type that stays open is settled by the caller, as for the plain ones.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defn bad [p x] (do (Pointer.get-volatile 1 0) x))` | `expected a pointer, got Int` |
| `(defn bad [p x] (do (Pointer.set-volatile! p 1.5 x) x))` | `expected Int, got Float64` |
| `(defn swap [p x] (let [old (Pointer.get-volatile p 0)] (do (Pointer.set-volatile! p 0 x) old))) (def s (static Int 1)) (defn main [] (swap s 1))` | accepted |

## Functions of C that a pointer leads to

`Pointer.of` gives the address of an exported function, and `Pointer.call` calls what is at one.

```clojure
(sig tick (Fn [Int] Int)) (defn tick [n] (+ n 1)) (export tick)
(sig ring (Fn [] Unit)) (defn ring [] ()) (export ring "bell")
(sig own (Fn [Int] Int)) (defn own [n] n)
(register c-abs (Fn [Int32] Int32) "abs")
(def level 1)
(deftype Point [x Int])
(sig main (Fn [] Int))
(defn main [] (let [p (Pointer.of ring)] ___))
```

| Program | Error |
| --- | --- |
| `(Pointer.call (Fn [Int] Int) (Pointer.of tick) 4)` | accepted |
| `(do (Pointer.call (Fn [] Unit) p) 0)` | accepted |
| `(do (set! p (the (Ptr Byte) (Pointer.of tick))) 0)` | accepted |
| `(if (Pointer.call (Fn [Int8 Byte UInt32 Float32 Float64 (Ptr Point)] Bool) p 1i8 2u8 3u32 1f32 1f64 (Pointer.at Point 0)) 1 2)` | accepted |
| `(do (Pointer.of own) 0)` | `Pointer.of needs an exported function` |
| `(do (Pointer.of c-abs) 0)` | `Pointer.of needs an exported function` |
| `(do (Pointer.of level) 0)` | `Pointer.of needs an exported function` |
| `(do (Pointer.of p) 0)` | `Pointer.of needs an exported function` |
| `(let [tick own] (do (Pointer.of tick) 0))` | `Pointer.of needs an exported function` |
| `(do (Pointer.of "tick") 0)` | `Pointer.of needs an exported function` |
| `(do (Pointer.of (fn [x] (+ x 1))) 0)` | `Pointer.of needs an exported function` |
| `(do (Pointer.of) 0)` | `wrong number of arguments: Pointer.of` |
| `(do (Pointer.of tick ring) 0)` | `wrong number of arguments: Pointer.of` |
| `(do (Pointer.call) 0)` | `wrong number of arguments: Pointer.call` |
| `(do (Pointer.call (Fn [] Int)) 0)` | `wrong number of arguments: Pointer.call` |
| `(Pointer.call (Fn [Int] Int) p)` | `wrong number of arguments: Pointer.call` |
| `(Pointer.call (Fn [Int] Int) p 1 2)` | `wrong number of arguments: Pointer.call` |
| `(Pointer.call Int p 1)` | `expected (Fn [args] ret)` |
| `(Pointer.call (Fn [Int] Int) 1 1)` | `expected a pointer, got Int` |
| `(Pointer.call (Fn [Int] Int) tick 1)` | `expected a pointer, got (Fn [Int] Int)` |
| `(Pointer.call (Fn [Int] Int) p 1.5)` | `expected Int, got Float64` |
| `(Pointer.call (Fn [Int Bool] Int) p 1 2)` | `expected Bool, got Int` |
| `(Pointer.call (Fn [Int] Bool) p 1)` | `expected Int, got Bool` |
| `(Pointer.call (Fn [Nope] Int) p 1)` | `bad type` |
| `(Pointer.call (Fn [Point] Int) p (Point.init 1))` | `cannot be passed to or from C: Point` |
| `(Pointer.call (Fn [(Ref Point)] Int) p &(Point.init 1))` | `cannot be passed to or from C: (Ref Point)` |
| `(Pointer.call (Fn [(Fn [Int] Int)] Int) p tick)` | `cannot be passed to or from C: (Fn [Int] Int)` |
| `(Point.x (Pointer.call (Fn [] Point) p))` | `cannot be passed to or from C: Point` |
| `@(Pointer.call (Fn [] (Ref Int)) p)` | `cannot be passed to or from C: (Ref Int)` |

The type in it is a type, also where a variable has that name.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defn main [] (let [Byte 5 p (Pointer.at Int 0)] (do (fn [] (Pointer.call (Fn [] Byte) (Pointer.at Int 0))) 0)))` | accepted |
| `(defn main [] (let [p (Pointer.at Int 0)] (do (fn [] (Pointer.call (Fn [] Byte) p)) 0)))` | `capturing needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)` |
| `(defmodule M (deftype T [x Int]) (defn f [p] (Pointer.call (Fn [(Ptr T)] Int) p (Pointer.at T 0)))) (defn main [] (M.f (Pointer.at Int 0)))` | accepted |
| `(defmodule M (deftype T [x Int])) (defn main [] (Pointer.call (Fn [(Ptr T)] Int) (Pointer.at Int 0) (Pointer.at M.T 0)))` | `bad type` |

They are also checked in a generic function that is never used.

```clojure
(sig tick (Fn [Int] Int)) (defn tick [n] (+ n 1)) (export tick)
(defn unused [x] (do ___ x))
```

| Program | Error |
| --- | --- |
| `(Pointer.call (Fn [Int] Int) (Pointer.of tick) 1)` | accepted |
| `(Pointer.of unused)` | `Pointer.of needs an exported function` |
| `(let [tick 1] (Pointer.of tick))` | `Pointer.of needs an exported function` |
| `(Pointer.call (Fn [Int] Int) x 1)` | accepted |
| `(Pointer.call (Fn [Int] Int) 1.5 1)` | `expected a pointer, got Float64` |
| `(Pointer.call (Fn [Int] Int) x true)` | `expected Int, got Bool` |

## Asm

The compiler counts the operands. Whether the instructions exist is for the assembler in the back end to say.

```clojure
(defn main [] ___)
```

| Program | Error |
| --- | --- |
| `(do (asm "nop") 0)` | accepted |
| `(do (asm "") 0)` | accepted |
| `(asm "nop")` | `main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [] Unit)` |
| `(do (asm) 0)` | `asm needs its text in quotes` |
| `(do (asm nop) 0)` | `asm needs its text in quotes` |
| `(do (asm "\q") 0)` | `unknown string escape` |
| `(asm "mrs $0, x" "=r")` | accepted |
| `(asm "add $0, $1, $2" "=&r,r,{x3},~{x4},~{x5}" 1 2)` | accepted |
| `(do (asm "msr x, $0" "r" 1) 0)` | accepted |
| `(do (asm "nop" "~{x1}") 0)` | accepted |
| `(asm "msr x, $0" "r" 1)` | `main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [] Unit)` |
| `(asm "x" "=r" 1)` | `wrong number of arguments: asm` |
| `(asm "x" "=r,r")` | `wrong number of arguments: asm` |
| `(asm "x" "=r,r,~{x1}" 1 2)` | `wrong number of arguments: asm` |
| `(asm "x" "=r,r" true)` | `expected Int, got Bool` |
| `(asm "x" "=r,r" 1u8)` | `expected Int, got Byte` |
| `(do (asm "x" 1) 0)` | `bad asm constraints` |
| `(do (asm "x" 1.5) 0)` | `bad asm constraints` |
| `(do (asm "x" "") 0)` | `bad asm constraints` |
| `(asm "x" "=r,")` | `bad asm constraints` |
| `(asm "x" "=r,,r" 1)` | `bad asm constraints` |
| `(asm "x" "=r,=r")` | `bad asm constraints` |
| `(do (asm "x" "r,=r" 1) 0)` | `bad asm constraints` |
| `(do (asm "x" "~{x1},r" 1) 0)` | `bad asm constraints` |
| `(do (asm "x" "*m" 1) 0)` | `bad asm constraints` |
| `(do (asm "x" "!i" 1) 0)` | `bad asm constraints` |

At the top level it is not in a function. It has no operands there.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(asm ".globl x\nx: nop")` | accepted |
| `(asm ".globl x") (asm "x: nop") (defn main [] 0)` | accepted |
| `(defmodule M (asm "nop"))` | accepted |
| `(asm)` | `wrong number of arguments: asm` |
| `(asm "nop" "~{x1}")` | `wrong number of arguments: asm` |
| `(asm nop)` | `asm needs its text in quotes` |
| `(asm "\q")` | `unknown string escape` |

With a `sig`, code generation comes first, so that reports the error.

```clojure
(sig main (Fn [] Int))
(defn main [] ___)
```

| Program | Error |
| --- | --- |
| `(do (asm nop) 0)` | `asm needs its text in quotes` |
| `(asm "x" "=r,=r")` | `bad asm constraints` |
| `(asm "x" 1.5)` | `bad asm constraints` |
| `(asm "x" "=r,r")` | `wrong number of arguments: asm` |
| `(asm "x" "=r,r" 1u8)` | `expected Int, got Byte` |
| `(asm "x" "~{x1}")` | `expected Int, got Unit` |

The operands are also checked in a generic function that is never used.

```clojure
(defn unused [x] (do ___ x))
```

| Program | Error |
| --- | --- |
| `(asm nop)` | `asm needs its text in quotes` |
| `(asm "x" "=r,=r")` | `bad asm constraints` |
| `(asm "x" "=r")` | accepted |
| `(asm "x" "r")` | `wrong number of arguments: asm` |
| `(asm "x" "r" 1.5)` | `expected Int, got Float64` |
| `(+ 1.5 (asm "x" "=r"))` | `expected Float64, got Int` |

## Export

The other side of `register`: C calls the function.

```clojure
(include "std/std.slarp")
(deftype Point [x Int y Int])
(sig unit (Fn [] Unit)) (defn unit [] ()) (def global 1)
___
```

| Program | Error |
| --- | --- |
| `(export unit)` | accepted |
| `(export unit "timer_tick")` | accepted |
| `(export f) (defn f [a b] (+ 1 (+ a b)))` | accepted |
| `(export)` | `wrong number of arguments: export` |
| `(export unit "a" "b")` | `wrong number of arguments: export` |
| `(export unit a)` | `bad export` |
| `(export unit "")` | `bad export` |
| `(export "unit")` | `expected a name` |
| `(export (fn [x] (+ x 1)) "f")` | `expected a name` |
| `(export nope)` | `unknown function: nope` |
| `(export global)` | `unknown function: global` |
| `(export Point.x)` | `unknown function: Point.x` |
| `(export f) (sig f (Fn [] Int))` | `sig without defn: f` |
| `(export unit "main")` | `linker name is reserved: main` |
| `(export unit ".alloc")` | `linker name is reserved: .alloc` |
| `(export unit "slarp.unit")` | `linker name is reserved: slarp.unit` |
| `(defn main [] 0) (export main "start")` | `linker name is reserved: main` |
| `(defmacro export [x] x)` | `already defined: export` |
| `(defn export [x] (+ x 1)) (defn main [] (export 1))` | accepted |

One name is one function, and the other way round.

```clojure
(sig a (Fn [] Int)) (sig b (Fn [] Int)) (defn a [] 1) (defn b [] 2)
(sig f (Fn [Int] Int)) (defn f [x] x)
___
```

| Program | Error |
| --- | --- |
| `(export a) (export b)` | accepted |
| `(export a "tick") (export b "tick")` | `already exported: tick` |
| `(export a) (export b "a")` | `already exported: a` |
| `(export a) (export a)` | `already exported: a` |
| `(export a) (export a "tick")` | `already has a linker name: a` |
| `(register c (Fn [] Int)) (export c "tick")` | `already has a linker name: c` |
| `(export a "tick") (register c (Fn [] Int) "tick")` | accepted |
| `(register c (Fn [] Int) "tick") (export a "tick") (defn main [] (c))` | accepted |
| `(register c (Fn [] Int) "tick") (register d (Fn [] Int) "tick") (export a "tick")` | accepted |
| `(register c (Fn [] Int) "tick") (export f "tick")` | `exported with another type than: c` |
| `(export f "tick") (register c (Fn [] Int) "tick")` | `exported with another type than: c` |

C has to be able to pass what goes in and out.

```clojure
(include "std/std.slarp") (deftype Point [x Int y Int]) (deftype Way Up Down)
___
```

| Program | Error |
| --- | --- |
| `(sig f (Fn [Int8 UInt32 Float32 Float64 Bool (Ptr Point) (Ref (Array Int))] Bool)) (defn f [a b c d e g h] e) (export f)` | accepted |
| `(sig f (Fn [(Ref Point)] (Ref Int))) (defn f [p] (Point.x p)) (export f)` | accepted |
| `(sig f (Fn [(Array Int)] Int)) (defn f [xs] 1) (export f)` | `cannot be passed to or from C: (Array Int)` |
| `(sig f (Fn [Int Point] Int)) (defn f [n p] n) (export f)` | `cannot be passed to or from C: Point` |
| `(sig f (Fn [Way] Int)) (defn f [w] 1) (export f)` | `cannot be passed to or from C: Way` |
| `(sig f (Fn [(Fn [Int] Int)] Int)) (defn f [g] (g 1)) (export f)` | `cannot be passed to or from C: (Fn [Int] Int)` |
| `(defn f [] (Point.init 1 2)) (export f)` | `cannot be passed to or from C: Point` |
| `(defn f [] [1 2]) (export f)` | `cannot be passed to or from C: (Array Int)` |
| `(defn f [n] (fn [x] (+ x (+ n 1)))) (export f)` | `cannot be passed to or from C: (Fn [Int] Int)` |
| `(defn f [x] x) (export f)` | `cannot export a generic function, give it a sig: f` |
| `(sig f (Fn [a] a)) (defn f [x] x) (export f)` | `cannot export a generic function, give it a sig: f` |
| `(sig f (Fn [Int] Int)) (defn f [x] x) (export f)` | accepted |

In a module the name is looked up as any other, and the module is not a part of what C sees.

```clojure
(defmodule M (private hidden) (sig tick (Fn [] Int)) (defn tick [] 1) (defn hidden [] 2) (defn shown [] 3)) (sig other (Fn [Int] Int))
(defn other [x] x) ___
```

| Program | Error |
| --- | --- |
| `(export M.tick) (register c (Fn [Int] Int) "tick")` | `exported with another type than: c` |
| `(export M.tick) (register c (Fn [Int] Int) "M.tick")` | accepted |
| `(use M) (export shown)` | accepted |
| `(use M) (export hidden)` | `private: M.hidden` |
| `(export M.hidden)` | `private: M.hidden` |
| `(defmodule N (defn own [] 1) (export own)) (export other "own")` | `already exported: own` |

A macro can define a function and export it.

```clojure
(defmacro handler [name body] `(do (defn %name [] %body) (export %name)))
(handler tock 5)
(defn other [] 1)
(export other "tock")
```

```text
x.slarp:4: error: already exported: tock
```

Nor can it look behind a raw pointer, which has the same form.

```clojure
(deftype V [n Int]) (def room (static V 1)) (sig here (Fn [] (Ptr V))) (defn here [] room) (offer here)
(include-safe "plugin.slarp")
(defn main [] (.n (here)))
; plugin.slarp
___
```

| Program | Error |
| --- | --- |
| `(defn use-it [] (.n (V.init 1)))` | accepted |
| `(defn use-it [] (.n (here)))` | `not allowed in safe code: .n` |

## Shaders

What the function of a shader can be. The numbers behind it are the members of a group.

```clojure
(deftype All [xs (Ptr Float32) n Int]) (deftype V [x Float32 y Float32 z Float32 w Float32]) (deftype Long [n Int]) (deftype V8 [a V b V c V d V e V f V g V h V]) (deftype V9 [a V8 b V])
(deftype V16 [a V8 b V8]) (deftype V17 [a V16 b Float32]) (deftype B48 [a V b V c V]) (deftype B56 [a B48 b Int]) (deftype B80 [a B48 b V c V]) (deftype B88 [a B80 b Int]) (deftype B136 [a V8 b Int])
(sig f (Fn [(Ptr All)] Unit)) (defn f [a] ()) (sig g (Fn [(Ptr a)] Unit)) (defn g [a] ()) (sig h (Fn [Int] Unit)) (defn h [a] ()) (sig gives (Fn [(Ptr All)] Int)) (defn gives [a] 1) (defn guess [a] (f a))
(sig v (Fn [(Ptr All) (Ptr V)] Unit)) (defn v [a out] ()) (sig p (Fn [(Ptr All) (Ptr V) (Ptr V)] Unit)) (defn p [a in out] ())
(sig f128 (Fn [(Ptr V8)] Unit)) (defn f128 [a] ()) (sig f136 (Fn [(Ptr B136)] Unit)) (defn f136 [a] ())
(sig v80 (Fn [(Ptr B80) (Ptr V)] Unit)) (defn v80 [a out] ()) (sig v88 (Fn [(Ptr B88) (Ptr V)] Unit)) (defn v88 [a out] ())
(sig p48 (Fn [(Ptr B48) (Ptr V) (Ptr V)] Unit)) (defn p48 [a in out] ()) (sig p56 (Fn [(Ptr B56) (Ptr V) (Ptr V)] Unit)) (defn p56 [a in out] ())
(sig v64 (Fn [(Ptr All) (Ptr V16)] Unit)) (defn v64 [a out] ()) (sig v65 (Fn [(Ptr All) (Ptr V17)] Unit)) (defn v65 [a out] ()) (sig wide (Fn [(Ptr All) (Ptr Long)] Unit)) (defn wide [a out] ())
(deftype Late [n Int32 place V]) (deftype Few [x Float32 y Float32 z Float32]) (deftype Mark [place V n Int32]) (deftype Whole [x Int32 y Int32 z Int32 w Int32]) (deftype Mixed [x Float32 y Int32 z Float32 w Float32]) (deftype Both [a V b Whole])
(sig late (Fn [(Ptr All) (Ptr Late)] Unit)) (defn late [a out] ()) (sig few (Fn [(Ptr All) (Ptr Few)] Unit)) (defn few [a out] ()) (sig mark (Fn [(Ptr All) (Ptr Mark)] Unit)) (defn mark [a out] ()) (sig from-late (Fn [(Ptr All) (Ptr Late) (Ptr V)] Unit)) (defn from-late [a in out] ())
(sig three (Fn [(Ptr All) (Ptr V) (Ptr Few)] Unit)) (defn three [a in out] ()) (sig mixed (Fn [(Ptr All) (Ptr V) (Ptr Mixed)] Unit)) (defn mixed [a in out] ()) (sig both (Fn [(Ptr All) (Ptr Mark) (Ptr Both)] Unit)) (defn both [a in out] ())
(sig p32 (Fn [(Ptr All) (Ptr V) (Ptr V8)] Unit)) (defn p32 [a in out] ()) (sig p36 (Fn [(Ptr All) (Ptr V) (Ptr V9)] Unit)) (defn p36 [a in out] ()) (sig p65 (Fn [(Ptr All) (Ptr V17) (Ptr V)] Unit)) (defn p65 [a in out] ())
(def size 4)
(defn main [] (do ___ 0))
```

| Program | Error |
| --- | --- |
| `(Shader.compute f 1 1 1)` | accepted |
| `(Shader.compute f 64 16 1)` | accepted |
| `(Shader.compute f 64 17 1)` | `a group of a compute shader has at most 1024 members` |
| `(Shader.compute f 64)` | `wrong number of arguments: Shader.compute` |
| `(Shader.vertex v 1 1 1)` | `wrong number of arguments: Shader.vertex` |
| `(Shader.compute f size 1 1)` | `a group of a compute shader needs three numbers, that are written out` |
| `(Shader.compute f 0 1 1)` | `a group of a compute shader needs three numbers, that are written out` |
| `(Shader.compute 3 1 1 1)` | `a shader needs the name of a function` |
| `(let [k f] (Shader.compute k 1 1 1))` | `a shader needs the name of a function` |
| `(Shader.compute g 1 1 1)` | `a shader needs a function with a sig and no type variables: g` |
| `(Shader.compute guess 1 1 1)` | `a shader needs a function with a sig and no type variables: guess` |
| `(Shader.compute h 1 1 1)` | `a compute shader needs a (Fn [(Ptr arguments)] Unit), got (Fn [Int] Unit)` |
| `(Shader.compute gives 1 1 1)` | `a compute shader needs a (Fn [(Ptr arguments)] Unit), got (Fn [(Ptr All)] Int)` |
| `(Shader.vertex v)` | accepted |
| `(Shader.vertex f)` | `a vertex shader needs a (Fn [(Ptr arguments) (Ptr out)] Unit), got (Fn [(Ptr All)] Unit)` |
| `(Shader.fragment p)` | accepted |
| `(Shader.fragment v)` | `a fragment shader needs a (Fn [(Ptr arguments) (Ptr in) (Ptr out)] Unit), got (Fn [(Ptr All) (Ptr V)] Unit)` |
| `(Shader.compute f128 1 1 1)` | accepted |
| `(Shader.compute f136 1 1 1)` | `the arguments of a compute shader take at most 128 bytes, put them in memory: B136` |
| `(Shader.vertex v80)` | accepted |
| `(Shader.vertex v88)` | `the arguments of a vertex shader take at most 80 bytes, put them in memory: B88` |
| `(Shader.fragment p48)` | accepted |
| `(Shader.fragment p56)` | `the arguments of a fragment shader take at most 48 bytes, put them in memory: B56` |
| `(Shader.vertex v64)` | accepted |
| `(Shader.vertex v65)` | `between the stages of a shader go at most 64 numbers of 32 bits, got V17` |
| `(Shader.vertex wide)` | `between the stages of a shader go at most 64 numbers of 32 bits, got Long` |
| `(Shader.fragment p65)` | `between the stages of a shader go at most 64 numbers of 32 bits, got V17` |
| `(Shader.fragment p32)` | accepted |
| `(Shader.fragment p36)` | `a fragment shader gives at most 32 numbers of 32 bits, got V9` |
| `(Shader.vertex mark)` | accepted |
| `(Shader.vertex late)` | `what goes between the stages of a shader starts with a Vec4 for the place, got Late` |
| `(Shader.fragment from-late)` | `what goes between the stages of a shader starts with a Vec4 for the place, got Late` |
| `(Shader.vertex few)` | `what goes between the stages of a shader starts with a Vec4 for the place, got Few` |
| `(Shader.fragment both)` | accepted |
| `(Shader.fragment three)` | `a fragment shader gives four numbers of one type for each picture, got Few` |
| `(Shader.fragment mixed)` | `a fragment shader gives four numbers of one type for each picture, got Mixed` |

What a shader cannot do, and neither can what it calls. The error is where that happens, with the way there.

```clojure
(deftype All [xs (Ptr Float32) n Int ns (Ptr Int)]) (def steps 0) (def fixed 3) (def heap (static Int32 16)) (register c-abs (Fn [Int] Int) "llabs")
(sig around (Fn [Int] Int)) (defn around [n] (if (= n 0) 0 (around (- n 1)))) (sig twice (Fn [Int] Int)) (defn twice [n] (* n 2)) (export twice "c_twice") (sig same (Fn [a] a)) (defn same [x] x)
(sig near-root (Fn [Float32] Float32)) (defn near-root [x] (do (c-abs 1) x)) (on-gpu near-root "sqrt")
(deftype V [x Float32 y Float32 z Float32 w Float32]) (sig f (Fn [(Ptr All)] Unit)) (sig p (Fn [(Ptr All) (Ptr V) (Ptr V)] Unit)) (defn p [a in out] ())
(sig alloc (Fn [Int] (Ptr Byte))) (defn alloc [n] (Pointer.at Byte n)) (sig dealloc (Fn [(Ptr Byte)] Unit)) (defn dealloc [p] ())
(defn f [a] ___)
(defn main [] (do (Shader.compute f 16 1 1) (Shader.fragment p) (set! steps 2) 0))
```

| Program | Error |
| --- | --- |
| `(Pointer.set! (.xs a) 0 (if (> (twice (.n a)) fixed) 1f32 (near-root 2f32)))` | accepted |
| `(Pointer.set! heap 0 (same 1i32))` | accepted |
| `(Pointer.set! (.xs a) steps 0f32)` | `a shader cannot read a global that something changes: steps, in f from x.slarp:7` |
| `(set! steps 1)` | `a shader cannot change a global: steps, in f from x.slarp:7` |
| `(do (c-abs (.n a)) ())` | `a shader cannot call C: c-abs, in f from x.slarp:7` |
| `(do (same "x") ())` | `a shader has no text, in f from x.slarp:7` |
| `(asm "nop")` | `a shader cannot use asm, in f from x.slarp:7` |
| `(do (Pointer.of twice) ())` | `a shader has no pointers to code, in f from x.slarp:7` |
| `(do (Pointer.add-relaxed! heap 1i32) ())` | `a shader has atomics of its own, such as Gpu.atomic-add!, in f from x.slarp:7` |
| `(do (Pointer.load-seq (.ns a)) ())` | `a shader has atomics of its own, such as Gpu.atomic-add!, in f from x.slarp:7` |
| `(Pointer.set! (.xs a) 0 (cast Float32 (same 1.5)))` | `a shader has no values of type Float64, in f from x.slarp:7` |
| `(let [xs [1 2]] ())` | `a shader has no values of type (Array Int), in f from x.slarp:7` |
| `(let [g (fn [x] (+ x 1))] (Pointer.set! (.xs a) (g 1) 0f32))` | `a shader has no values of type (Fn [Int] Int), in f from x.slarp:7` |

The way there goes through each function, also a generic one.

```clojure
(deftype All [n Int]) (def steps 0)
(sig deep (Fn [a] a))
(defn deep [x]
  (do (set! steps 1) x))
(sig between (Fn [Int] Int))
(defn between [n] (+ n (deep n)))
(sig f (Fn [(Ptr All)] Unit))
(defn f [a]
  (do (between (.n a)) ()))
(defn main [] (do (Shader.compute f 1 1 1) 0))
```

```text
x.slarp:4: error: a shader cannot change a global: steps, in deep from x.slarp:6, in between from x.slarp:9, in f from x.slarp:10
```

```clojure
(deftype All [n Int])
(sig around (Fn [Int] Int)) (defn around [n] (if (= n 0) 0 (around (- n 1))))
(sig f (Fn [(Ptr All)] Unit))
(defn f [a] (do (around (.n a)) ()))
(defn main [] (do (Shader.compute f 1 1 1) 0))
```

```text
x.slarp:2: error: a shader cannot call a function that calls itself: around, in around from x.slarp:4, in f from x.slarp:5
```

Only a compute shader has groups. A function that one of those may call can still be wrong for another shader.

```clojure
(deftype All [n Int]) (deftype V [x Float32 y Float32 z Float32 w Float32]) (def heap (static Int32 16))
(sig share (Fn [Int] Int32)) (defn share [i] (Pointer.get heap i))
(sig between (Fn [Int] Int32)) (defn between [i] (share (+ i 1)))
(sig f (Fn [(Ptr All)] Unit)) (defn f [a] (do (between 1) ()))
(sig p (Fn [(Ptr All) (Ptr V) (Ptr V)] Unit)) (defn p [a in out] (do (between 1) ()))
(defn main [] (do (Shader.compute f 1 1 1) (Shader.fragment p) 0))
```

```text
x.slarp:2: error: only a compute shader has memory of its group: heap, in share from x.slarp:3, in between from x.slarp:5, in p from x.slarp:6
```

Memory of the call itself is for each shader:

```clojure
(deftype All [n Int]) (deftype V [x Float32 y Float32 z Float32 w Float32]) (def heap (static Int32 16)) (sig p (Fn [(Ptr All) (Ptr V) (Ptr V)] Unit))
(sig share (Fn [Int] Int32)) (defn share [i] (Pointer.get heap i)) (defn p [a in out] (do (share 1) ())) ___
(defn main [] (do (Shader.fragment p) 0))
```

| Program | Error |
| --- | --- |
| `(on-gpu heap "own")` | accepted |
| `(def other (static Int32 16)) (on-gpu other "own")` | `only a compute shader has memory of its group: heap, in share from x.slarp:2, in p from x.slarp:3` |

A function that a shader has an instruction for:

```clojure
(sig half (Fn [Float32] Float32)) (defn half [x] (* x 0.5f32)) (sig any (Fn [a] a)) (defn any [x] x) (defn guess [x] (+ x 1.5f32))
___
```

| Program | Error |
| --- | --- |
| `(on-gpu half "fract")` | accepted |
| `(on-gpu half)` | `wrong number of arguments: on-gpu` |
| `(defmacro on-gpu [a b] 1)` | `already defined: on-gpu` |
| `(on-gpu half fract)` | `on-gpu needs the name of an instruction in quotes` |
| `(on-gpu none "fract")` | `unknown function: none` |
| `(on-gpu any "fract")` | `on-gpu needs a function with a sig and no type variables: any` |
| `(on-gpu guess "fract")` | `on-gpu needs a function with a sig and no type variables: guess` |
| `(def room (static Int32 4)) (on-gpu room "own")` | accepted |
| `(on-gpu half "own")` | `each call of a shader can only have its own static: half` |
| `(def one 1) (on-gpu one "own")` | `each call of a shader can only have its own static: one` |
| `(def room (static Int32 4)) (on-gpu room "fract")` | `unknown function: room` |
| `(on-gpu none "own")` | `each call of a shader can only have its own static: none` |

Safe code has no shaders of its own: nothing checks where the pointers in one point.

```clojure
(deftype All [n Int]) (sig f (Fn [(Ptr All)] Unit)) (defn f [a] ())
(include-safe "plugin.slarp")
(defn main [] 0)
; plugin.slarp
___
```

| Program | Error |
| --- | --- |
| `(defn use-it [] 1)` | accepted |
| `(defn use-it [] (Shader.compute f 1 1 1))` | `not allowed in safe code: Shader.compute` |
| `(sig g (Fn [Int] Int)) (defn g [x] x) (on-gpu g "sqrt")` | `not allowed in safe code: on-gpu` |
