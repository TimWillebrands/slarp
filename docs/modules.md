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
A module is only that prefix:

- You can open it again, in the same file or another: a second `(defmodule Geo ...)` adds to it.
- `(defn Geo.area [p] ...)` at the top level defines a name in `Geo` too, which `Geo` can call
  `area`. But the body of that function is not inside `Geo`: it has to write `Geo.scale` in full, and
  cannot name what is [private](#private) to `Geo`. The [library](library.md) defines
  `Array.map` and `String.append` this way.
- It is not tied to a file. A file can hold many modules, and a module can be spread
  over files. `include` still decides what is part of the program.
- It does not change the machine code. The compiler treats the program as if you had written every name in full.

## What a name means

Slarp looks up a name from the place where it is written. The first match wins:

| Step | Where | `scale` inside `Geo.Show` |
| --- | --- | --- |
| 1 | A local: a parameter, `let`, or a name in a `match` pattern | |
| 2 | Its own module | `Geo.Show.scale` |
| 3 | The modules around that, from the inside out | `Geo.scale` |
| 4 | The top level | `scale` |
| 5 | A module that is [in use](#use) | |

[Built-in forms](syntax.md#names) such as `if` and `+` always mean
the built-in. So do built-in types such as `Int`. Where a type is expected, Slarp looks only for
names of types. So a module can have a function `a` and still write
`(sig first (Fn [(Array a)] a))`. A module that defines its own `not` or `asm` has to call it by the
full name, `Geo.not`, also inside the module.

Slarp looks up a name with a dot in the same way: in `Geo`,
`Show.point` finds `Geo.Show.point`.

## Use

`(use Module ...)` lets you leave out the prefix outside the module.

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

- At the top level, `use` applies to its whole file, also to the lines above it. It does not
  apply to the files that this file includes, nor to the file that includes it.
- In a `defmodule`, it applies to that `defmodule` only. Slarp looks up the name of the module
  from there, like any name: in `Geo`, `(use Show)` means `Geo.Show`.
- A type is a module: `(use Point)` gives you `init`, `x` and `set-x`. So are `Array`,
  `Pointer`, `Int` and `Byte`, with their built-in functions.
- Your own names come first. With `(use Array)` and your own `length`, `length` is yours.
- If two modules in use both have a name, using it without the prefix is an error: `ambiguous, in more than one used
  module`. Write the prefix for that name. A [private](#private) name that you cannot use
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

Anything with a name can be private: a function, a global, a [macro](macros.md), a type. The
constructor, getters and setters of a private type are private as well. A module inside the
module can use its private names. So can the code that a macro of the module
[brings along](macros.md#where-a-name-comes-from), wherever that macro is called.

`private` alone prevents mistakes, but does not keep anybody out: code that opens
`(defmodule Bank ...)` again is inside the module. [Seal](#sealed) the module to rule that out.

### Opaque types

Code outside the module cannot name a private type, so it cannot use it in a `sig` or in its own types.
`(opaque Key)` allows that. As with `private`, the constructor, variants, getters and setters of `Key` stay in the module, but
other code can write the name `Key` where a type is expected:

```clojure
(include "std.slarp")

(defmodule Door
  (sealed)
  (opaque Key)
  (deftype Key [number Int])
  (defn cut [number] (Key.init number))
  (defn opens [key number] (= @(Key.number key) number)))

(deftype Ring [house Door.Key bike Door.Key])           ; somebody else can hold keys

(sig find (Fn [(Ref Ring) Int] Bool))
(defn find [ring number] (or (Door.opens (Ring.house ring) number) (Door.opens (Ring.bike ring) number)))

(defn main []
  (let [ring (Ring.init (Door.cut 7) (Door.cut 9))]
    (do (println-show (find &ring 9))
        (println-show &ring)
        0)))
```

```text
true
(Ring <Door.Key> <Door.Key>)
```

`opaque` takes one type or more, and has to be in the same module as the `deftype`. In a [sealed](#sealed) module, nobody can get around it by opening the module
again. The permissions of an app in [SlarpOS](os.md) are such types.

## Sealed

`(sealed)` in a `defmodule` closes that module: it has only the definitions between those brackets.
So nobody can open it again to reach what is private. If only the module can make a value of some type,
having such a value proves that the module gave it to you:

```clojure
(include "std.slarp")

(defmodule Door
  (sealed)
  (private Key)
  (deftype Key [number Int])
  (defn key-for [age] (if (>= age 18) (Maybe.Just (Key.init 7)) (Maybe.Nothing)))
  (defn open [key] (do (print "opened with key ") (print-int @(Key.number key)) (println ""))))

(defn main []
  (do (match (Door.key-for 30)
        (Maybe.Just key) (Door.open &key)
        (Maybe.Nothing) (println "too young"))
      0))
```

```text
opened with key 7
```

No other code can make a `Key`, or look inside one. Opening the module again does not help:

```clojure
(defmodule Door (sealed) (private secret) (def secret 7))

(defmodule Door (defn steal [] secret))
```

```text
x.slarp:3: error: sealed: Door
```

- A name that a macro generates in the module, [such as `count#1`](macros.md#at-the-top-level), is
  private too.
- Every other way to add a definition to the module gives the same error: `(defn Door.steal ...)`,
  `(deftype Door ...)`, which would add `Door.init`, or a macro that makes one of these. The order
  of the definitions and the file they are in make no difference.
- A module inside a sealed module is part of it. The sealed module can open it more than
  once. Outside it, `(defmodule Door.Hinge ...)` is an error.
- Sealing a module inside another one seals only the inner one. The outer module stays open, and
  counts as outside: it cannot name what is private in the inner one.
- A [macro](macros.md#where-a-name-comes-from) of the module can still use private names. But if
  it calls a parameter, as `` `(%f secret) `` does, `f` has to be a function, which gets
  the value of `secret`. If the caller passes a macro, or `set!` or `export`, that is an error, because those would get
  the name itself.
- A `defndynamic` of the module gives code to the macro that calls it, and that macro can take the
  code apart. So outside the module, the names in that code keep their meaning, except the private ones:
  using one gives the error `private: Door.secret`, also as a piece of a `Symbol.concat`. If the code needs a
  private name, make the `defndynamic` a macro: only the compiler sees the code that a macro makes.
- A macro that the module itself calls writes code in the module, as if you had written it
  there. So inside a sealed module, call only macros you trust.

Sealing protects names, not memory: a [raw pointer](memory.md#raw-memory) still reaches
all memory. For code that you do not trust, use [`include-safe`](safe-code.md) as well. That code cannot make or follow a raw pointer.

[`show`](data-types.md#show) keeps private types closed too: a type that is private in a sealed module shows as
`<Door.Key>`, also inside the module. Without `(sealed)`, private is about names only, and
`show` prints the fields of a private type for anyone who has a value.

## Offer

`(offer name ...)` lets [safe code](safe-code.md#what-it-can-call), the code of an `include-safe`, call functions that it could not call otherwise. Those are the
functions that reach the outside world, and those that make a value of a type that is private in a sealed module, with `init`, a variant or a setter such as `set-level`.
Put the `offer` in the module of the function, or at the top level with the name in full. It has no effect on other code.

```clojure
(include "std.slarp")
(include-safe "examples/plugin.slarp")

(defmodule Till
  (sealed)
  (private Till)
  (deftype Till [prefix (Array Byte)])
  (offer again)
  (defn open [name] (Till.init (String.from-cstr name)))   ; not for the plugin
  (defn again [till] (Till.init @(Till.prefix till)))      ; but this is: it needs a Till to begin with
  (defn note [till text] (do (String.print (Till.prefix till)) (println text))))

(defn main [] (let [till (Till.open "> ")] (Plugin.price &(Till.again &till) 10)))
```

## C functions

`(register puts (Fn [(Ptr Byte)] Int))` in a module `C` defines `C.puts`, and still
[calls](c.md#call-a-c-function) the C function `puts`. So does `(register C.puts ...)` at the top
level: without a string, the linker name is the part after the last dot. For a C function
with a dot in its name, write that name as a string.

`(export tick)` in a module `Timer` [lets C call](c.md#export-a-function) `Timer.tick`, as `tick`.
