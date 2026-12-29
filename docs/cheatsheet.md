# Cheat sheet

The whole language in one program, then what goes wrong most. Slarp looks like
Clojure and thinks like Carp, but it is neither: habits from both will mislead you.

## Everything at once

```clojure
(include "std.slarp")                      ; read another file here, once
(register c-abs (Fn [Int] Int) "llabs")    ; a C function and its real name
(def calls 0)                              ; mutable global
(def table (static Int 8))                 ; 8 zeroed Ints, table : (Ptr Int)

(deftype Point [x Int y Int])              ; struct
(deftype Shape Dot (Circle [Point Int]))   ; sum type
(deftype (Pair a b) [first a second b])    ; generic, as (Pair Int Bool)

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
  (sealed)                                 ; nobody can open or extend it elsewhere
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

`(include-safe "plugin.slarp")` includes a file you do not trust. That code cannot use C or raw pointers, cannot get into your
modules, and can reach [nothing of the outside world](safe-code.md), except that it can print. What it may use, it gets as a value:

```clojure
(include "std.slarp")
(include "system.slarp")                   ; Files and Programs
(include-safe "examples/summary-plugin.slarp")

(defn main []                              ; in the plugin: (Files.read files "today.txt")
  (match (try [notes (Files.open "examples/notes")] (Plugin.look &notes))
    (Result.Ok line) (do (String.print &line) (println "") 0)
    (Result.Err why) (do (println-show &why) 1))) ; such as (System.Problem.Missing "today.txt")
```

In safe code, a use of `read-file`, `run`, `env-get`, `Files.open` or anything else that reaches the outside world is an error, also through a
function of yours. `(offer f)` in trusted code allows `f`.

## Four characters that matter

| Write | Means |
| --- | --- |
| `x` | Use it. If it is an array, a closure, or holds one, this moves it: `x` is gone |
| `&x` | Lend it out: a `(Ref T)` |
| `@r` | Copy what `r` points to. A deep copy, if it owns memory |
| `@&x` | Copy `x` and keep it |

## Drop functions

`(implement drop File File.close)` calls `File.close`, a `(Fn [(Ref File)] Unit)`, once for every `File`
that is dropped: at the end of its scope, when it is replaced, or together with what it is in. The call does not
happen for a variable that was moved, and not after `exit` or `panic`. The `implement` stands next to the `deftype`. A `File`, and
what holds one, cannot be copied with `@`. [More](ownership.md#run-code-when-a-value-is-dropped).

## Numbers

`42` is an `Int`, `1.5` a `Float64`, `0xFF` an `Int` in hexadecimal. Pick the width with a
suffix, as in `-7i16`, `255u8`, `42u32` or `1.5f32`. Arithmetic takes two of the same type, and so
do `bit-and`, `bit-or`, `bit-xor`, `bit-shift-left` and `bit-shift-right`. `bit-not` takes one.
Use `(+ (cast Float64 n) 0.5)` to add half to an integer.
[All widths and conversions](numbers.md).

## Vectors

`Float32x4` holds four `Float32`, in one register. `Bytex16`, `Int32x4`, `Float64x2` and [the others](vectors.md#the-types) work the same.

```clojure
(include "std.slarp")

(defn scale! [xs by]                       ; every element times `by`, in place
  (let [i 0 n (Array.length xs) all (Float32x4.splat by)] ; by, by, by, by
    (do (while (<= (+ i 4) n)
          (do (Float32x4.store! xs i (* (Float32x4.load xs i) all))
              (set! i (+ i 4))))
        (while (< i n)                     ; the rest, one by one
          (do (Array.aset! xs i (* @(Array.nth xs i) by)) (set! i (+ i 1)))))))

(defn main []
  (let [xs [1f32 2f32 3f32 4f32 5f32] v (Int32x4.init 1i32 -2i32 3i32 -4i32)]
    (do (scale! &xs 2f32)
        (println-show &xs)
        (println-show (Int32x4.lt v (Int32x4.splat 0i32)))       ; a mask, a Bool for each lane
        (println-show (Boolx4.any (Int32x4.gt v (Int32x4.splat 5i32)))) ; one Bool, for an if
        0)))
```

```text
[2.0 4.0 6.0 8.0 10.0]
(Boolx4 false true false true)
false
```

## Hardware and C

```clojure
(def device (static UInt32 4))             ; or (Pointer.at UInt32 0x09000000)
(def page (static Byte 4096 4096))         ; the last is what its address is a multiple of

(defn tick [] (Pointer.get-volatile device 0)) ; happens each time
(export tick "timer_tick")                 ; C can call this one

(defn main []
  (do (Pointer.set-volatile! device 1 1u32)
      (asm "dsb sy")                       ; instructions of one processor
      (asm "add $0, $1, #1" "=r,r" -1)))   ; an Int in, an Int out
```

[C and raw memory](c.md) has the rules, [Without an operating system](freestanding.md) the rest.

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
| `(fn [] (Array.length &xs))`, and then `xs` | `(let [r &xs] (fn [] (Array.length r)))` | The first moves `xs` into the closure, the second [borrows](ownership.md#hold-a-reference) |
| `(let [v (view &a) b ...] (set! v (view &b)))` | Declare `b` before `v` | A variable can only borrow from what is older |
| `(View.set-text! &v r)` | `(set! v (View.set-text v r))` | No setter with `!` for a field that is a reference |
| `(Array.push-back xs 4)` | `(set! xs (Array.push-back xs 4))` | It takes the array and gives it back |
| `(match &s ...)` | `(match-ref &s ...)` | `match` takes a value apart |
| `Maybe.Nothing` | `(Maybe.Nothing)` | A variant without fields is still made by a call |
| `(let [m (Maybe.Nothing)] ...)` | `(the (Maybe Int) (Maybe.Nothing))` | Only if nothing else says what could be in it, as for `[]` |
| `(deftype Node [next (Maybe Node)])` | `(deftype Node [next (Array Node)])` | A `Maybe` holds its value directly, so `Node` would be infinitely large |
| `(sig f (Fn [Maybe] Int))` | `(sig f (Fn [(Maybe a)] Int))` | A generic type needs its arguments |
| `(return (Result.Err e))`, or an exception | `(try [x (f)] body)` | Nothing returns early. `try` writes the `match` that passes an `Err` on |
| `(println s)` with a `String` | `(String.print &s)` | A literal is a C string, a `String` is an `(Array Byte)` |
| `(set! ys (Point.ys p))`, to take it out of a local | `(set! ys (replace! (Point.ys &p) []))` | You cannot leave a hole. [`replace!`](ownership.md#take-something-out) puts `[]` there and gives you the old value, without a copy |
| `(set! a 1)` with `a` a parameter | `(let [b a] ...)`, then `set!` `b` | Parameters do not change |
| `"%d"` or `(str n)` | `(show n)`, `(println-show &x)` | There is no formatting. [`show`](data-types.md#show) gives a value of any type as a `String` |
| `(show xs)` | `(show &xs)` | Without the `&`, `show` would use up the array. Only a value that owns nothing can go without it, as in `(show 5)` |
| `(system "ls -l")` | `(run ls -l)`, with `process.slarp` | [A command is a value](library.md#running-programs), and no shell reads it |
| `(run ls dir)` for the String `dir` | `(run ls @&dir)` | A name in a command is that word. Slarp starts at `@`, `&` or `(` |
| `(read-file "a.txt")` in safe code | `(Files.read files "a.txt")` | Safe code only has [what it is given](library.md#files-and-programs-for-safe-code) |
| `(= p q)` with pointers | `(Pointer.eq p q)`, `(Pointer.null? p)` | `=` is for numbers and `Bool` |
| `(- x)` | `(- 0 x)` for `Int`, `(- 0.0 x)` for `Float64` | `-` takes two arguments of the same type |
| `(+ 2u16 1)` | `(+ 2u16 1u16)` | A plain `1` is an `Int` |
| `(* v 2)` with `v` a `Float32x4` | `(* v (Float32x4.splat 2f32))` | Both sides are vectors |
| `(< v w)`, `(if (= v w) ...)` with vectors | `(Float32x4.lt v w)`, `(if (Boolx4.all (Float32x4.eq v w)) ...)` | Each lane has its own answer. `=` and `if` have one |
| `(Float32x4.lane v i)` | `(Float32x4.store! &xs 0 v)`, then `(Array.nth &xs i)` | The number of a lane is a literal |
| `(Pointer.get p 0)` in a loop that waits for a device | `(Pointer.get-volatile p 0)` | The compiler reads it once, and then knows the answer |
| `(export f)` for `(defn f [x] x)` | A `sig` for `f` | C needs one type |
| `(print-float 1.5f32)` | `(print-float (cast Float64 1.5f32))` | `print-float` takes a `Float64` |
| `` `(+ x 1) `` in a macro | `` `(+ %x 1) `` | Without `%` it is the name `x`, not the parameter |
| `` `(set! i (+ i 1)) `` in a macro, for the caller's `i` | `` `(set! %v (+ %v 1)) `` | A macro has its own names. Pass in what it should share |
| `(use M)` for a file you include | `(use M)` in that file | `use` is for one file, or one `defmodule` |

## Not there yet

- Targets with 32-bit addresses. Slarp is tested on arm64 macOS, arm64 Linux, x86-64 Linux and x86-64 Windows, and as [WebAssembly](webassembly.md), where a pointer still takes 8 bytes. It also makes
  [programs and libraries](start.md#for-another-system) for Macs with an Intel processor
- Calling a method on a type you did not name: `Point.x` and `Point.init` are not values,
  wrap them as `(fn [p] ...)`

## For agents

- Look a name up with `./slarp look x.slarp 'Array.*' Shop.total`, not with `grep`. It searches the file and all it includes, and gives
  the full name, type, place, comment and [what it reaches](start.md#look): C functions, raw memory. It also takes a file of `modules/`, and one
  with an error in it.
- Work in [the loop](start.md#the-loop): `./slarp check x.slarp` for errors with their fix, `./slarp sigs x.slarp` for the types
  that were inferred, `./slarp eval x.slarp '(f 1)'` to try a function without a `main`, `./slarp test x.slarp` for the
  functions called `test-...`. A test that ends in `(= (f 1) 8)` says `got 7, wanted 8` with its line when it fails.
- Then run it: `./slarp x.slarp; echo $?`. If you make an executable, keep the `&&` in
  `./slarp com x.slarp -o build/x && build/x`, or a failed compile runs the previous one.
- One run gives the first error of [each function](errors.md#more-than-one). Repair all of them, then run it again. Read the lines below
  an error: [they say](errors.md#what-the-compiler-knows) which form is wrong, what was wanted there, and the names that are like yours.
- Write `?` for an expression that you do not know yet, as in `(discount ? 10)`. `./slarp check` then gives its type, your
  locals and [what fits](errors.md#holes).
- Do not guess a library function. `look` finds it, and [Library](library.md) lists all of them.
- Do not work around an ownership error with `@&` before you read
  [what it means](ownership.md#when-the-compiler-says-no). A copy is right only if you need two values.
- `./slarp check x.slarp` takes milliseconds. Do it after every change. A `warning:` is about a [generic function](functions.md#generic-functions) that
  is wrong for a type that nothing uses yet. Repair it, unless its `sig` says more than you mean.
