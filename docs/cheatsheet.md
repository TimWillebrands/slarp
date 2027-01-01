# Cheat sheet

The whole language in one program, and then the most common mistakes. Slarp looks like
Clojure and has the memory rules of Carp, but habits from both will mislead you.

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

`(include-safe "plugin.slarp")` includes a file you do not trust. That code cannot use C or raw pointers, cannot open your
modules, and can do [nothing in the outside world](safe-code.md) except print. You pass it what else it may use, as a value:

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
that is dropped: at the end of its scope, when it is replaced, or together with the value that holds it. The call does not
happen for a variable that was moved, nor after `exit` or `panic`. Put the `implement` next to the `deftype`. You cannot copy a `File`, or
a value that holds one, with `@`. [Read more](ownership.md#run-code-when-a-value-is-dropped).

## Fields and operators

`(.x p)` is a copy of field `x` of a struct, or of what a reference points at. The type of `p` has to be known there, so give a parameter a
`sig`. `(implement + Vec2 Vec2.add)` makes `(+ a b)` work for a type of yours, and `(implement swizzle Vec2 Vec2.of)` makes `(.yx v)` work.
With `(include "parts.slarp")`, `(defparts Vec2 Float32 [x y])` writes `+`, `-`, `*` and `/` for you.
[Read more](data-types.md#operators).

## Numbers

`42` is an `Int`, `1.5` a `Float64`, `0xFF` an `Int` in hexadecimal. Pick the width with a
suffix, as in `-7i16`, `255u8`, `42u32` or `1.5f32`. Arithmetic takes two of the same type, and so
do `bit-and`, `bit-or`, `bit-xor`, `bit-shift-left` and `bit-shift-right`. `bit-not` takes one.
Use `(+ (cast Float64 n) 0.5)` to add half to an integer.
[All widths and conversions](numbers.md).

## All processors

[Threads and lanes](concurrency.md), with `(include "threads.slarp")`. A program with a data race does not compile. Try this before a shader:
[the comparison](concurrency.md#vectors-lanes-or-a-shader) says why.

| Write | For |
| --- | --- |
| `(Lanes.each n (fn [i] ...))` | `f` for each number, on all processors. The `fn` can only read what it captured |
| `(Lanes.map &xs f)` | `Array.map` on all processors |
| `(Lanes.split! &xs 64 (fn [part i] ...))` | Change an array in parts of 64 elements, each for one lane |
| `(Lanes.sum n 64 (fn [from to] ...) (fn [a b] (+ a b)))` | A total for each part, and one of those. The same answer on any number of processors |
| `(Thread.spawn (fn [] ...))`, `(Thread.join t)` | Work that goes on by itself. What the `fn` captured moves there |
| `(let [mine (Channel.share &c)] (Thread.spawn (fn [] (Channel.send! &mine x))))` | A queue between threads. Each thread has its own `share` |
| `(Lock.with! &l (fn [x] ...))` | A value that one thread at a time can use |

## Shaders

A function can run on the graphics processor, and still be called by the rest of the program and by a test. It has no arrays, text or
closures there. [Read more](gpu.md).

```clojure
(include "std.slarp")
(include "gpu/device.slarp")
(use Gpu)

(defkernel scale! [64 1 1] [xs (Ptr Float32) by Float32]     ; groups of 64 calls, and the arguments
  (let [i (id-x)] (Pointer.set! xs i (* by (Pointer.get xs i)))))

(defn main []
  (let [device (Gpu.open) xs (memory! device Float32 640)]
    (do (for [i 0 640] (Pointer.set! (.here &xs) i (cast Float32 i)))
        (start! device)
        (dispatch! device scale! [10 1 1] (.there &xs) 0.5f32)  ; ten groups
        (finish! device)
        (println-show (Pointer.get (.here &xs) 639))
        0)))
```

```text
319.5
```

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

For the rules, see [C](c.md) and [Raw memory and instructions](memory.md). For a program without a system, see [Without an operating system](freestanding.md).

## Common mistakes

| You write | It should be | Because |
| --- | --- | --- |
| `(+ a b c)` | `(+ a (+ b c))` | Operators take two arguments. So do `and` and `or` |
| `(let [x 1] (f x) x)` | `(let [x 1] (do (f x) x))` | A body is one expression, also in `defn`, `fn`, `when` and `while` |
| `(if c x)` | `(when c x)` | `if` always has two branches. `when` returns `()` |
| `(cond a 1 :else 2)` | `(cond a 1 2)` | The default is the last expression |
| `(Array.each xs f)` | `(Array.each &xs f)` | It wants a reference. The compiler says `expected (Ref ...)` |
| `(fn [x] (+ x 1))` in `Array.map` | `(fn [x] (+ @x 1))` | Elements arrive as references |
| `(set! n (+ n 1))` in a `fn` | `Array.reduce`, or a loop | A closure has its own copy, and cannot change it |
| `(Array.aset! xs i (f i))` in `Lanes.each` | `(Lanes.make n f)`, or `Lanes.split!` | Lanes can only read what they share. The compiler says `data race` |
| `(set! total (+ total n))` in a lane | `Lanes.sum` | A `fn` cannot change what it captured, and a global is shared. Each part gets a total of its own |
| `(dispatch! device f [1000 1 1] ...)` for 1000 calls | `[16 1 1]`, and `(when (< (id-x) 1000) ...)` in the shader | It counts groups, here of 64 calls |
| `&xs`, for a shader | `(.there &m)`, with `m` from `memory!` | A shader has no arrays, and only reaches memory of the device |
| `(fn [] (Array.length &xs))`, and then `xs` | `(let [r &xs] (fn [] (Array.length r)))` | The first moves `xs` into the closure, the second [borrows](ownership.md#hold-a-reference) |
| `(let [v (view &a) b ...] (set! v (view &b)))` | Declare `b` before `v` | A variable can only borrow from one that was declared before it |
| `(View.set-text! &v r)` | `(set! v (View.set-text v r))` | No setter with `!` for a field that is a reference |
| `(Array.push-back xs 4)` | `(set! xs (Array.push-back xs 4))` | It takes the array and gives it back |
| `(match &s ...)` | `(match-ref &s ...)` | `match` takes a value apart |
| `Maybe.Nothing` | `(Maybe.Nothing)` | You make a variant without fields with a call too |
| `(let [m (Maybe.Nothing)] ...)` | `(the (Maybe Int) (Maybe.Nothing))` | Only needed if nothing else tells the type of what could be in it. The same goes for `[]` |
| `(deftype Node [next (Maybe Node)])` | `(deftype Node [next (Array Node)])` | A `Maybe` holds its value directly, so `Node` would be infinitely large |
| `(sig f (Fn [Maybe] Int))` | `(sig f (Fn [(Maybe a)] Int))` | A generic type needs its arguments |
| `(return (Result.Err e))`, or an exception | `(try [x (f)] body)` | Nothing returns early. `try` writes the `match` that passes an `Err` on |
| `(println s)` with a `String` | `(String.print &s)` | A literal is a C string, a `String` is an `(Array Byte)` |
| `(set! ys (Point.ys p))`, to take it out of a local | `(set! ys (replace! (Point.ys &p) []))` | You cannot move a field out of a local. [`replace!`](ownership.md#take-something-out) puts `[]` in its place and gives you the old value, without a copy |
| `(set! a 1)` with `a` a parameter | `(let [b a] ...)`, then `set!` `b` | Parameters do not change |
| `"%d"`, `(format ...)` | `(str "n is " n)` | [`str`](data-types.md#str) makes one `String` of any number of values. `(Float64.to-string x 2)` writes a float with 2 decimals |
| `(show xs)` | `(show &xs)` | Without the `&`, `show` would use up the array. Only a value that owns nothing can go without it, as in `(show 5)` |
| `(system "ls -l")` | `(run ls -l)`, with `process.slarp` | [A command is a value](library.md#running-programs), and no shell reads it |
| `(run ls dir)` for the String `dir` | `(run ls @&dir)` | A name in a command is a literal word. Only `@`, `&` and `(` start a Slarp expression |
| `(read-file "a.txt")` in safe code | `(Files.read files "a.txt")` | Safe code only has [what it is given](library.md#files-and-programs-for-safe-code) |
| `(= p q)` with pointers | `(Pointer.eq p q)`, `(Pointer.null? p)` | `=` is for numbers and `Bool` |
| `(- x)` | `(- 0 x)` for `Int`, `(- 0.0 x)` for `Float64` | `-` takes two arguments of the same type |
| `(+ 2u16 1)` | `(+ 2u16 1u16)` | A plain `1` is an `Int` |
| `(* v 2)` with `v` a `Float32x4` | `(* v (Float32x4.splat 2f32))` | Both sides are vectors |
| `(< v w)`, `(if (= v w) ...)` with vectors | `(Float32x4.lt v w)`, `(if (Boolx4.all (Float32x4.eq v w)) ...)` | A comparison of vectors gives an answer for each lane. `=` and `if` need one answer |
| `(Float32x4.lane v i)` | `(Float32x4.store! &xs 0 v)`, then `(Array.nth &xs i)` | The number of a lane is a literal |
| `(Pointer.get p 0)` in a loop that waits for a device | `(Pointer.get-volatile p 0)` | The compiler reads it only once, and reuses the answer |
| `(export f)` for `(defn f [x] x)` | A `sig` for `f` | C needs one type |
| `(print-float 1.5f32)` | `(print-float (cast Float64 1.5f32))` | `print-float` takes a `Float64` |
| `` `(+ x 1) `` in a macro | `` `(+ %x 1) `` | Without `%` it is the name `x`, not the parameter |
| `` `(set! i (+ i 1)) `` in a macro, for the caller's `i` | `` `(set! %v (+ %v 1)) `` | A macro has its own names. Pass in what it should share |
| `(use M)` for a file you include | `(use M)` in that file | `use` is for one file, or one `defmodule` |

## Not there yet

- Targets with 32-bit addresses. Slarp is tested on arm64 macOS, arm64 Linux, x86-64 Linux and x86-64 Windows, and as [WebAssembly](webassembly.md),
  where a pointer still takes 8 bytes. It also makes [programs and libraries](commands.md#targets) for Macs with an Intel processor
- Calling a method on a type you did not name: `Point.x` and `Point.init` are not values,
  wrap them as `(fn [p] ...)`

## For agents

- Look a name up with `./slarp look x.slarp 'Array.*' Shop.total`, not with `grep`. It searches the file and everything it includes, and gives
  the full name, type, place, comment and [what the function reaches](commands.md#look): C functions, raw memory. It also works on a file of `modules/`, and on one
  with an error in it.
- Work in [the loop](start.md#the-loop): `./slarp check x.slarp` for errors with their fix, `./slarp sigs x.slarp` for the types
  that were inferred, `./slarp eval x.slarp '(f 1)'` to try a function without a `main`, `./slarp test x.slarp` for the
  functions called `test-...`. A test that ends in `(= (f 1) 8)` says `got 7, wanted 8` with its line when it fails.
- Then run it: `./slarp x.slarp; echo $?`. If you make an executable, keep the `&&` in
  `./slarp com x.slarp -o build/x && build/x`, or a failed compile runs the previous one.
- When it works, `./slarp fmt x.slarp` lays it out and `./slarp lint x.slarp` says [what can be simpler](style.md#what-lint-finds). Do not line anything up by hand.
- One run gives the first error of [each function](errors.md#more-than-one). Fix all of them, then run it again. [The lines below
  an error](errors.md#what-the-compiler-knows) say which form is wrong, what was wanted there, and which names are like yours.
- Write `?` for an expression that you do not know yet, as in `(discount ? 10)`. `./slarp check` then gives its type, your
  locals and [what fits](errors.md#holes).
- Do not guess a library function. `look` finds it, and [Library](library.md) lists all of them.
- Do not work around an ownership error with `@&` before you read
  [what it means](ownership.md#when-the-compiler-says-no). A copy is right only if you need two values.
- `./slarp check x.slarp` takes milliseconds. Do it after every change. A `warning:` means that a [generic function](functions.md#generic-functions)
  fails for a type that nothing uses yet. Fix the function, or make its `sig` narrower if it promises more than you mean.
