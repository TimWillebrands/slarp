# Cheat sheet

The language on one page, and the most common mistakes. Slarp looks like Clojure and has the memory rules of Carp, but habits from both
will mislead you.

## Ask slarp

It is quicker than `grep`, and needs no file to start with:

```sh
slarp docs 'read a file' map          # what the docs have on each of these, whatever page it is on
slarp docs ownership.md#copy          # a part of a page, as links here have it. Without the # it prints the headings
slarp look 'Map.*' '*sort*'           # functions of the library: type, comment, place. * is any text
slarp look x.slarp 'Shop.*' total     # the same for what x.slarp defines and includes
slarp check x.slarp                   # errors with their fix, in milliseconds. Do it after every change
slarp eval x.slarp '(f 1)'            # what an expression gives, without a main
slarp test x.slarp                    # the functions called test-...
```

[The loop](start.md#the-loop) shows them at work.

## A program

It reads a file that its user names, adds up, sorts and prints. This is what most programs need.

```clojure
; How much there is of each thing, in a file with lines such as `nails 120`:  slarp stock.slarp FILE
(include "std.slarp")                      ; text, arrays, files. Read another file here, once
(include "map.slarp")                      ; Map: values that you look up by a text
(include "script.slarp")                   ; arguments, folders, other programs, say, die

(deftype Row [name (Array Byte) count Int])          ; a struct. A String is an (Array Byte)
(deftype Line Empty (Wrong [(Array Byte)]) (Good [(Array Byte) Int])) ; a sum type: one of these

(sig read-line (Fn [(Ref (Array Byte))] Line))       ; a sig is optional, and gives better errors
(defn read-line [line]
  (let [words (String.words line)]
    (cond (= (Array.length &words) 0) (Line.Empty)   ; test, value, ..., default
          (/= (Array.length &words) 2) (Line.Wrong (str "not a name and a number: " line))
          (match (String.to-int (Array.nth &words 1)) ; takes a Maybe apart
            (Maybe.Just n) (Line.Good @(Array.nth &words 0) n) ; @ copies
            (Maybe.Nothing) (Line.Wrong (str "not a number: " (Array.nth &words 1)))))))

(defn add-up [text]
  (let [total (Map.new)]
    (do (foreach [line &(String.lines text)]
          (match (read-line line)
            (Line.Empty) ()
            (Line.Wrong why) (die &why)              ; to stderr, and exit code 1
            ; update takes the map, and gives it back with f of what was there, or of 0
            (Line.Good name n) (set! total (Map.update total &name 0 (fn [sum] (+ sum n))))))
        total)))

(defn largest-first [total]
  (let [rows []]
    (do (for [i 0 (Map.size total)]
          (set! rows (Array.push-back rows (Row.init @(Array.nth (Map.keys total) i) @(Array.nth (Map.values total) i)))))
        (Array.sort &rows (fn [a b] (> @(Row.count a) @(Row.count b)))))))

(defn main [argc argv]
  (let [args (Script.begin argc argv)                ; without the name of the program
        text (if (= (Array.length &args) 0) (read-stdin) (read-text (Array.nth &args 0))) ; stops if it cannot
        out  (str "")]
    (do (foreach [row &(largest-first &(add-up &text))]
          (add! out (Row.name row) ": " (Row.count row) "\n"))
        (String.print &out)
        0)))                                         ; the exit code

; slarp test runs this for 1000 different a and b, and says the smallest that it is not true for
(defn test-add-up [a b]
  (= (Maybe.or (Map.get &(add-up &(str "nail " a "\n\nnail " b "\n")) &(str "nail")) 0) (+ a b)))
```

```sh
slarp stock.slarp stock.txt           # run it
slarp com stock.slarp -o stock        # or make an executable
```

## Everything else at once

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
  (private level)                          ; only Tank can name this one
  (def level 0)
  (defn fill [n] (set! level (+ level n))) ; inside, leave the prefix out
  (defn amount [] level)
  (defmacro twice [form]                   ; runs in the compiler, on code
    `(do %form %form)))                    ; ` is a template, % fills it in

(use Tank)                                 ; in this file, fill is Tank.fill

(defn main []
  (do (twice (fill 20))                    ; (do (fill 20) (fill 20))
      (print-int (Tank.amount))
      (println "")
      0))
```

```text
40
```

## Four characters that matter

| Write | Means |
| --- | --- |
| `x` | Use it. If it is an array, a closure, or holds one, this moves it: `x` is gone |
| `&x` | Lend it out: a `(Ref T)` |
| `@r` | Copy what `r` points to. A deep copy, if it owns memory |
| `@&x` | Copy `x` and keep it |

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

## Where the rest is

`slarp docs` and one of these words finds it too.

| To | Read |
| --- | --- |
| Close a file or give back a page when its owner goes | [Drop functions](ownership.md#run-code-when-a-value-is-dropped) |
| Run a file that you do not trust, and say what it can reach | [Safe code](safe-code.md) |
| Use all processors, without data races | [Threads and lanes](concurrency.md) |
| Use the graphics processor | [Shaders](gpu.md) |
| Do one instruction on many numbers | [Vectors](vectors.md) |
| Call C, or be called by it | [C](c.md) |
| Use raw memory, registers of a device and `asm` | [Raw memory and instructions](memory.md) |
| Work without an operating system | [Without an operating system](freestanding.md) |
| Read JSON, XML or patterns, draw a picture, use a network | [Modules](../modules/README.md) |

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
| `(defn main [argc argv] ...)` with only `argc` | `(Script.begin argc argv)`, or a `sig` for `main` | Nothing tells the type of a parameter that you do not use |
| `9223372036854775807` | `9223372036854775807i64` | A literal without a suffix has at most 18 digits |
| `(system "ls -l")` | `(run ls -l)`, with `process.slarp` | [A command is a value](library.md#running-programs), and no shell reads it |
| `(run ls dir)` for the String `dir` | `(run ls @&dir)` | A name in a command is a literal word. Only `@`, `&` and `(` start a Slarp expression |
| `(read-file "a.txt")` in safe code | `(Files.read files "a.txt")` | Safe code only has [what it is given](library.md#files-and-programs-for-safe-code) |
| `(= p q)` with pointers | `(Pointer.eq p q)`, `(Pointer.null? p)` | `=` is for numbers and `Bool` |
| `(- x)` | `(- 0 x)` for `Int`, `(- 0.0 x)` for `Float64` | `-` takes two arguments of the same type |
| `(+ 2u16 1)` | `(+ 2u16 1u16)` | A plain `1` is an `Int` |
| `(print-float 1.5f32)` | `(print-float (cast Float64 1.5f32))` | `print-float` takes a `Float64` |
| `` `(+ x 1) `` in a macro | `` `(+ %x 1) `` | Without `%` it is the name `x`, not the parameter |
| `` `(set! i (+ i 1)) `` in a macro, for the caller's `i` | `` `(set! %v (+ %v 1)) `` | A macro has its own names. Pass in what it should share |
| `(use M)` for a file you include | `(use M)` in that file | `use` is for one file, or one `defmodule` |

## Not there yet

- Targets with 32-bit addresses. Slarp is tested on arm64 macOS, arm64 Linux, x86-64 Linux and x86-64 Windows, and as [WebAssembly](webassembly.md),
  where a pointer still takes 8 bytes. It also makes [programs and libraries](commands.md#targets) for Macs with an Intel processor
- Calling a method on a type you did not name: `Point.x` and `Point.init` are not values,
  wrap them as `(fn [p] ...)`

## While you work

- A test with parameters is for what has to be true for every input: `(defn test-sort [xs] (sorted? &(sort xs)))`. It gets
  [1000 inputs](commands.md#tests-with-parameters) of those types, so you need no fuzzer in another language. Write these first: they find the empty
  array, the 0 and the last element that you forgot. A test that ends in `(= (f 1) 8)` says `got 7, wanted 8` with its line when it fails.
- One run gives the first error of [each function](errors.md#more-than-one). Fix all of them, then run it again. [The lines below
  an error](errors.md#what-the-compiler-knows) say which form is wrong, what was wanted there, and which names are like yours.
- Write `?` for an expression that you do not know yet, as in `(discount ? 10)`. `slarp check` then gives its type, your
  locals and [what fits](errors.md#holes). A `warning:` is about a [generic function](functions.md#generic-functions) that
  fails for a type that nothing uses yet.
- Do not work around an ownership error with `@&` before you read
  [what it means](ownership.md#when-the-compiler-says-no). A copy is right only if you need two values.
- If you make an executable, keep the `&&` in `slarp com x.slarp -o x && ./x`, or a failed compile runs the previous one.
- When it works, `slarp fmt x.slarp` lays it out and `slarp lint x.slarp` says [what can be simpler](style.md#what-lint-finds). Do not line anything up by hand.
