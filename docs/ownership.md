# Ownership

Slarp has no garbage collector and you never call `free`. The compiler works out for
every value when it is no longer needed, and frees it there. It can do that because of one
rule: **memory has one owner**.

## Who owns what

Arrays, function values, and types that contain them are *managed*: they own memory. So is
a type with a [drop function](#run-code-when-a-value-is-dropped), which owns something else.
Everything else is plain data, such as an `Int` or a struct of two of them. Using plain data
copies it, so the rules on moving do not apply. For a
[generic type](data-types.md#generic-types) it depends on the arguments: `(Maybe Int)` is
plain data, `(Maybe (Array Int))` is managed.

A managed value belongs to a variable, a field, an array element or a parameter. When
its owner goes out of scope, it is freed.

## Move

Using a managed variable moves its value to a new owner, which then frees it.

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
  in: (eat xs)
  moved at x.slarp:7: (eat xs)
  fix: there, copy it: @&xs, or let eat take a (Ref (Array Int)), as it only looks at it, and give it &xs
slarp: there may be errors in more functions than these
```

The last line is there because of `eat`: it is generic, only `main` uses it, and `main` has an error. So the compiler [did not
check](errors.md#more-than-one) `eat` with that type.

`if` counts too: if one branch moves `xs`, it is gone after both. A loop cannot move a
variable from outside it, because the second round would have nothing left. It can if you
`set!` the variable again in the loop. A `set!` gives a variable a new value, and drops the old one if
the variable still has it.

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
  in: (Array.push-back xs 4)
  borrowed by first, at x.slarp:4: (Array.nth &xs 0)
  fix: bind a copy: first @(Array.nth &xs 0), and write first for @first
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

A local that is itself a reference cannot be `set!`. One that [holds a reference](#hold-a-reference) can.

If a function returns a reference, the compiler assumes that
it may point into *every* argument that can contain such a value: a `(Ref Int)` may
come out of a `(Ref (Array Int))`, but not out of a `(Ref Bool)`.

## Hold a reference

Structs, sums, arrays and closures can hold references. Use that to look at data from
several places without copying it. A value that holds a reference borrows in the same way as the reference
itself. You do not declare lifetimes, and there is no special syntax.

```clojure
(include "std.slarp")

(deftype View [text (Ref (Array Byte)) start Int end Int])   ; a piece of a string

(defn view [s] (View.init s 0 (Array.length s)))
(defn size [v] (- @(View.end &v) @(View.start &v)))
(defn at [v i] @(Array.nth @(View.text &v) (+ @(View.start &v) i)))
(defn trim [v]
  (let [start @(View.start &v) end @(View.end &v)]
    (do (while (and (< start end) (= (at v (- start @(View.start &v))) \space))
          (set! start (+ start 1)))
        (View.init @(View.text &v) start end))))

(defn main []
  (let [line (String.from-cstr "   carp") v (trim (view &line))]   ; no text is copied
    (do (print-int (size v)) (println "") 0)))
```

```text
4
```

`View` owns nothing, so it is plain data: passing it around copies three words. But `line`
has to stay as it is while there is a view of it:

```clojure
(include "std.slarp")

(deftype View [text (Ref (Array Byte)) start Int end Int])

(defn main []
  (let [line (String.from-cstr "carp") v (View.init &line 0 4)]
    (do (set! line (String.from-cstr "pike"))
        @(View.end &v))))
```

```text
x.slarp:7: error: still borrowed: line
```

The rules that follow from this:

- `@` copies the reference, not the value that it points to. The copy borrows from the same place, and
  no longer from the value that you copied it out of: `@(Array.nth &views 0)` needs the text, not `views`.
- `set!` can make a variable borrow from something else, but only from a variable that was declared
  *before* it. So in a `let`, put the variable that you borrow from first. After the `set!` the variable
  counts as borrowing from both the old one and the new one.
- The setters with `!` do not work for a field or element that holds a reference: the compiler
  would not know that the owner now borrows from somewhere else. Use the version without `!`.
- Raw memory cannot hold references, so you cannot use `static` or `Pointer.set!` for them.
- A closure can return a reference that it captured, but not a reference to a value that it owns.
- The type of a function does not show what it captured. If you pass a reference to a function
  and get back a closure, or a value with a closure in it, the compiler assumes that the result
  borrows from what you passed.
- A value that borrows from two locals also counts as borrowing from the locals declared in between.

### Filter an array of closures

The rule on functions that return closures also holds for an array of closures. The result of
`Array.filter` contains only copies, but its type has closures in it, so it counts as
borrowing from the original array. So you cannot replace that array by the result:

```clojure
(include "std.slarp")

(sig keep (Fn [(Ref (Fn [Int] Int))] Bool))
(defn keep [hook] (> (hook 1) 1))

(defn main []
  (let [hooks [(fn [x] (+ x 1)) (fn [x] (* x 1))]]
    (do (set! hooks (Array.filter &hooks keep))
        (Array.length &hooks))))
```

```text
x.slarp:8: error: reference outlives the value it borrows
```

The same goes for a function that takes the array and gives back `(Array.filter &xs keep)`. If that function is generic, it works for numbers and texts, and
[`slarp check` warns](functions.md#generic-functions) that it does not work for functions.

If the old array can stay as it is, give the result a new name:
`(let [kept (Array.filter &hooks keep)] ...)`. To replace it, copy the closures yourself. A copy with `@` borrows what the
closure captured, not the array it was in:

```clojure
(include "std.slarp")

(sig keep (Fn [(Ref (Fn [Int] Int))] Bool))
(defn keep [hook] (> (hook 1) 1))

(defn main []
  (let [hooks [(fn [x] (+ x 1)) (fn [x] (* x 1))]
        kept (the (Array (Fn [Int] Int)) [])
        i 0]
    (do (while (< i (Array.length &hooks))
          (do (when (keep (Array.nth &hooks i))
                (set! kept (Array.push-back kept @(Array.nth &hooks i))))
              (set! i (+ i 1))))
        (set! hooks kept)
        (print-int (Array.length &hooks)) (println "")
        0)))
```

```text
1
```

## Copy

`@&xs` makes a deep copy: of an array with all its elements, of a closure with all it
captured. Slarp never copies something that owns memory unless you write an `@`.

## Change something

| You have | Use | Works for |
| --- | --- | --- |
| A local | `(set! x value)` | Everything, if not borrowed |
| An array you own | `(set! xs (Array.aset xs i value))` | Every element |
| A struct you own | `(set! p (Point.set-x p value))` | Every field |
| A local, but only a part of it | `(replace! (Point.x &p) value)` | Everything, if not borrowed. [You get the old value back](#take-something-out) |
| A reference to an array | `(Array.aset! r i value)` | Plain elements, without a sum that has fields or a reference in them |
| A reference to a struct | `(Point.set-x! r value)` | Plain fields, with the same exceptions |

The versions without `!` take the owner and return it. The versions with `!` work in
place. Several references may point to the same place, so the versions with `!` do not take a value with
a reference or a sum with fields in it. Otherwise, replacing a [sum](data-types.md#layout) could turn
an `Int` into a pointer while another reference still points to it.

For the same reason, `set!` of a local that holds such a sum, or a reference, counts as
replacing it.
A reference to other plain data sees the new value.

### Take something out

You cannot move a value that owns memory out of a struct or an array, because that would leave a hole.
`(replace! place value)` puts another value in its place, and gives you the old one. It copies nothing and drops
nothing:

```clojure
(include "std.slarp")

(deftype Player [name (Array Byte) deck (Array Int)])

(defn main []
  (let [players [(Player.init (String.from-cstr "Ann") [3 1 2]) (Player.init (String.from-cstr "Bo") [])]
        deck (replace! (Player.deck (Array.nth &players 0)) [])]  ; Ann has an empty one now
    (do (replace! (Player.deck (Array.nth &players 1)) (Array.push-back deck 4))
        (println-show &players)
        0)))
```

```text
[(Player "Ann" []) (Player "Bo" [3 1 2 4])]
```

- The place is a field or an element of a local, as deep as you like. Write it with the getters of fields and `Array.nth`,
  with `&` in front of the local, and no other function in between.
- `replace!` is a `set!` for a part of that local, so the same rules apply: nothing may [borrow from the local](#borrow), you cannot change a parameter or a captured
  value, and a new reference has to point to something that was declared before the local.
- For a place that may be empty, use a `Maybe`, or your own sum with a variant for that.

## Run code when a value is dropped

A value can own something that is not memory: an open file, a lock, a page. If you give its type a
drop function, the compiler calls that where it would free the value.

```clojure
(include "std.slarp")

(deftype File [fd Int])
(sig File.close (Fn [(Ref File)] Unit))
(defn File.close [f] (do (print "close ") (print-int @(File.fd f)) (println "")))
(implement drop File File.close)

(sig send (Fn [File] Unit))
(defn send [f] (println "sent"))                 ; owns f, so f ends here

(defn main []
  (let [log (File.init 0) files [(File.init 1) (File.init 2)] f (File.init 3)]
    (do (send f)
        (set! log (File.init 4))                 ; drops the old one
        (println "done")
        0)))                                     ; f was moved, the others are dropped
```

```text
sent
close 3
close 0
done
close 1
close 2
close 4
```

The function gets a `(Ref T)` and returns `Unit`. It runs exactly once for every value, where the
value is dropped:

- At the end of its scope. The newest variable goes first.
- When `set!`, `Array.aset` or a setter such as `Pair.set-first` replaces it. After a `replace!` the old value is yours, and is dropped when you
  are done with it.
- With the array, struct, sum or closure that it is in. The drop function of the outer
  value runs first, and then its fields are dropped. Fields, elements and captures go in order.
- At the end of its step in a `do`, if nothing keeps it.

It does not run for a variable that was moved out: the new owner drops the value. To drop something early, give
it to a function that does nothing with it, as `send` does.

A type with a drop function has these rules:

- A value with such a type in it cannot be copied with `@`, because both copies would be
  dropped. Lend it, or move it. A `(Ref File)` can be copied as before.
- `match` cannot take a managed field out of a sum that has a drop function: use `match-ref`. A
  `match` that names plain fields only is fine, and drops the value when it is done.
- Put the `implement` in the [module](modules.md) of the `deftype`, or in a module inside it. If the
  type is in no module, put it in the same file. A type has at most one drop function.
- Only a type that you made with `deftype` can have one. For a [generic type](data-types.md#generic-types)
  the function has to work for all arguments, so it takes a `(Ref (Box a))`. It is compiled for each type
  that `Box` is used with.
- [C](c.md#call-a-c-function) cannot take or return such a value. A reference to it is fine.

If the value holds a reference, its drop function may use it. So the variable that it refers
to stays borrowed until the value is gone in every branch. Moving the value in one branch is not enough:

```clojure
(include "std.slarp")

(deftype Lock [name (Ref (Array Byte))])
(defn Lock.release [l] (do (print "release ") (String.print @(Lock.name l)) (println "")))
(implement drop Lock Lock.release)

(defn early [lock] ())

(sig main (Fn [Int (Ptr (Ptr Byte))] Int))
(defn main [argc argv]
  (let [name (String.from-cstr "disk") lock (Lock.init &name)]
    (do (when (> argc 5) (early lock))
        (set! name (String.from-cstr "tape"))        ; the lock may still be there
        0)))
```

```text
x.slarp:13: error: still borrowed: name
```

The type of a closure does not say what it captured, so the compiler looks at all closures of
that type. If one of them, anywhere in the program, holds a `File`, then no closure of the type
can be copied. The error says which one it is:

```clojure
(include "std.slarp")

(deftype File [fd Int])
(defn File.close [f] ())
(implement drop File File.close)

(defn main []
  (let [f (File.init 1)
        get (fn [] @(File.fd &f))
        again @&get]
    (again)))
```

```text
x.slarp:10: error: cannot copy (Fn [] Int), as x.slarp:9 makes a (Fn [] Int) that holds File, which has a drop function
```

A program that stops halfway drops nothing: after `exit`, a `panic`, a
failed `assert` or a trap such as an index outside an array, no drop function runs. The
system takes back memory and closes files, but it does not clean up things such as a temporary file.

A drop function that makes a new value of its own type never ends, because it has to drop that value too.

## When the compiler says no

| Message | Ask yourself | Usual fix |
| --- | --- | --- |
| `used after move` | Did the first use need to own it? | Pass `&x` there, and let the function take a reference |
| | Do both need their own value? | `@&x` for the first |
| `moved in a loop` | The same questions, for every round | `&x`, or `set!` a new value in the loop |
| `still borrowed` | Is the reference still needed? | End its `let` first, or bind a copy of what you need: `first @(Array.nth &xs 0)` |
| `reference outlives the value it borrows` | Who should own the result? | Return the value, not a reference |
| | Was it a `set!`? | Declare what you borrow from before the variable |
| | Of an array of closures, by a function that got it? | [Copy them in a loop](#filter-an-array-of-closures) |
| `cannot move out of a closure` | Can the closure be called again? | `@&x`, so the closure keeps its own value |
| `cannot be replaced in place` | | Use the version without `!` on the owner, or `replace!` if that is a local |
| `cannot copy` | Do both need to own it? | Lend it with `&`, or move it. [It has a drop function](#run-code-when-a-value-is-dropped) |
| `cannot take apart what has a drop function` | | `match-ref` |

## Is it true?

For the core of the language there is a proof: [`formal/`](../formal) has a model in Lean of
arrays, references, locals, `if`, `while`, `set!` and one kind of [vector](vectors.md), and a theorem that a program that passes
the checks never uses freed memory or frees twice. It also says that `Intx2.load` only reads elements that are there. `./nob.slarp lean` compares the compiler to
that model on thousands of random programs.

The model does not have writing through a reference, as `Array.aset!` and `store!` do, data types, closures, references inside them, generic
functions, raw pointers or drop functions. Only tests check those. So the proof does not say that a drop function runs exactly once, or that it never
uses a value that was freed.

There is a second proof, about threads: [`formal/Slarp/Lanes.lean`](../formal/Slarp/Lanes.lean). Its model is another small language, with the rules
against data races. It has arrays of numbers, references to an array or a part of it, writing through them, functions, closures, globals,
`Lanes.each`, `Lanes.split!`, `Thread.spawn` and `Thread.join`. Lanes can start lanes, also inside a split. The theorems say:

- A program that passes the checks has no data race, in whatever order its threads take their steps. A data race is that two threads use the same element,
  one of them writes, and nothing says which of the two is first.
- If such a program finishes, its answer is the same in every order.

The model runs programs that the checks refuse too, and the file shows that some of those have a data race.

This proof does not cover:

- closures and references that are stored in data, and a closure that only the running program knows. The model refuses to call those.
- locks, atomics and channels.
- functions that say `(concurrent ...)`. The compiler believes what they say, and nothing proves that they do it.
- the memory order. In the model every thread sees each write at once.
- `Lanes.split2!`, `Lanes.map`, fields of data types, raw pointers, C functions, and when memory is freed.

Nothing compares the compiler to this second model on random programs. The file only has the same small examples as `tests/errors.md`. So only the
tests can find a mistake in how the compiler follows these rules.
