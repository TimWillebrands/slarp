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
| `(def x 1` | `unclosed bracket` |
| `)` | `unexpected character` |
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
```

```clojure
(include "tests/include/lonely.slarp")
```

```text
tests/include/lonely.slarp:2: error: sig without defn: lonely
```

```clojure
(include "tests/include/lonely.slarp") (defn lonely [xs] 1)
```

```text
tests/include/lonely.slarp:2: error: Array needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)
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
| `(use Pointer) (defn f [] (get "abc" 64))` | `not allowed in safe code: Pointer.get` |
| `(defn f [] (do (alloc 8) ()))` | `not allowed in safe code: alloc` |
| `(defn f [] (dealloc "abc"))` | `not allowed in safe code: dealloc` |
| `(defn f [] (write-bytes "abc"))` | `not allowed in safe code: write-bytes` |
| `(defn f [] (Pointer.null))` | `not allowed in safe code: Pointer.null` |
| `(defn f [] (cmd-get 1))` | `not allowed in safe code: cmd-get` |
| `(defn f [] (cmd-more 1))` | `not allowed in safe code: cmd-more` |
| `(defn f [] (pipe-fd 1))` | `not allowed in safe code: pipe-fd` |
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
| `(defn f [] (do (String.print &[\a]) (assert true "no") (panic "no")))` | accepted |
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
| `(defn f [] (Files.Files.init 3i32 true))` | `private: Files.Files` |
| `(defn f [files] (Files.Files.set-writable files true))` | `private: Files.Files` |
| `(defn f [files] @(Files.Files.directory files))` | `private: Files.Files` |
| `(defn f [files] (Files.enter files &[] 0 &[]))` | `private: Files.enter` |
| `(defmodule Files (defn mine [] (Files.init 3i32 true)))` | `sealed: Files` |
| `(defn f [] (Programs.any))` | `not allowed in safe code: Programs.any` |
| `(defn f [] (Programs.Programs.init []))` | `private: Programs.Programs` |
| `(defn f [files] (Files.read files "a"))` | accepted |
| `(defn f [files path] (try [d (Files.under files path) r (Files.read-only &d)] (Files.write &r "a" &[])))` | accepted |
| `(defn f [programs] (try [some (Programs.only programs (sh ls -l))] (Programs.output &some (sh ls -l x))))` | accepted |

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
