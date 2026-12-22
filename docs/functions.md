# Functions

## Types are inferred

You can leave out every type. The compiler looks at what the body does with a parameter,
and at what comes out.

`(defn double [x] (* x 2))` must be a `(Fn [Int] Int)`, because `2` is an `Int`
and both operands must have the same type. With `2.0` it takes and returns a `Float64`.
With `(* x x)` it works for any numeric type.

Write a `sig` where it helps the reader, at the edges of a program for example, or where
it gives a better error. A `sig` is a promise: a body that does not keep it is rejected.

```clojure
(sig shout (Fn [Int] Bool))
(defn shout [n] (+ n 1))
```

```text
x.slarp:2: error: expected Bool, got Int
```

Sometimes nothing decides a type, such as that of an empty array nobody uses. Then say it:
`(the (Array Int) [])`.

## Generic functions

What the body leaves open makes the function generic. In a type, a lowercase name stands
for any type.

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

`last` came out as `(Fn [(Ref (Array a))] (Ref a))` without being told. Data types can be
[generic](data-types.md#generic-types) too. In a `sig` they get their arguments: `(Maybe a)`.

Every type you use it with gets its own compiled copy, as in Rust or C++. There is no
cost when it runs. It also means that some rules are only checked per copy: ownership, what
can be stored in an array, and whether a type supports arithmetic or comparison. The error then
says which copy, and who asked for it.

```clojure
(include "std.slarp")

(defn same [a b] (= a b))

(defn main [] (if (same [1] [1]) 0 1))
```

```text
x.slarp:3: error: cannot compare (Array Int), in same (Fn [(Array Int) (Array Int)] Bool) from x.slarp:5
```

Limits:

- A local is not generic. `(let [id (fn [x] x)] ...)` works for one type.
- `main`, `alloc` and `dealloc` cannot be generic.
- A function that calls itself with ever new types is rejected.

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
| Managed values | Moved in. The closure owns them now, and frees them |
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

With `&prices` inside the `fn` instead, `prices` itself would be captured, so it would have
moved in.

A closure can return a reference that it captured, but not one to what it owns: that would
be gone when the closure is. To return a reference into an array, capture a reference to it.

A function value is [managed](ownership.md), like an array. Passing `f` moves it, calling `(f x)`
only borrows it. Library functions such as `Array.map` take the function: to use it
again, pass `@&f`. Only a `fn` that captures something allocates.

If a `fn` inside a `fn` needs a managed capture, give it a copy of its own:
`(let [mine @&xs] (fn [] ...))`.

When inference sees a parameter being called, it assumes a function, not a reference to
one. If you do want to pass `&f`, write a `sig`:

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
