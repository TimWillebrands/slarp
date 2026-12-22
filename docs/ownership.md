# Ownership

Slarp has no garbage collector and you never call `free`. The compiler knows for
every value when it is no longer needed, and frees it there. It can, because it
follows one rule: **memory has one owner**.

## Who owns what

Arrays, function values, and types that contain them are *managed*: they own memory.
Everything else is plain data, such as an `Int` or a struct of two of them. Plain data
is copied when you use it, and none of the rules on moving apply. For a
[generic type](data-types.md#generic-types) it depends on the arguments: `(Maybe Int)` is
plain data, `(Maybe (Array Int))` is managed.

A managed value belongs to a variable, a field, an array element or a parameter. When
its owner goes out of scope, it is freed.

## Move

Using a managed variable gives it away. The new owner frees it.

```clojure
(include "std.slarp")

(defn eat [xs] (Array.length &xs))   ; owns xs, so frees it

(defn main []
  (let [xs [1 2 3]]
    (do (eat xs)
        (eat xs))))
```

```text
x.slarp:8: error: used after move: xs
```

`if` counts too: if one branch moves `xs`, it is gone after both. A loop cannot move a
variable from outside it, because the second round would have nothing left. Unless you
`set!` it again: that gives the variable a new value, and drops the old one if there was
still one.

## Borrow

`&xs` lends `xs` out, as a `(Ref (Array Int))`. You keep it, so this is what you want
most of the time. `@r` copies out of a reference.

```clojure
(include "std.slarp")

(defn sum [xs]
  (let [i 0 total 0]
    (do (while (< i (Array.length xs))
          (do (set! total (+ total @(Array.nth xs i)))
              (set! i (+ i 1))))
        total)))

(defn main []
  (let [xs [1 2 3]]
    (do (print-int (+ (sum &xs) (sum &xs)))
        (println "")
        0)))
```

```text
12
```

While a reference into a managed value is in scope, the value stays put. It cannot be
moved or replaced.

```clojure
(include "std.slarp")

(defn main []
  (let [xs [1 2 3] first (Array.nth &xs 0)]
    (do (set! xs (Array.push-back xs 4))   ; may move the elements
        @first)))
```

```text
x.slarp:5: error: still borrowed: xs
```

And a reference cannot outlive what it points to.

```clojure
(include "std.slarp")

(sig first (Fn [] (Ref Int)))
(defn first []
  (let [xs [1 2 3]] (Array.nth &xs 0)))    ; xs is freed here
```

```text
x.slarp:5: error: reference outlives the value it borrows
```

References live in locals, parameters and results. They cannot be in an array, a data
type or a closure, and cannot be `set!`.

A function that returns a reference must get it from somewhere. The compiler assumes that
it may point into *every* reference you passed in, and into the closure if you called one.

## Copy

`@&xs` makes a deep copy: of an array with all its elements, of a closure with all it
captured. Copies are never made behind your back. If you see no `@`, nothing that owns
memory was copied.

## Change something

| You have | Use | Works for |
| --- | --- | --- |
| A local | `(set! x value)` | Everything, if not borrowed |
| An array you own | `(set! xs (Array.aset xs i value))` | Every element |
| A struct you own | `(set! p (Point.set-x p value))` | Every field |
| A reference to an array | `(Array.aset! r i value)` | Plain elements without a sum that has fields |
| A reference to a struct | `(Point.set-x! r value)` | Plain fields, same |

The versions without `!` take the owner and return it. The versions with `!` work in
place. Several references may point to the same place, so those are limited to values
that no one can be looking inside: replacing a [sum](data-types.md#layout) can turn an `Int`
into a pointer under someone's eyes.

For the same reason, `set!` of a local that holds such a sum counts as replacing it.
A reference to other plain data just sees the new value.

## When the compiler says no

| Message | Ask yourself | Usual fix |
| --- | --- | --- |
| `used after move` | Did the first use need to own it? | Pass `&x` there, and let the function take a reference |
| | Do both really need one? | `@&x` for the first |
| `moved in a loop` | Same, for every round | `&x`, or `set!` a new value in the loop |
| `still borrowed` | Is the reference still needed? | End its `let` first, or copy what you need: `@(Array.nth &xs 0)` |
| `reference outlives the value it borrows` | Who should own the result? | Return the value, not a reference |
| `cannot move out of a closure` | Can it be called again? | `@&x`, so the closure keeps its own |
| `cannot capture a reference` | | Capture a copy: `(let [mine @r] (fn [] ...))` |
| `cannot be replaced in place` | | Use the version without `!` on the owner |

## Is it true?

For the core of the language there is a proof: [`formal/`](../formal) has a model in Lean of
arrays, references, locals, `if`, `while` and `set!`, and a theorem that a program that passes
the checks never uses freed memory or frees twice. `./nob.slarp lean` compares the compiler to
that model on thousands of random programs.

Data types, closures, generic functions and raw pointers are not in the model. Those
rest on tests.
