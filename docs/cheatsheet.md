# Cheat sheet

The whole language in one program, then what goes wrong most. Slarp looks like
Clojure and thinks like Carp, but it is neither: habits from both will mislead you.

## Everything at once

```clojure
(include "std.slarp")                      ; read another file here, once
(register c-abs (Fn [Int] Int) "labs")     ; a C function and its real name
(def calls 0)                              ; mutable global
(def table (static Int 8))                 ; 8 zeroed Ints, table : (Ptr Int)

(deftype Point [x Int y Int])              ; struct
(deftype Shape Dot (Circle [Point Int]))   ; sum type

(sig area (Fn [(Ref Shape)] Int))          ; types are optional
(defn area [s]
  (match-ref s                             ; look inside, without taking it
    (Shape.Circle _ r) (* 3 (* @r @r))     ; r : (Ref Int)
    (Shape.Dot) 0))

(defn adder [n] (fn [x] (+ x n)))          ; closure, n is copied in
(defn last [xs]                            ; generic
  (Array.nth xs (- (Array.length xs) 1)))

(defn main []
  (let [i 0 p (Point.init 1 2) xs [1 2 3]] ; let binds pairs, in order
    (do                                    ; more than one expression: do
      (while (< i 3) (set! i (+ i 1)))
      (when (> i 2) (set! calls (+ calls 1)))
      (Pointer.set! table 0 (c-abs -5))
      (set! xs (Array.push-back xs 4))     ; takes the array, returns it
      (Point.set-x! &p 10)                 ; in place
      (print-int (cond (= i 0) 100         ; test, value, ..., default
                       (= i 3) 200
                       300))
      (println "")
      (print-int (+ @(last &xs) (+ @(Point.x &p) ((adder 1) (Pointer.get table 0)))))
      (println "")
      (print-int (area &(Shape.Circle p 2)))
      (println "")
      0)))
```

```text
200
20
12
```

## Modules and macros

```clojure
(include "std.slarp")

(defmodule Tank                            ; its names are Tank.fill, Tank.amount, ...
  (private level)                          ; only Tank can name this one
  (def level 0)
  (defn fill [n] (set! level (+ level n))) ; inside, leave the prefix out
  (defn amount [] level)
  (defmacro twice [form]                   ; runs in the compiler, on code
    `(do %form %form)))                    ; ` is a template, % fills it in

(use Tank)                                 ; in this file, fill is Tank.fill

(defn main []
  (do (twice (fill 20))                    ; (do (fill 20) (fill 20))
      (for [i 0 3] (fill i))               ; library macros: for foreach unless ->
      (print-int (Tank.amount))
      (println "")
      0))
```

```text
43
```

[Modules](modules.md) and [Macros](macros.md) have the rules.

## Four characters that matter

| Write | Means |
| --- | --- |
| `x` | Use it. If it is an array, a closure, or holds one, this moves it: `x` is gone |
| `&x` | Lend it out: a `(Ref T)` |
| `@r` | Copy what `r` points to. A deep copy, if it owns memory |
| `@&x` | Copy `x` and keep it |

## What trips you up

| You write | It should be | Because |
| --- | --- | --- |
| `(+ a b c)` | `(+ a (+ b c))` | Operators take two arguments. So do `and` and `or` |
| `(let [x 1] (f x) x)` | `(let [x 1] (do (f x) x))` | A body is one expression, also in `defn`, `fn`, `when` and `while` |
| `(if c x)` | `(when c x)` | `if` always has two branches. `when` returns `()` |
| `(cond a 1 :else 2)` | `(cond a 1 2)` | The default is just the last expression |
| `(Array.each xs f)` | `(Array.each &xs f)` | It wants a reference. The compiler says `expected (Ref ...)` |
| `(fn [x] (+ x 1))` in `Array.map` | `(fn [x] (+ @x 1))` | Elements arrive as references |
| `(set! n (+ n 1))` in a `fn` | `Array.reduce`, or a loop | A closure has its own copy, and cannot change it |
| `(Array.push-back xs 4)` | `(set! xs (Array.push-back xs 4))` | It takes the array and gives it back |
| `(match &s ...)` | `(match-ref &s ...)` | `match` takes a value apart |
| `(Maybe.Nothing)` | `(MaybeInt.Nothing)` | Types cannot be generic, functions can |
| `(println s)` with a `String` | `(String.print &s)` | A literal is a C string, a `String` is an `(Array Byte)` |
| `(set! a 1)` with `a` a parameter | `(let [b a] ...)`, then `set!` `b` | Parameters do not change |
| `"%d"` or `(str n)` | `print-int`, `Int.to-string` | There is no formatting |
| `(- x)` | `(- 0 x)` | `-` takes two arguments. `-1` is a literal |
| `` `(+ x 1) `` in a macro | `` `(+ %x 1) `` | Without `%` it is the name `x`, not the parameter |
| `` `(set! i (+ i 1)) `` in a macro, for the caller's `i` | `` `(set! %v (+ %v 1)) `` | A macro has its own names. Pass in what it should share |
| `(use M)` for a file you include | `(use M)` in that file | `use` is for one file, or one `defmodule` |

## Not there yet

- Generic data types, so no `(Maybe a)`
- Floats, and integers other than `Int` (64-bit) and `Byte`
- Structs with references in them, closures that capture references
- 32-bit targets. It is tested on arm64 macOS and arm64 Linux
- Calling a method on a type you did not name: `Point.x` and `Point.init` are not values,
  wrap them as `(fn [p] ...)`

## For agents

- Compile early: `./slarp x.slarp -o build/x && build/x; echo $?`. Keep the `&&`, or a
  failed compile runs the previous executable.
- The compiler stops at the first error. Its line is that of the enclosing form, so
  look inside that form.
- Do not guess a library function. [Library](library.md) lists all of them.
- Do not work around an ownership error with `@&` before you read
  [what it means](ownership.md#when-the-compiler-says-no). A copy is right only if you need two values.
- `build/slarpc < x.slarp > /dev/null` only checks a file. Run it from the directory of
  the file, and set `SLARP_STD` to `std/` if it includes the library.
