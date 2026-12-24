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
`(Maybe.Nothing)`.

A type cannot hold itself directly, or it would be infinitely large. Put an `Array` in
between, as `Expr` does, or a `Ref`. A `Ptr` or a `Fn` works too. With an `Array` it owns the
inner ones, with a `Ref` it borrows them. That makes a chain without allocating anything:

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

## Generic types

Give a type parameters by putting its name in parentheses: lowercase names that stand for
any type. The library does so for `(deftype (Maybe a) Nothing (Just [a]))`.

```clojure
(include "std.slarp")

(deftype (Pair a b) [first a second b])
(deftype (Tree a) Leaf (Node [a (Array (Tree a))]))

(defn swap [p] (Pair.init @(Pair.second &p) @(Pair.first &p)))

(sig size (Fn [(Ref (Tree a))] Int))
(defn size [t]
  (match-ref t
    (Tree.Node _ kids) (Array.reduce kids 1 (fn [n kid] (+ n (size kid))))
    (Tree.Leaf) 0))

(defn main []
  (let [p (swap (Pair.init 1 [\h \i]))                  ; (Pair (Array Byte) Int)
        t (Tree.Node true [(Tree.Node false []) (Tree.Leaf)])]
    (do (String.print (Pair.first &p)) (print " ")
        (print-int (size &t)) (println "")
        0)))
```

```text
hi 2
```

In a type you write the arguments: `(Pair Int Bool)`, `(Maybe (Array Byte))`. In an
expression you do not: `Pair.init` and `Maybe.Just` find out. If nothing decides an
argument, say it, as you would for `[]`: `(the (Maybe Int) (Maybe.Nothing))`.

Like a [generic function](functions.md#generic-functions), a generic type is compiled once
for every type you use it with. Each has its own layout, and is [managed](ownership.md) only
if its fields are: `(Maybe Int)` is plain data, `(Maybe (Array Int))` is not.

So whether you can use a field twice, or change it with `Pair.set-first!`, depends on the
arguments. In a generic function that is checked for each copy, and the error says which.

A `Maybe` holds its value directly, not through a pointer. That makes it cheap, but it
does not help a type to contain itself:

```clojure
(include "std.slarp")

(deftype Node [value Int next (Maybe Node)])
```

```text
x.slarp:3: error: type must be defined earlier, or used through Array: Node
```

Use `next (Array Node)` instead, with no elements for the last one.

Limits:

- An argument cannot be `Unit`, or a reference. `(Maybe (Ref Int))` does not work, but a
  `Maybe` of a struct with a reference in it does.
- A type whose fields need ever new instances of it is rejected.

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
x.slarp:4: error: match does not cover: Orange
```

## Show

`(show &x)` is text that says what `x` is: an `(Array Byte)`, for a value of any type. It
leaves `x` as it was. `(println-show &x)` from the library prints that, and a newline.

```clojure
(include "std.slarp")

(deftype Point [x Int y Int])
(deftype Shape Dot (Circle [Point Float64]) (Label [(Array Byte)]))

(defn describe [x] (String.append (show &x) &(String.from-cstr "!")))   ; for any type

(defn main []
  (let [shapes [(Shape.Dot) (Shape.Circle (Point.init 1 -2) 0.5) (Shape.Label (String.from-cstr "a \"b\""))]]
    (do (println-show &shapes)
        (println-show (Array.nth &shapes 1))
        (println-show (+ 1 2))
        (String.print &(describe (Maybe.Just [1 2]))) (println "")
        0)))
```

```text
[(Shape.Dot) (Shape.Circle (Point 1 -2) 0.5) (Shape.Label "a \"b\"")]
(Shape.Circle (Point 1 -2) 0.5)
3
(Maybe.Just [1 2])!
```

| A value of | Shows as | |
| --- | --- | --- |
| An integer type | `42` `-7` | In decimal, without a suffix. So does a `Byte`: `\a` is `97` |
| `Float64`, `Float32` | `0.1` `100.0` `1e-5` `1.5e300` | The shortest number that the compiler reads as the same value of that type, so nothing is lost. From `1e16` and below `0.0001` with an exponent. What has no literal is `inf`, `-inf` or `nan` |
| `Bool`, `Unit` | `true` `false` `()` | |
| `(Array Byte)` | `"a \"b\"\n"` | With the four [escapes](syntax.md#types) there are. All other bytes are there as they are, also 0 and those above 127 |
| Another `(Array T)` | `[1 2 3]` `[]` | |
| A struct | `(Point 1 2)` | The type, then the fields in order |
| A sum | `(Maybe.Just 3)` `(Maybe.Nothing)` | Only the fields of this variant |
| `(Ref T)` | | What it refers to |
| `(Ptr T)` | `0x9000000` | The address. Not what is there: it may be nothing, and a `(Ptr Byte)` need not be a C string |
| `(Fn [A] B)` | `<fn>` | |

- A type of a [module](modules.md) has its full name, as in `(Geo.Point 1 2)`.
- `show` takes a reference, or a value that owns nothing: `(show 5)`. An array has to be lent,
  as `show` would otherwise use it up.
- It shows what is [private](modules.md#private) too. Whoever has a value can see all of what is in it,
  and all it refers to. The exception is a type that is private in a [sealed](modules.md#sealed)
  module: that shows as `<Door.Key>`, so keep a secret in one of those.
- It needs an [allocator](c.md#your-own-allocator), as every array does, and nothing else.
- `show` is not a function value. Write `(fn [x] (show x))`.
- A program can have a `show` of its own: a function, a macro, one in a module or a local. That is
  then what the name means there. One at the top level is that for the files it includes too, and
  `println-show` uses it as well.

## Layout

- A struct is laid out as in C, in the order you wrote.
- A sum is a tag, then room for its largest variant. The tag is one byte, up to 256 variants.
  Small fields use the padding after the tag. So `Light` above is 1 byte, a sum with
  only a `Byte` in it is 2, and `(Maybe Int)` is 16.
- An array is 24 bytes: a pointer, a length and a capacity. The elements are together,
  somewhere else. A function value is 16 bytes, a reference 8.
- A type with a [drop function](ownership.md#run-code-when-a-value-is-dropped) also has to say that
  there is a value, because what was moved out is all zero and a file 0 is not. A struct gets one
  more byte for that, after its last field, which is 1. So `(deftype File [fd Int])` goes from 8
  bytes to 16 with a drop function, and one without fields from 0 to 1. A sum counts its variants
  from 1 instead of 0, which costs nothing up to 255 variants.

Zeroed memory, as in a `static`, holds the first variant with zeroes in its fields. Put
the variant that means "nothing" first. A type with a drop function cannot be in a `static`.
