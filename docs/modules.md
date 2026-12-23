# Modules

A module is a name in front of other names. `(defmodule Geo ...)` puts `Geo.` in front of
everything it defines. Inside the module you leave that prefix out.

```clojure
(include "std.slarp")

(defmodule Geo
  (deftype Point [x Int y Int])              ; Geo.Point

  (private scale)                            ; only Geo can name it
  (def scale 10)

  (defn grow [p]                             ; Geo.grow
    (Point.init (* scale @(Point.x p)) (* scale @(Point.y p))))

  (defmodule Show                            ; Geo.Show.point
    (defn point [p]
      (do (print-int @(Point.x p)) (print ",") (print-int @(Point.y p)) (println "")))))

(defn main []
  (let [p (Geo.Point.init 1 2)]
    (do (Geo.Show.point &(Geo.grow &p))
        0)))
```

```text
10,20
```

Every [top-level form](syntax.md#top-level) can stand in a module, except `include`.
A module is nothing more than its prefix:

- You can open it again, in the same file or another: a second `(defmodule Geo ...)` adds to it.
- `(defn Geo.area [p] ...)` at the top level defines a name in `Geo` too: `Geo` can call it
  `area`. But its body is not inside `Geo`: it has to write `Geo.scale` in full, and cannot name what
  is [private](#private) to `Geo`. That is how the [library](library.md) defines
  `Array.map` and `String.append`.
- It has no file of its own. A file can hold many modules, and a module can be spread
  over files. `include` still decides what is part of the program.
- It costs nothing. The program is compiled as if you had written every name in full.

## What a name means

A name is looked up from the place where it is written. The first that exists wins:

| Step | Where | `scale` inside `Geo.Show` |
| --- | --- | --- |
| 1 | A local: a parameter, `let`, or a name in a `match` pattern | |
| 2 | Its own module | `Geo.Show.scale` |
| 3 | The modules around that, from the inside out | `Geo.scale` |
| 4 | The top level | `scale` |
| 5 | A module that is [in use](#use) | |

[Built-in forms](syntax.md#names) such as `if` and `+` are not looked up: they always mean
the built-in. So do built-in types such as `Int`. Where a type is expected, only the name
of a type is found. So a module can have a function `a` and still write
`(sig first (Fn [(Array a)] a))`.

A name with a dot works from anywhere, and is looked up the same way: in `Geo`,
`Show.point` finds `Geo.Show.point`.

## Use

`(use Module ...)` lets you leave the prefix out somewhere else.

```clojure
(include "std.slarp")

(defmodule Temperature
  (defn to-fahrenheit [c] (+ 32 (/ (* 9 c) 5))))
(defmodule Text
  (defn shout [s] (do (print s) (println "!"))))

(use Temperature Text Array)

(defn main []
  (let [days [18 21 25]]
    (do (shout "warm")
        (print-int (to-fahrenheit @(nth &days (- (length &days) 1))))
        (println "")
        0)))
```

```text
warm!
77
```

- At the top level, `use` is for that whole file, wherever it stands. It is not for the
  files that file includes, nor for the file that includes it.
- In a `defmodule`, it is for that `defmodule` only. The name of the module is looked up
  from there, as any name: in `Geo`, `(use Show)` means `Geo.Show`.
- A type is a module: `(use Point)` gives you `init`, `x` and `set-x`. So are `Array`,
  `Pointer`, `Int` and `Byte`, with their built-in functions.
- Your own names come first. With `(use Array)` and your own `length`, `length` is yours.
- A name that two modules in use both have is rejected: `ambiguous, in more than one used
  module`. Write the prefix for that one. A [private](#private) name that you cannot use
  does not count.

## Private

`(private name ...)` in a module keeps those names for the module. Code outside it cannot
name them, with or without the prefix, with or without `use`.

```clojure
(defmodule Bank
  (private balance)
  (def balance 100)
  (defn withdraw [n] (do (set! balance (- balance n)) balance)))

(defn main [] (do (set! Bank.balance 1000000) (Bank.withdraw 5)))
```

```text
x.slarp:6: error: private: Bank.balance
```

Anything with a name can be private: a function, a global, a [macro](macros.md), a type. A
private type keeps its constructor, getters and setters to the module as well. A module
inside the module can use them. So can what a macro of the module
[brings along](macros.md#where-a-name-comes-from), wherever that macro is called.

This guards against accidents, not against intent: whoever opens `(defmodule Bank ...)`
again is inside. It is about names: [`show`](data-types.md#show) also shows what is in a value of a
private type.

## C functions

`(register puts (Fn [(Ptr Byte)] Int))` in a module `C` defines `C.puts`, and still
[calls](c.md#call-a-c-function) the C function `puts`. So does `(register C.puts ...)` at the top
level: without a linker name of its own, it is what comes after the last dot. For a C function
with a dot in its name, write that name as a string.

`(export tick)` in a module `Timer` [lets C call](c.md#export-a-function) `Timer.tick`, as `tick`.
