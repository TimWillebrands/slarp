# Library

`(include "std.slarp")` gives you everything on this page. It is ordinary Slarp in
[`std/`](../std), thin over C. What you do not use does not end up in your program.

`std.slarp` is `malloc.slarp`, the allocator, and `core.slarp`, the rest. With
[your own allocator](c.md#your-own-allocator), include only `core.slarp`.

## Arrays

The first group is built in, so it works without the library. An index outside the array
stops the program.

| Function | Type | |
| --- | --- | --- |
| `Array.length` | `(Fn [(Ref (Array a))] Int)` | |
| `Array.nth` | `(Fn [(Ref (Array a)) Int] (Ref a))` | Element, as a reference |
| `Array.push-back` | `(Fn [(Array a) a] (Array a))` | Adds at the end |
| `Array.aset` | `(Fn [(Array a) Int a] (Array a))` | Replaces an element |
| `Array.aset!` | `(Fn [(Ref (Array a)) Int a] Unit)` | In place, [for plain data](ownership.md#change-something) |
| `Array.unsafe-raw` | `(Fn [(Ref (Array a))] (Ptr a))` | For [C](c.md) |

| Function | Type | |
| --- | --- | --- |
| `Array.range` | `(Fn [Int Int] (Array Int))` | From the first up to, not including, the second |
| `Array.each` | `(Fn [(Ref (Array a)) (Fn [(Ref a)] Unit)] Unit)` | |
| `Array.map` | `(Fn [(Ref (Array a)) (Fn [(Ref a)] b)] (Array b))` | |
| `Array.filter` | `(Fn [(Ref (Array a)) (Fn [(Ref a)] Bool)] (Array a))` | Copies what it keeps |
| `Array.reduce` | `(Fn [(Ref (Array a)) b (Fn [b (Ref a)] b)] b)` | Array, start value, function |
| `Array.sort` | `(Fn [(Ref (Array a)) (Fn [(Ref a) (Ref a)] Bool)] (Array a))` | Sorted copy. The function says whether the first comes first. Equal elements keep their order |

`Array.sort-part` is what `Array.sort` calls itself with.

```clojure
(include "std.slarp")

(defn main []
  (let [xs (Array.map &(Array.range 1 6) (fn [x] (* @x @x)))
        big (Array.filter &xs (fn [x] (> @x 3)))
        down (Array.sort &big (fn [a b] (> @a @b)))]
    (do (Array.each &down (fn [x] (do (print-int @x) (print " "))))
        (print-int (Array.reduce &down 0 (fn [sum x] (+ sum @x))))
        (println "")
        0)))
```

```text
25 16 9 4 54
```

## Maybe

A value that can be missing: `(deftype (Maybe a) Nothing (Just [a]))`. Look inside with
[`match`](data-types.md#match), or use these. Both take the `Maybe`. To keep it, pass `@&m`.

| Function | Type | |
| --- | --- | --- |
| `Maybe.or` | `(Fn [(Maybe a) a] a)` | What is in it, or else the second |
| `Maybe.map` | `(Fn [(Maybe a) (Fn [a] b)] (Maybe b))` | Applies the function to what is in it. That gets the value itself, not a reference as in `Array.map` |

```clojure
(include "std.slarp")

(defn doubled [text]
  (Maybe.or (Maybe.map (String.to-int &(String.from-cstr text)) (fn [n] (* n 2))) 0))

(defn main []
  (do (print-int (doubled "21")) (print " ") (print-int (doubled "x")) (println "") 0))
```

```text
42 0
```

## Text

There are two kinds. A literal such as `"hi"` is a *C string*: a `(Ptr Byte)` that ends in
a 0 byte and never changes. A *String* is an `(Array Byte)`: it has a length, can grow, and
is freed like any array. Text is bytes, there is no notion of Unicode.

| Function | Type | |
| --- | --- | --- |
| `String.from-cstr` | `(Fn [(Ptr Byte)] (Array Byte))` | |
| `String.append` | `(Fn [(Array Byte) (Ref (Array Byte))] (Array Byte))` | |
| `String.append-cstr` | `(Fn [(Array Byte) (Ptr Byte)] (Array Byte))` | |
| `String.=` | `(Fn [(Ref (Array Byte)) (Ref (Array Byte))] Bool)` | |
| `String.to-int` | `(Fn [(Ref (Array Byte))] (Maybe Int))` | Optional `-`, then 1 to 18 digits. Otherwise `Nothing` |
| `cstr-length` | `(Fn [(Ptr Byte)] Int)` | Without the 0 |
| `Byte.is-digit` `Byte.is-space` | `(Fn [Byte] Bool)` | |

```clojure
(include "std.slarp")

(defn main []
  (let [s (String.append-cstr (Int.to-string 42) "1")]
    (do (String.print &s)
        (match (String.to-int &s)
          (Maybe.Just n) (print-int (+ n 1))
          (Maybe.Nothing) (print "not a number"))
        (println "")
        0)))
```

```text
421422
```

## Numbers

| Function | Type | |
| --- | --- | --- |
| `Int.min` `Int.max` | `(Fn [Int Int] Int)` | |
| `Int.abs` | `(Fn [Int] Int)` | |
| `Int.to-string` | `(Fn [Int] (Array Byte))` | |
| `Int.from-c-int` | `(Fn [Int] Int)` | For [results of C functions](c.md#c-int) |
| `Int.format` | `(Fn [Int] Int)` | Used by `print-int`: writes digits at the end of `Int.buffer`, returns where they start |

## Output

| Function | Type | |
| --- | --- | --- |
| `print` `println` | `(Fn [(Ptr Byte)] Unit)` | C string to stdout |
| `print-int` | `(Fn [Int] Unit)` | |
| `String.print` | `(Fn [(Ref (Array Byte))] Unit)` | |
| `eprint` | `(Fn [(Ptr Byte)] Unit)` | C string to stderr |
| `write-bytes` | `(Fn [Int (Ptr Byte) Int] Bool)` | File descriptor, bytes, how many. False if it fails |

Output is not buffered. Every call goes to the system, so build a String first if you
print a lot.

## Input and files

| Function | Type | |
| --- | --- | --- |
| `read-stdin` | `(Fn [] (Array Byte))` | Everything, until the end |
| `read-file` | `(Fn [(Ptr Byte)] (Maybe (Array Byte)))` | `Nothing` if it cannot be opened |
| `read-fd` | `(Fn [Int] (Array Byte))` | From an open file descriptor |
| `write-file` | `(Fn [(Ptr Byte) (Ref (Array Byte))] Bool)` | Creates or replaces it. False if that fails |

A read error halfway looks like the end of the file.

## Stopping

| Function | Type | |
| --- | --- | --- |
| `exit` | `(Fn [Int] Unit)` | With this exit code |
| `panic` | `(Fn [(Ptr Byte)] Unit)` | Prints the message to stderr, exit code 1 |
| `assert` | `(Fn [Bool (Ptr Byte)] Unit)` | Panics if the first is false |

The compiler does not know that `panic` never returns. Where a value is needed, add one:
`(do (panic "no way") 0)`.
