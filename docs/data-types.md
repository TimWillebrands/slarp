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
only the setter without `!` can change that field.

These functions are not values. To pass one to another function, wrap it: `(fn [p] @(Point.x p))`.

## Sum types

A value of a sum type is one of several variants. A variant without fields is only a name. A
variant with fields lists their types.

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

Make a value with `(Expr.Number 1)`. A variant without fields also needs parentheses:
`(Maybe.Nothing)`.

A type cannot hold itself directly, because it would be infinitely large. Put an `Array`, a
`Ref`, a `Ptr` or a `Fn` in between. With an `Array`, as in `Expr`, a value owns the inner ones.
With a `Ref` it borrows them, so you can make a chain without allocating anything:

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

To give a type parameters, put its name in parentheses with lowercase names after it. Each lowercase
name stands for any type. The library has `(deftype (Maybe a) Nothing (Just [a]))`.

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
expression you leave them out, and the compiler infers them for `Pair.init` and `Maybe.Just`.
If nothing decides an argument, give the type, as you would for `[]`: `(the (Maybe Int) (Maybe.Nothing))`.

Like a [generic function](functions.md#generic-functions), a generic type is compiled once
for every type you use it with. Each copy has its own layout, and is [managed](ownership.md) only
if its fields are: `(Maybe Int)` is plain data, `(Maybe (Array Int))` is not.

So whether you can use a field twice, or change it with `Pair.set-first!`, depends on the
arguments. The compiler checks this for each copy of a generic function, and the error says which
copy it is about.

A `Maybe` holds its value directly, not through a pointer. So it allocates nothing, but
a type cannot contain itself through a `Maybe` either:

```clojure
(include "std.slarp")

(deftype Node [value Int next (Maybe Node)])
```

```text
x.slarp:3: error: type must be defined earlier, or used through Array: Node
```

Use `next (Array Node)` instead, and give the last node an empty array.

Limits:

- An argument cannot be `Unit`, or a reference. `(Maybe (Ref Int))` does not work, but a
  `Maybe` of a struct that holds a reference does.
- The compiler rejects a type whose fields need ever new instances of it.

## Match

| | `match` | `match-ref` |
| --- | --- | --- |
| Takes | A value | A reference |
| Names in a pattern are | The fields themselves, moved out | References to the fields |
| Use it to | Take something apart | Look at something |

Patterns are `(Type.Variant name ...)`, with `_` for a field you do not need. A lone `_`
matches everything else. Patterns do not nest, and only sum types can be matched. For an
`Int`, use `cond`.

Forgetting a variant is an error. So when you add a variant, the compiler shows you every
`match` to update.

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

`(show &x)` gives the value of `x` as text, in an `(Array Byte)`. It works for any type, and
leaves `x` as it was. `(println-show &x)`, from the library, prints that text and a newline.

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
| An integer type | `42` `-7` | In decimal, without a suffix. A `Byte` is a number too: `\a` shows as `97` |
| `Float64`, `Float32` | `0.1` `100.0` `1e-5` `1.5e300` | The shortest number that the compiler reads as the same value of that type, so nothing is lost. It has an exponent from `1e16` up and below `0.0001`. A value without a literal shows as `inf`, `-inf` or `nan` |
| `Bool`, `Unit` | `true` `false` `()` | |
| A [vector](vectors.md) | `(Float32x4 1.0 2.0 3.0 4.0)` `(Boolx2 true false)` | The type, then the lanes in order |
| `(Array Byte)` | `"a \"b\"\n"` | With the [escapes](syntax.md#types) `\n`, `\t`, `\"` and `\\`. All other bytes are written as they are, also 0, the 27 of `\e` and those above 127 |
| Another `(Array T)` | `[1 2 3]` `[]` | |
| A struct | `(Point 1 2)` | The type, then the fields in order |
| A sum | `(Maybe.Just 3)` `(Maybe.Nothing)` | Only the fields of this variant |
| `(Ref T)` | | What it refers to |
| `(Ptr T)` | `0x9000000` | The address, not the value at that address: there may be none, and a `(Ptr Byte)` need not be a C string |
| `(Fn [A] B)` | `<fn>` | |

- A type of a [module](modules.md) shows with its full name, as in `(Geo.Point 1 2)`.
- `show` takes a reference, or a value that owns nothing: `(show 5)`. Lend it an array with `&`,
  because `show` would otherwise use it up.
- It shows [private](modules.md#private) fields too: whoever has a value can see everything in it
  and everything it refers to. The exception is a type that is private in a [sealed](modules.md#sealed)
  module. That shows as `<Door.Key>`, so keep a secret in such a type.
- It needs an [allocator](memory.md#your-own-allocator), as every array does, and nothing else.
- `show` is not a function value. Write `(fn [x] (show x))`.
- A program can define its own `show`: a function, a macro, one in a module or a local. The name
  then means that one wherever it is in scope. One at the top level also counts for the files that the
  program includes, so `println-show` uses it as well.

## Str

`(str "carp " n &names)` puts the text of any number of values together, in a new `(Array Byte)`.

```clojure
(include "std.slarp")

(defn main []
  (let [name (str "ca" "rp") kilos 7.5 others ["eel" "bream"]]
    (do (String.print &(str &name \space kilos " kg, " (Array.length &others) " more: " (Array.nth &others 0) "\n"))
        0)))
```

```text
carp 7.5 kg, 2 more: eel
```

- A C string, an `(Array Byte)` and a `Byte` are text already. They are put in as they are. Any other value is as `show` writes it, also what is in it: `(str [\a])` is
  `[97]`.
- Lend it a variable that owns memory, as in `&name`. What a call makes, such as `(Path.name &p)`, can go in as it is.
- It needs an [allocator](memory.md#your-own-allocator), and nothing else.
- A program can define its own `str`, as it can `show`. `(String.of ...)` is the same as the built-in `str`, and always means that. The library uses that name.

## Layout

- A struct is laid out as in C, in the order you wrote. The exception is a [vector](vectors.md): it takes 16 bytes, and starts at a multiple of 8 where C
  takes a multiple of 16. So `(deftype Hit [found Bool at Float32x4])` is 24 bytes, and 32 in C.
- A sum is a tag, then room for its largest variant. The tag is one byte, up to 256 variants.
  Small fields use the padding after the tag. So `Light` above is 1 byte, a sum with
  only a `Byte` in it is 2, and `(Maybe Int)` is 16.
- An array is 24 bytes: a pointer, a length and a capacity. The elements are in one separate
  block. A function value is 16 bytes, a reference 8.
- A type with a [drop function](ownership.md#run-code-when-a-value-is-dropped) also has to record that
  there is a value. Moving a value leaves zeroes in its place, and without that mark a file with
  descriptor 0 would look the same. So a struct gets one more byte after its last field, which is 1:
  `(deftype File [fd Int])` goes from 8 bytes to 16 with a drop function, and a struct without fields
  from 0 to 1. A sum counts its variants from 1 instead of 0, which costs nothing up to 255 variants.

Zeroed memory, as in a `static`, holds the first variant with zeroes in its fields. So put
the variant that means "nothing" first. A type with a drop function cannot be in a `static`.
