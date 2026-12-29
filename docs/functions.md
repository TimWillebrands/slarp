# Functions

## Types are inferred

You can leave out every type. The compiler infers them from what the body does with each
parameter, and from what it returns.

`(defn double [x] (* x 2))` must be a `(Fn [Int] Int)`, because `2` is an `Int`
and both operands must have the same type. With `2.0` it takes and returns a `Float64`.
With `(* x x)` it works for any numeric type.

Write a `sig` where it helps the reader, for example on the functions that other files use, or where
it gives a better error. The compiler rejects a body that does not match its `sig`.

```clojure
(sig shout (Fn [Int] Bool))
(defn shout [n] (+ n 1))
```

```text
x.slarp:2: error: expected Bool, got Int
```

Sometimes nothing decides a type, as with an empty array that nobody uses. Then give the type with
`the`: `(the (Array Int) [])`.

## Generic functions

If the body leaves a type open, the function is generic. In a type that you write, a
lowercase name stands for any type.

```clojure
(include "std.slarp")

(defn last [xs] (Array.nth xs (- (Array.length xs) 1)))

(sig repeat (Fn [(Ref a) Int] (Array a)))
(defn repeat [x n]
  (let [xs [] i 0]
    (do (while (< i n)
          (do (set! xs (Array.push-back xs @x)) (set! i (+ i 1))))
        xs)))

(defn main []
  (let [seven 7 words [[\h \i] [\y \o]]]
    (do (String.print (last &words))
        (String.print (last &(repeat &[\!] 3)))
        (print-int @(last &(repeat &seven 2)))
        (println "")
        0)))
```

```text
yo!7
```

The compiler inferred `(Fn [(Ref (Array a))] (Ref a))` for `last`. Data types can be
[generic](data-types.md#generic-types) too. In a `sig` you write their arguments: `(Maybe a)`.

The compiler makes a copy of a generic function for every type you use it with, as Rust and
C++ do. So a generic function is as fast as one for a single type. It also means that the compiler checks some rules only
for each copy: ownership, what can be stored in an array, and whether a type supports arithmetic
or comparison. The error then says which copy it is about, and which line asked for that copy.

```clojure
(include "std.slarp")

(defn same [a b] (= a b))

(defn main [] (if (same [1] [1]) 0 1))
```

```text
x.slarp:3: error: cannot compare (Array Int), in same (Fn [(Array Int) (Array Int)] Bool) from x.slarp:5
```

So a function that nobody uses yet, or only with numbers, can still be wrong for a text or a function. If it has a `sig` with an open type, it promises to work for
every type. `slarp check` then tries it with numbers, and with functions, which own memory and may borrow:

```clojure
(include "std.slarp")

(sig pair-up (Fn [a] (Array a)))
(defn pair-up [x] [x x])

(defn main [] (Array.length &(pair-up 1)))
```

```text
x.slarp:4: warning: used after move: x, in pair-up (Fn [(Fn [Int] Int)] (Array (Fn [Int] Int))), which its sig allows
  in: (defn pair-up [x] [x x])
  moved at x.slarp:4: (defn pair-up [x] [x x])
  fix: there, copy it: @&x
```

After a warning the program still compiles, and the exit code is 0. Here `[@&x x]` works for every type that can be copied.

- These warnings are only about ownership. A function that adds or compares its `a`, or puts it in [raw memory](memory.md), is clearly not meant for
  every type, and gets no warning. Neither does one that copies its `a`, although you cannot copy a type with a [drop
  function](ownership.md#run-code-when-a-value-is-dropped).
- `check` does not try functions without a `sig`, or those of an included file. If your function is not meant for every type, write the type that it is for, or
  leave out the `sig`.

Limits:

- A local is not generic. `(let [id (fn [x] x)] ...)` works for one type.
- `main`, `alloc` and `dealloc` cannot be generic.
- The compiler rejects a function that calls itself with ever new types.

## Functions are values

`(fn [x] body)` makes a function. The name of a function is a value too.

```clojure
(include "std.slarp")

(defn twice [f x] (f (f x)))
(defn double [x] (* x 2))
(defn adder [n] (fn [x] (+ x n)))
(defn compose [f g] (fn [x] (f (g x))))

(defn main []
  (let [both (compose double (adder 1))]
    (do (print-int (twice double 5)) (print " ")
        (print-int ((adder 2) 1)) (print " ")
        (print-int (both 10)) (println "")
        0)))
```

```text
20 3 22
```

A `fn` captures what it uses from around it:

| What | Happens |
| --- | --- |
| Plain data | Copied in. A later `set!` outside does not change it inside |
| Managed values | Moved in. The closure then owns them, and frees them |
| References | Copied in. The closure [borrows](ownership.md#hold-a-reference) from the same place, so it cannot outlive that |

A closure can be called many times, so its captures stay in it. Use them as `&x`, or copy
them with `@&x`. They cannot be `set!`. To keep state, capture an array and change that:

```clojure
(include "std.slarp")

(defn counter []
  (let [cell [0]]
    (fn [] (do (Array.aset! &cell 0 (+ @(Array.nth &cell 0) 1))
               @(Array.nth &cell 0)))))

(defn main []
  (let [next (counter) a (next) b (next)
        copy @&next                       ; counts on by itself
        c (copy)]
    (do (print-int a) (print-int b) (print-int c) (print-int (next)) (println "") 0)))
```

```text
1233
```

To look at something without taking it, make a reference first and capture that:

```clojure
(include "std.slarp")

(defn main []
  (let [prices [5 7 9] r &prices
        price (fn [i] @(Array.nth r i))]
    (do (print-int (+ (price 0) (price 2)))
        (print-int (Array.length &prices))   ; still here
        (println "")
        0)))
```

```text
143
```

If the `fn` used `&prices` instead, it would capture `prices` itself, and `prices` would move
into the closure.

A closure can return a reference that it captured, but not a reference to a value that it owns, because that
value is freed with the closure. To return a reference into an array, capture a reference to the array.

A function value is [managed](ownership.md), like an array. Passing `f` moves it. Calling `(f x)`
only borrows it. Library functions such as `Array.map` take the function, so pass `@&f` if you want
to use it again. Only a `fn` that captures something allocates.

If a `fn` inside a `fn` needs a managed capture, give the inner one its own copy:
`(let [mine @&xs] (fn [] ...))`.

When the compiler sees a call of a parameter, it infers a function, not a reference to one.
If you do want to pass `&f`, write a `sig`:

```clojure
(include "std.slarp")

(sig apply-to-all (Fn [(Ref (Fn [Int] Int)) Int Int] Int))
(defn apply-to-all [f a b] (+ (f a) (f b)))

(defn main []
  (let [square (fn [x] (* x x))]
    (do (print-int (+ (apply-to-all &square 3 4) (square 5))) (println "") 0)))
```

```text
50
```
