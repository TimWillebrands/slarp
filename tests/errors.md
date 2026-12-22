# What the compiler rejects

These are tests: `./nob.slarp test` runs every program here. Most have to be rejected, with exactly
this message on this line. A few have to be accepted, because a rule may not be stricter
than needed.

Every block of Slarp is a whole program, followed by its error. A block with `___` in it is a
frame: each row of the table after it is a program of its own, with `___` replaced by the
first column. The error is on that line.

## Forms

What the reader and the top level do not take. The first line may be for the system, no other.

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
| `(sig f Int)` | `expected (Fn [args] ret)` |
| `(sig f (Fn [Unit] Int))` | `bad type` |
| `(sig f (Fn [] (Ptr Unit)))` | `bad type` |
| `(sig f (Fn [] Int))` | `sig without defn: f` |
| `(def f 1) (defn f [] 1)` | `already defined: f` |
| `(defn f [x] x) (defn f [y] y)` | `already defined: f` |
| `(defn f x 1)` | `bad parameters` |
| `(sig f (Fn [] Int)) (defn f [x] 1)` | `parameters do not match sig` |
| `(sig f (Fn [] Int)) (defn f [] 1) (defn f [] 1)` | `already defined: f` |
| `(sig f (Fn [] (Ptr Byte))) (defn f [] "\q")` | `unknown string escape` |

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

```clojure
___
```

| Program | Error |
| --- | --- |
| `(defn decimals [] (do 1e+1 1.0E-2f32 1f64 0.1 3.14f32))` | accepted |
| `(deftype Float32 T)` | `already defined: Float32` |
| `(deftype UInt8 T)` | `already defined: UInt8` |
| `(deftype Floats [x Float32 y Float64])` | accepted |
| `(defn bad [] (+ 1.0 1))` | `expected Float64, got Int` |
| `(defn bad [] (cast Int "x"))` | `expected a number, got (Ptr Byte)` |
| `(defn bad [x] (do (cast Bool 1) x))` | `expected a number, got Bool` |
| `(defn bad [x] (do (mod 1f32 2f32) x))` | `mod needs integers` |
| `(defn good [x] (do (cast UInt32 1) (mod 1i32 2i32) x))` | accepted |
| `(defn bad [] (mod 1f32 2f32))` | `mod needs integers` |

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
| `(do [r] 0)` | `cannot store in an array: (Ref (Array Int))` |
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

The variants of a sum overlap, so replacing one is no better than moving it while a reference
points inside, even when it owns nothing.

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

## Closures

As above, `a : (Array Int)` is owned, `r` is a reference and `n` an `Int`.

```clojure
(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
(sig use (Fn [(Ref (Array Int))] Int)) (defn use [r] 0)
(sig eat (Fn [(Array Int)] Int)) (defn eat [a] 0)
(sig call (Fn [(Fn [] Int)] Int)) (defn call [g] (g))
(sig once (Fn [(Fn [Int] Int)] Int)) (defn once [g] (g 1))
(sig get (Fn [(Array Int)] (Fn [] (Ref Int)))) (defn get [a] (the (Fn [] (Ref Int)) (fn [] (Array.nth &a 0))))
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
| `(call (fn [] (use r)))` | `cannot capture a reference: r` |
| `(let [e (Array.nth &a 0)] (call (fn [] @e)))` | `cannot capture a reference: e` |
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
| `(let [g (get a) e (g)] (do (set! g (get [1])) @e))` | `still borrowed: g` |
| `(let [g (get a) e (g)] (+ (eat [(once (fn [x] @((get [x])))) 2]) (+ (call (fn [] @(g))) @e)))` | `still borrowed: g` |
| `@(let [g (get a)] (g))` | `reference outlives the value it borrows` |
| `(call (fn [] @((the (Fn [(Array Int)] (Ref Int)) (fn [x] (Array.nth &x 0))) [1])))` | `reference outlives the value it borrows` |
| `(let [use 1] (use r))` | `expected a function, got Int` |
| `(let [if (the (Fn [Bool Int Int] Int) (fn [x y z] 7))] (if c 1 true))` | `expected Int, got Bool` |

## Data types

```clojure
___
```

| Program | Error |
| --- | --- |
| `(def x (static (Fn [] Int) 4))` | `needs an owner, cannot be used here: (Fn [] Int)` |
| `(deftype T [x T])` | `type must be defined earlier, or used through Array: T` |
| `(deftype T [x (Ref Int)])` | `bad type` |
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
| `(deftype (T a) [x (Ref a)])` | `bad type` |
| `(sig f (Fn [(Array (Ref Int))] Int)) (defn f [m] 0)` | `bad type` |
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

## Inference

Without a `sig` there is no code generation to report first, so inference does.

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
| `(defn main [] (let [xs [] y 1] (Array.length &(Array.push-back xs &y))))` | `bad type: (Array (Ref Int))` |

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
x.slarp:2: error: bad type: (Fn [(Ref Int)] (Ref (Ref Int)))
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

```text
x.slarp:4: error: bad type: (Fn [(Ref Int)] (Array (Ref Int)))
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

Not widened or narrowed.

```clojure
___
```

| Program | Error |
| --- | --- |
| `(sig f (Fn [a] (Array (Ref a))))` | `bad type` |
| `(register f (Fn [a] Int))` | `bad type` |
| `(sig main (Fn [a] Int)) (defn main [x] 0)` | `cannot infer type, use the` |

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

`alloc` and `dealloc` are inferred, but have to come out concrete.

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
| `(register slarp.f (Fn [] Int))` | `linker name is reserved: slarp.f` |

```clojure
(register a (Fn [] Int) "f")
(register f (Fn [Int] Int))
```

```text
x.slarp:2: error: registered with another type than: a
```

## main

It is called by the system, whatever inference makes of it.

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
