# Data types

## Structs

A struct has named fields. `deftype` gives you functions to make, read and change it.

```clojure
(include "std.slarp")

(deftype Point [x Int y Int])

(defn main []
  (let [p (Point.init 1 2)          ; fields in order
        q (Point.set-y p 20)]       ; p is plain data, so it is still there
    (do (Point.set-x! &q 10)
        (print-int @(Point.x &p)) (print " ")
        (print-int @(Point.x &q)) (print " ")
        (print-int @(Point.y &q)) (println "")
        0)))
```

```text
1 10 20
```

| Function | Type | |
| --- | --- | --- |
| `Point.init` | `(Fn [Int Int] Point)` | |
| `Point.x` | `(Fn [(Ref Point)] (Ref Int))` | Points at the field |
| `Point.set-x` | `(Fn [Point Int] Point)` | Takes the struct, returns the new one |
| `Point.set-x!` | `(Fn [(Ref Point) Int] Unit)` | In place, [for plain data](ownership.md#change-something) |

A field can be a reference. The struct then [borrows](ownership.md#hold-a-reference), and
that field can only be changed with the version without `!`.

These are not values. To pass one along, wrap it: `(fn [p] @(Point.x p))`.

## Sum types

A sum type is one of several variants. A variant without fields is just a name, one with
fields lists their types.

```clojure
(include "std.slarp")

(deftype Expr
  (Number [Int])
  (Add [(Array Expr)]))            ; contains itself, through an array

(defn eval [e]
  (match-ref e
    (Expr.Number n) @n
    (Expr.Add parts) (Array.reduce parts 0 (fn [sum part] (+ sum (eval part))))))

(defn main []
  (let [e (Expr.Add [(Expr.Number 1) (Expr.Add [(Expr.Number 2) (Expr.Number 3)])])]
    (do (print-int (eval &e)) (println "") 0)))
```

```text
6
```

Make one with `(Expr.Number 1)`. A variant without fields also needs parentheses:
`(MaybeInt.Nothing)`.

A type can only contain itself through `Array` or `Ref`, or it would be infinitely large.
With an `Array` it owns the inner ones, with a `Ref` it borrows them. That makes a chain
without allocating anything:

```clojure
(include "std.slarp")

(deftype Scope Top (Inner [Int (Ref Scope)]))

(sig depth (Fn [(Ref Scope)] Int))
(defn depth [s]
  (match-ref s
    (Scope.Top) 0
    (Scope.Inner _ outer) (+ 1 (depth @outer))))     ; outer : (Ref (Ref Scope))

(defn main []
  (let [top (Scope.Top) f (Scope.Inner 10 &top) body (Scope.Inner 20 &f)]
    (do (print-int (depth &body)) (println "") 0)))
```

```text
2
```

Types cannot be generic yet, so make a `MaybeInt` and a `MaybeString`.

## Match

| | `match` | `match-ref` |
| --- | --- | --- |
| Takes | A value | A reference |
| Names in a pattern are | The fields themselves, moved out | References to the fields |
| Use it to | Take something apart | Look at something |

Patterns are `(Type.Variant name ...)`, with `_` for a field you do not need. A lone `_`
matches everything else. Patterns do not nest, and only sum types can be matched. For an
`Int`, use `cond`.

Forgetting a variant is an error. That is a feature: add a variant and the compiler lists,
one by one, the places to update.

```clojure
(deftype Light Red Orange Green)

(defn may-drive [light]
  (match light
    (Light.Red) false
    (Light.Green) true))
```

```text
slarp: line 4: match does not cover: Orange
```

## Layout

- A struct is laid out as in C, in the order you wrote.
- A sum is a tag, then room for its largest variant. The tag is one byte, up to 256 variants.
  Small fields use the padding after the tag. So `Light` above is 1 byte, a sum with
  only a `Byte` in it is 2, and `MaybeInt` is 16.
- An array is 24 bytes: a pointer, a length and a capacity. The elements are together,
  somewhere else. A function value is 16 bytes, a reference 8.

Zeroed memory, as in a `static`, holds the first variant with zeroes in its fields. Put
the variant that means "nothing" first.
