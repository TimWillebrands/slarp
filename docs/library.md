# Library

`(include "std.slarp")` gives you most of this page. The library is ordinary Slarp in [`std/`](../std), a thin
layer over C. Functions that you do not use do not end up in your program. Ciphers, JSON, sockets and a network are in [`modules/`](../modules/README.md).

| Include | For | Needs |
| --- | --- | --- |
| `std.slarp` | Everything on this page that the other rows do not have. It includes `malloc.slarp`, the allocator, `core.slarp` and `floats.slarp` | |
| `core.slarp` | The same, without an allocator | [Your own allocator](memory.md#your-own-allocator) |
| `process.slarp` | [Running programs](#running-programs) | `std.slarp` before it |
| `map.slarp` | [Maps](#maps): values that you look up by a text | `std.slarp` before it |
| `script.slarp` | [Scripts](scripts.md): files, folders, paths, the environment. It includes `process.slarp` | `std.slarp` before it |
| `threads.slarp` | [Threads and lanes](#threads-and-lanes): all processors of the machine, locks, channels | `std.slarp` before it |
| `cmd.slarp` | [Running programs without allocating](#without-allocating) | Nothing |
| `system.slarp` | [Files and programs for safe code](#files-and-programs-for-safe-code) | `std.slarp` before it |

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
| `Array.part` | `(Fn [(Ref (Array a)) Int Int] (Ref (Array a)))` | The elements from an index, and so many of them, as an array of its own. [It is a view](memory.md#a-value-behind-a-pointer): no copy |
| `Array.append-raw` | `(Fn [(Array a) (Ptr a) Int] (Array a))` | Adds that many elements from a pointer, for [plain data](memory.md#raw-memory) |

| Function | Type | |
| --- | --- | --- |
| `Array.range` | `(Fn [Int Int] (Array Int))` | From the first up to, not including, the second |
| `Array.repeat` | `(Fn [Int a] (Array a))` | So many copies of a value: `(Array.repeat 8 0)` |
| `Array.each` | `(Fn [(Ref (Array a)) (Fn [(Ref a)] Unit)] Unit)` | |
| `Array.map` | `(Fn [(Ref (Array a)) (Fn [(Ref a)] b)] (Array b))` | |
| `Array.filter` | `(Fn [(Ref (Array a)) (Fn [(Ref a)] Bool)] (Array a))` | Copies what it keeps |
| `Array.reduce` | `(Fn [(Ref (Array a)) b (Fn [b (Ref a)] b)] b)` | Array, start value, function |
| `Array.sort` | `(Fn [(Ref (Array a)) (Fn [(Ref a) (Ref a)] Bool)] (Array a))` | Sorted copy. The function says whether the first comes first. Equal elements keep their order |
| `Array.append` | `(Fn [(Array a) (Ref (Array a))] (Array a))` | The first, with copies of the elements of the second behind it |
| `Array.slice` | `(Fn [(Ref (Array a)) Int Int] (Array a))` | Copies of the elements from the first index up to, not including, the second |
| `Array.first` `Array.last` | `(Fn [(Ref (Array a))] (Maybe a))` | A copy of it, or `Nothing` if the array is empty |
| `Array.any` `Array.all` | `(Fn [(Ref (Array a)) (Fn [(Ref a)] Bool)] Bool)` | Does the function say true to one of them, or to all? |

`Array.sort-part` is the function behind `Array.sort`. It puts the positions in order.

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

`Array.filter` and `Array.sort` copy elements. If those own memory, work on references instead:

```clojure
(include "std.slarp")

(defn main []
  (let [words [(String.from-cstr "eel") (String.from-cstr "sturgeon") (String.from-cstr "carp")]
        refs (Array.map &words (fn [w] w))       ; an (Array (Ref (Array Byte)))
        longest (Array.sort &refs (fn [a b] (> (Array.length @a) (Array.length @b))))]
    (do (Array.each &longest (fn [w] (do (String.print @w) (println ""))))
        0)))
```

```text
sturgeon
carp
eel
```

`refs` and `longest` [borrow](ownership.md#hold-a-reference) from `words`. The result of `Array.reduce`
cannot be a bare reference, because it is a variable that changes. A struct with a reference in it can.

## Maps

`(include "map.slarp")`, after `std.slarp`, has a `Map`: values that you look up by a text. Other languages call it a hash map (`HashMap`), a hash table, a
dictionary (`dict`) or an associative array. It is as quick for a million keys as for ten, and remembers the order in which they came in.

| Function | Type | |
| --- | --- | --- |
| `Map.new` | `(Fn [] (Map a))` | |
| `Map.set` | `(Fn [(Map a) (Ref (Array Byte)) a] (Map a))` | With this value for this key |
| `Map.update` | `(Fn [(Map a) (Ref (Array Byte)) a (Fn [a] a)] (Map a))` | With the function applied to the value that the key had, or to this one if it had none. It copies nothing, so use this to count and to group |
| `Map.get` | `(Fn [(Ref (Map a)) (Ref (Array Byte))] (Maybe a))` | A copy of the value |
| `Map.has` | `(Fn [(Ref (Map a)) (Ref (Array Byte))] Bool)` | |
| `Map.size` | `(Fn [(Ref (Map a))] Int)` | |
| `Map.keys` `Map.values` | `(Fn [(Ref (Map a))] (Ref (Array (Array Byte))))` `(Fn [(Ref (Map a))] (Ref (Array a)))` | In the same order, the oldest first |
| `Map.find` | `(Fn [(Ref (Map a)) (Ref (Array Byte))] Int)` | The place of a key in those two, or -1. `(Array.nth (Map.values &m) i)` lends the value |

```clojure
(include "std.slarp")
(include "map.slarp")

(defn main []
  (let [count (Map.new) by-size (Map.new)]
    (do (foreach [w &(String.words &(str "carp eel carp bream"))]
          (let [word @w]
            (do (set! count (Map.update count w 0 (fn [n] (+ n 1))))
                (set! by-size (Map.update by-size &(str (Array.length w)) [] (fn [all] (Array.push-back all @&word)))))))
        (for [i 0 (Map.size &count)]
          (println-show &(str (Array.nth (Map.keys &count) i) " " (Array.nth (Map.values &count) i))))
        (println-show &(Map.get &by-size &(str 4)))
        (println-show &(Map.has &count &(str "pike")))
        0)))
```

```text
"carp 2"
"eel 1"
"bream 1"
(Maybe.Just ["carp" "carp"])
false
```

A key is a text. For something else, make a text of it: `&(str x "," y)`. You cannot take a key out.

## Maybe

A value that can be missing: `(deftype (Maybe a) Nothing (Just [a]))`. Look inside with
[`match`](data-types.md#match), or use these functions. All three take ownership of the `Maybe`. To keep it, pass `@&m`.

| Function | Type | |
| --- | --- | --- |
| `Maybe.or` | `(Fn [(Maybe a) a] a)` | The value in it, or else the second |
| `Maybe.map` | `(Fn [(Maybe a) (Fn [a] b)] (Maybe b))` | Applies the function to the value in it. The function gets the value itself, not a reference as in `Array.map` |
| `Maybe.ok-or` | `(Fn [(Maybe a) e] (Result a e))` | The value in it as a [`Result`](#result), or else the second as the reason |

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

## Strings

There are two kinds of text. A literal such as `"hi"` is a *C string*: a `(Ptr Byte)` that ends in
a 0 byte and never changes. A *String* is an `(Array Byte)`: it has a length, can grow, and
is freed like any array. Text is bytes: the library does not know Unicode.

The built-in [`(str "a" n &x)`](data-types.md#str) makes a String of any number of values.

| Function | Type | |
| --- | --- | --- |
| `String.from-cstr` | `(Fn [(Ptr Byte)] (Array Byte))` | |
| `String.append` | `(Fn [(Array Byte) (Ref (Array Byte))] (Array Byte))` | |
| `String.append-cstr` | `(Fn [(Array Byte) (Ptr Byte)] (Array Byte))` | |
| `String.=` | `(Fn [(Ref (Array Byte)) (Ref (Array Byte))] Bool)` | |
| `String.to-int` | `(Fn [(Ref (Array Byte))] (Maybe Int))` | Optional `-`, then digits. `Nothing` if there is anything else, or if it does not fit in an `Int` |
| `String.slice` | `(Fn [(Ref (Array Byte)) Int Int] (Array Byte))` | Copy of a part. From the first index up to, not including, the second |
| `String.find` | `(Fn [(Ref (Array Byte)) (Ref (Array Byte)) Int] Int)` | First index of the second in the first, from this index on. Otherwise -1 |
| `String.at` | `(Fn [(Ref (Array Byte)) Int (Ref (Array Byte))] Bool)` | Is it at this index? |
| `String.split` | `(Fn [(Ref (Array Byte)) Byte] (Array (Array Byte)))` | The parts between a separator |
| `String.replace` | `(Fn [(Ref (Array Byte)) (Ref (Array Byte)) (Ref (Array Byte))] (Array Byte))` | Copy with the second replaced by the third, everywhere |
| `String.join` | `(Fn [(Ref (Array (Array Byte))) (Ptr Byte)] (Array Byte))` | The parts with this between them |
| `String.lines` | `(Fn [(Ref (Array Byte))] (Array (Array Byte)))` | Without the `\n`, or `\r\n`, at their end |
| `String.words` | `(Fn [(Ref (Array Byte))] (Array (Array Byte)))` | What is between spaces, tabs and newlines. None is empty |
| `String.trim` | `(Fn [(Ref (Array Byte))] (Array Byte))` | Without those at both ends |
| `String.last` | `(Fn [(Ref (Array Byte)) Byte] Int)` | Last index of the byte. Otherwise -1 |
| `String.<` | `(Fn [(Ref (Array Byte)) (Ref (Array Byte))] Bool)` | By their bytes, for `Array.sort` |
| `String.is-in` | `(Fn [(Ref (Array Byte)) (Ref (Array (Array Byte)))] Bool)` | Is it one of these? |
| `String.lower` `String.upper` | `(Fn [(Ref (Array Byte))] (Array Byte))` | Only the letters a to z |
| `String.pad` `String.pad-left` | `(Fn [(Array Byte) Int] (Array Byte))` | With spaces behind or in front of it, up to this many bytes |
| `Int.with-zeros` | `(Fn [Int Int] (Array Byte))` | A number with zeroes in front, up to this many digits: `007` |
| `String.has` `String.starts` `String.ends` `String.is` | Macros | `(String.has &s "eel")`: is that in it, at its start, at its end, or all of it? What to look for is a `"literal"`, `&text`, `\c`, or the parts of it: `[&folder "/"]` |
| `cstr-length` | `(Fn [(Ptr Byte)] Int)` | Without the 0 |
| `Byte.is-digit` `Byte.is-space` `Byte.is-letter` | `(Fn [Byte] Bool)` | |
| `Byte.lower` `Byte.upper` | `(Fn [Byte] Byte)` | |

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

The compiler provides [numeric types, arithmetic and casts](numbers.md).
The functions below work on `Int`. See [Output](#output-to-stdout-and-stderr) for printing other widths.
[Vectors](vectors.md#functions) have separate functions, such as `Float32x4.sum`, which are built in.

| Function | Type | |
| --- | --- | --- |
| `Int.min` `Int.max` | `(Fn [Int Int] Int)` | |
| `Int.abs` | `(Fn [Int] Int)` | |
| `Int.wrap` | `(Fn [Int Int] Int)` | What is left when a number goes around at a size: `(Int.wrap -3 8)` is 5, where `(mod -3 8)` is -3 |
| `Int.to-string` | `(Fn [Int] (Array Byte))` | |
| `Int.from-c-int` | `(Fn [Int] Int)` | For [results of C functions](c.md#c-int) |
| `Float64.to-string` | `(Fn [Float64 Int] (Array Byte))` | With so many decimals, rounded as C does. `str` gives as many as it takes to read the same value back |
| `String.to-float` | `(Fn [(Ref (Array Byte))] (Maybe Float64))` | The nearest `Float64`. Digits, with a sign, a `.` and an exponent if you like |
| `Float64.bits-of` `Float32.bits-of` | `(Fn [Float64] Int)` `(Fn [Float32] Int)` | The bits that it is made of, for a file or a message |
| `Float64.of-bits` `Float32.of-bits` | `(Fn [Int] Float64)` `(Fn [Int] Float32)` | The number that these bits make |
| `Float64.is-finite` | `(Fn [Float64] Bool)` | False for infinity and NaN |

## Output to stdout and stderr

| Function | Type | |
| --- | --- | --- |
| `print` `println` | `(Fn [(Ptr Byte)] Unit)` | C string to stdout |
| `print-int` | `(Fn [Int] Unit)` | Signed decimal |
| `print-uint` | `(Fn [UInt64] Unit)` | Unsigned decimal |
| `Int.write` | `(Fn [Int UInt64 Bool] Unit)` | A number to a file descriptor, with a minus in front of it if the `Bool` is true |
| `print-float` | `(Fn [Float64] Unit)` | Up to 15 significant digits using C `gcvt` |
| `println-show` | [Macro](macros.md) | `(println-show &x)` prints [what `x` is](data-types.md#show), of any type, and a newline |
| `String.print` `String.eprint` | `(Fn [(Ref (Array Byte))] Unit)` | To stdout, and to stderr |
| `eprint` | `(Fn [(Ptr Byte)] Unit)` | C string to stderr |
| `write-bytes` | `(Fn [Int (Ptr Byte) Int] Bool)` | File descriptor, bytes, how many. False if it fails |

For a smaller type, widen the value at the call site. Use `(print-int (cast Int x))`
for a signed integer, `(print-uint (cast UInt64 x))` for an unsigned one and
`(print-float (cast Float64 x))` for a `Float32`. All three leave the cursor on
the same line. Add `(println "")` for a newline.

The built-in `(show &x)` gives a value of any type as text, in an `(Array Byte)`. It takes
every width without a cast, and writes [enough digits of a float](data-types.md#show) to read the same value back.

Output is not buffered. Every call goes to the system, so if you print a lot, build a String first.

## Pointers

For pointers that C hands you. [Raw memory](memory.md#raw-memory) has the built-in forms.

| Function | Type | |
| --- | --- | --- |
| `Pointer.null?` | `(Fn [(Ptr a)] Bool)` | Is it the null of C? |
| `Pointer.null` | `(Fn [] (Ptr a))` | The null of C. Its type follows from where you use it, or from `(the (Ptr Int) (Pointer.null))` |
| `Pointer.eq` | `(Fn [(Ptr a) (Ptr a)] Bool)` | Do they point to the same place? |

## Read and write files

| Function | Type | |
| --- | --- | --- |
| `read-stdin` | `(Fn [] (Array Byte))` | Everything, until the end |
| `read-file` | `(Fn [(Ptr Byte)] (Maybe (Array Byte)))` | `Nothing` if it cannot be opened or read, as with a folder |
| `read-fd` | `(Fn [Int] (Array Byte))` | From an open file descriptor. An error halfway looks like the end of the file |
| `read-noting` | `(Fn [Int (Ref (Array Int))] (Array Byte))` | The same, and puts a 1 in the array after such an error |
| `write-file` | `(Fn [(Ptr Byte) (Ref (Array Byte))] Bool)` | Creates or replaces it. False if that fails |

The path is a C string, such as a literal or what is in `argv`. With `(include "script.slarp")` it can be a String: `(File.read &path)` gives a `Maybe`, and
`(read-text path)` [stops the program](scripts.md#files-and-folders) with a message if it cannot. That file also has [the arguments](scripts.md#begin-with-argc-and-argv) of your
program as Strings, folders and paths.

[Safe code](safe-code.md) cannot use these: see
[Files and programs for safe code](#files-and-programs-for-safe-code).

## Stopping with an exit code

| Function | Type | |
| --- | --- | --- |
| `exit` | `(Fn [Int] Unit)` | With this exit code |
| `panic` | `(Fn [(Ptr Byte)] Unit)` | Prints the message to stderr, exit code 1 |
| `assert` | `(Fn [Bool (Ptr Byte)] Unit)` | Panics if the first is false |

## Result

A value, or the reason why there is none: `(deftype (Result a e) (Ok [a]) (Err [e]))`.
You choose the type of the reason, so the caller can decide what to do. Use
`panic` for a case that should never happen, and a `Result` for one that can.

`(try [x (f) y (g x)] body)` gives `body`, where `x` and `y` are the values in the `Ok` of `(f)` and
`(g x)`. If one of these is an `Err`, `try` gives that `Err` instead, and nothing after it runs. So
`body` has to give a `Result` too, with the same type of reason.

```clojure
(include "std.slarp")

(deftype Problem (NotANumber [(Array Byte)]) TooBig)

(defn number [text]
  (Maybe.ok-or (String.to-int &(String.from-cstr text)) (Problem.NotANumber (String.from-cstr text))))

(defn small [n] (if (< n 100) (Result.Ok n) (Result.Err (Problem.TooBig))))

(defn sum [a b]
  (try [x (number a)
        x (small x)
        y (number b)]
    (Result.Ok (+ x y))))

(defn say [r]
  (match r
    (Result.Ok n) (do (print-int n) (println ""))
    (Result.Err why)
    (match why
      (Problem.NotANumber text) (do (print "not a number: ") (String.print &text) (println ""))
      (Problem.TooBig) (println "too big"))))

(defn main []
  (do (say (sum "40" "2")) (say (sum "40" "two")) (say (sum "400" "two")) 0))
```

```text
42
not a number: two
too big
```

| Function | Type | |
| --- | --- | --- |
| `Result.or` | `(Fn [(Result a e) a] a)` | The value in the `Ok`, or else the second |
| `Result.map` | `(Fn [(Result a e) (Fn [a] b)] (Result b e))` | Applies the function to the value in the `Ok` |
| `Result.map-err` | `(Fn [(Result a e) (Fn [e] f)] (Result a f))` | Applies the function to the reason |
| `Result.ok` | `(Fn [(Result a e)] (Maybe a))` | Forgets the reason |

All four take ownership of the `Result`, like those of [`Maybe`](#maybe). Slarp has no early return:
`try` is a [macro](macros.md) that writes the `match` for every step.

The compiler does not know that `panic` never returns. Where a value is needed, add one:
`(do (panic "no way") 0)`.

## Macros

These are [macros](macros.md), so their body is part of the function that you use them in: it
can `set!` the locals around it, which a `fn` cannot.

| Macro | Does |
| --- | --- |
| `(for [i 0 n] body)` | `body` with `i` from 0 up to, not including, `n`. Both limits are evaluated once, before `i` exists. `(for [i 0u32 n] body)` has an `i` of that type |
| `(foreach [x &xs] body)` | `body` for every element of an array, with `x` a reference to it |
| `(each-row [name n] [["eel" 3] ["bream" 4.5]] body)` | `body` for every row, with `name` and `n` for what is in it. What is under each other can have different types. `body` is written out once for each row |
| `(unless test body)` | `body` if `test` is false |
| `(-> x (f a) g)` | `(g (f x a))`: every step gets the result of the step before it as its first argument |
| `(try [x (f)] body)` | `body` with the value in the `Ok` of `(f)`, or its `Err`: see [Result](#result) |

```clojure
(include "std.slarp")

(defn main []
  (let [total 0 squares []]
    (do (for [i 1 5] (set! squares (Array.push-back squares (* i i))))
        (foreach [s &squares] (unless (= @s 4) (set! total (+ total @s))))
        (print-int (-> total (+ 1) Int.abs (* 2)))
        (println "")
        0)))
```

```text
54
```

## Running programs

`(include "process.slarp")`, after `std.slarp`, runs other programs. Write a command as you
would type it, and you get a value: a `Command`. No shell reads it. Every word is
passed on as exactly one argument, so a space or a `*` in a file name has no special meaning.

```clojure
(include "std.slarp")
(include "process.slarp")

(defn main []
  (let [name (String.from-cstr "two words") year 2026]
    (do (run echo hello "to you" &name (+ year 0))                ; its exit code
        (print-int (run sh -c "exit 3")) (println "")
        (let [sorted (Command.capture (pipe (sh printf "carp\neel\nbream\n") (sh sort) (sh head -2)))]
          (do (String.print (Capture.text &sorted))
              (print-int @(Capture.code &sorted)) (println "")))
        0)))
```

```text
hello to you two words 2026
3
bream
carp
0
```

| In `(sh ...)` and `(run ...)` | Is |
| --- | --- |
| A name: `ls`, `-O2`, `src/x.c` | That text. It is an error if a variable has that name: write `&file` or `[file]` for its value, and `"file"` for the text |
| A number: `7`, `-0`, `007`, `1.50` | As you write it. `(+ 0 007)` is an expression, and gives `7` |
| `"a string"` | That text. For what cannot be a name: text with a space, `;`, quotes or brackets, with a `.` in a number, or with `&`, `@`, `%`, `'` or a backtick in front |
| `[&folder "/" n]` | These parts as one word, as [`str`](data-types.md#str) puts them together |
| `%@words` | All words that are in an array. `words` is a reference to it, such as `&options` |
| Anything else | An expression. Its value becomes one word, as `str` writes it: `&s`, or `(+ n 1)` |

| Form | Gives | |
| --- | --- | --- |
| `(sh ls -l src)` | `Command` | Nothing runs yet. You can keep this value, pass it, or copy it with `@&` |
| `(run ls -l src)` | `Int` | Runs it and waits. `(Command.run (sh ls -l src))` |
| `(arguments -O2 -o &out)` | `(Array (Array Byte))` | Only those words, for `%@` in one command or more |
| `(pipe a b c)` | `Command` | Joins `Command`s: each reads the output of the one before it |

| Function | Type | |
| --- | --- | --- |
| `Command.run` | `(Fn [Command] Int)` | Exit code, or 128 plus the signal that stopped it. In a pipe, that of the last program. 127 if it could not be started, which is also reported on stderr |
| `Command.capture` | `(Fn [Command] Capture)` | The exit code and what it wrote to stdout: `Capture.code` and `Capture.text` |
| `Command.capture-all` | `(Fn [Command] Capture)` | The same, with what it wrote to stderr in between |
| `Command.output` | `(Fn [Command] (Result (Array Byte) Int))` | What it wrote to stdout if it ended with 0, or else how it ended. For [`try`](#result) |
| `Command.exec` | `(Fn [Command] Unit)` | Replaces your program by the command. Only returns if that fails |
| `Command.of` | `(Fn [(Array (Array Byte))] Command)` | From words you already have. `sh` makes this |
| `Command.pipe` | `(Fn [Command Command] Command)` | `pipe` makes this |

The programs get the stdin and stderr of your program, and its stdout unless you capture
that. `cmd-timeout` stops them after a number of seconds, as below.

The other functions in the file support these: `Command.start`, `Command.wait`, `Command.exec-words`,
`Command.texts`, `Command.argv` and `Command.close`.

### Without allocating

`process.slarp` is built on `cmd.slarp`, which follows [nob.h](https://github.com/tsoding/nob.h).
You can also use it alone, with `(include "cmd.slarp")`. It allocates nothing and does not need `std.slarp`, so
the compiler itself uses it. You collect the words of one command at a time
in a buffer, then run it.

```clojure
(include "cmd.slarp")

(defn main []
  (do (cmd "sh -c")                 ; every word is an argument
      (cmd-arg "echo hi; exit 3")   ; and this is one, spaces and all
      (- (cmd-run) 3)))             ; shows it on stderr, returns the exit code
```

```text
hi
```

| Function | Type | |
| --- | --- | --- |
| `cmd` | `(Fn [(Ptr Byte)] Unit)` | Adds arguments, split at spaces |
| `cmd-arg` | `(Fn [(Ptr Byte)] Unit)` | Adds one argument |
| `cmd-more` | `(Fn [(Ptr Byte)] Unit)` | Adds text to the end of the last argument |
| `cmd-get` | `(Fn [Int] (Ptr Byte))` | An argument, as it is now |
| `cmd-reset` | `(Fn [] Unit)` | Forgets them. Starting the command does too |
| `cmd-run` | `(Fn [] Int)` | `cmd-log`, start and wait. Exit code, or 128 plus the signal |
| `cmd-log` | `(Fn [] Unit)` | Shows the command on stderr |
| `cmd-start` | `(Fn [Int Int Int] Int)` | Starts it with these file descriptors as stdin, stdout and stderr. Process id |
| `cmd-wait` | `(Fn [Int] Int)` | Waits for a process id. Exit code, as `cmd-run` |
| `cmd-wait-pid` | `(Fn [Int] Int)` | Same, but returns which process it was. -1 waits for any. The exit code is in `cmd-code` |
| `cmd-poll-pid` | `(Fn [Int] Int)` | The process id if that one ended, with its exit code in `cmd-code`. 0 if it still runs |
| `pipe-open` | `(Fn [] Unit)` | Makes a pipe: write to `pipe-in`, read from `pipe-out`. Neither is 0, 1 or 2 |
| `file-open` `file-create` | `(Fn [(Ptr Byte)] Int)` | File descriptor to read, or to write a new file. -1 if that fails. Never 0, 1 or 2, also if the program was started without one of those |
| `env-get` | `(Fn [(Ptr Byte)] (Ptr Byte))` | Environment variable, or `""` |
| `cstr=` | `(Fn [(Ptr Byte) (Ptr Byte)] Bool)` | |
| `cstr-len` | `(Fn [(Ptr Byte)] Int)` | |

Set `cmd-timeout` to a number of seconds to stop programs that take longer. [`nob.slarp`](../nob.slarp)
is a larger example.

The other functions in the file support these: `cmd-put`, `cmd-above`, `cmd-raise`, `cmd-int`, `cmd-launch`, `cmd-ended`, `cmd-look` and `pipe-fd`.

### On Windows

All of this works on Windows too, with a few differences:

- Only a program that ends in `.exe` runs. You can leave out the ending: `(run git log)` runs `git.exe`. A `.bat` or `.cmd` gives 127, because Windows
  would let `cmd.exe` read the arguments, and `cmd.exe` gives some characters a meaning. To run one anyway, start `cmd` yourself:
  `(run cmd "/c" "build.bat")`.
- Slarp looks up a name without a folder in `PATH` only, not in the current directory. That is the same on other systems. For a program in the current
  directory, write `./tool`.
- Windows has no signals. A program that `cmd-timeout` stops gives 142, and one that a check of Slarp stops gives 133, as elsewhere. A bad pointer or
  a full stack gives 139.
- `Command.exec` starts the other program, waits, and exits with the same code.
- You can have at most 64 programs that you have started and not waited for.

## Threads and lanes

`(include "threads.slarp")`, after `std.slarp`. [Threads and lanes](concurrency.md) explains when to use which, and what the compiler checks. Safe code can use all of
this, if your program includes the file.

| Function | Type | |
| --- | --- | --- |
| `Lanes.all` | `(Fn [] Int)` | How many processors there are |
| `Lanes.each` | `(Fn [Int (Fn [Int] Unit)] Unit)` | For each number from 0 up to the first argument |
| `Lanes.ranges` | `(Fn [Int Int (Fn [Int Int] Unit)] Unit)` | How many numbers, how many in a part, and a function that gets where a part starts and ends |
| `Lanes.split!` | `(Fn [(Ref (Array a)) Int (Fn [(Ref (Array a)) Int] Unit)] Unit)` | The function gets a part that it can change, and the number of that part |
| `Lanes.split2!` | `(Fn [(Ref (Array a)) (Ref (Array b)) Int (Fn [(Ref (Array a)) (Ref (Array b)) Int] Unit)] Unit)` | The same for two arrays of one length |
| `Lanes.make` | `(Fn [Int (Fn [Int] b)] (Array b))` | How many, and what each of them is |
| `Lanes.map` | `(Fn [(Ref (Array a)) (Fn [(Ref a)] b)] (Array b))` | |
| `Lanes.sum` | `(Fn [Int Int (Fn [Int Int] a) (Fn [a a] a)] a)` | The total of each part, added in the order of the parts |
| `Lanes.each-on` `Lanes.make-on` `Lanes.ranges-on` `Lanes.split-on!` `Lanes.split2-on!` `Lanes.map-on` `Lanes.sum-on` | The number of lanes first, and then the same | |
| `Thread.spawn` | `(Fn [(Fn [] a)] (Thread a))` | Starts a thread |
| `Thread.join` | `(Fn [(Thread a)] a)` | Waits for it, and gives what the function gave |
| `Thread.join-all` | `(Fn [(Array (Thread a))] (Array a))` | |

Each of these has a `new`, and a `share` that gives the same one for another thread:

| Function | Type | |
| --- | --- | --- |
| `Channel.new` | `(Fn [Int] (Channel a))` | With room for at least so many |
| `Channel.share` | `(Fn [(Ref (Channel a))] (Channel a))` | |
| `Channel.send!` | `(Fn [(Ref (Channel a)) a] Bool)` | Waits for room. False if it is closed |
| `Channel.offer!` | `(Fn [(Ref (Channel a)) a] (Maybe a))` | Does not wait. Gives the value back if it cannot be sent |
| `Channel.send-over!` | `(Fn [(Ref (Channel a)) a] (Array a))` | Does not wait. Gives what had to make room: nothing, or the oldest value |
| `Channel.receive!` | `(Fn [(Ref (Channel a))] (Maybe a))` | Waits for a value. `Nothing` if it is closed and empty, or if no other thread has it |
| `Channel.poll!` | `(Fn [(Ref (Channel a))] (Maybe a))` | Does not wait |
| `Channel.close!` | `(Fn [(Ref (Channel a))] Unit)` | |
| `Ring.new` | `(Fn [Int] (Ring a))` | With room for at least so many |
| `Ring.share` | `(Fn [(Ref (Ring a))] (Ring a))` | |
| `Ring.push!` | `(Fn [(Ref (Ring a)) a] Bool)` | False if it is full |
| `Ring.pop!` | `(Fn [(Ref (Ring a))] (Maybe a))` | |
| `Lock.new` | `(Fn [a] (Lock a))` | |
| `Lock.share` | `(Fn [(Ref (Lock a))] (Lock a))` | |
| `Lock.with!` | `(Fn [(Ref (Lock a)) (Fn [(Ref a)] b)] b)` | |
| `Lock.change!` | `(Fn [(Ref (Lock a)) (Fn [a] a)] Unit)` | |
| `Lock.swap!` | `(Fn [(Ref (Lock a)) a] a)` | Gives the old value |
| `Lock.with2!` | `(Fn [(Ref (Lock a)) (Ref (Lock b)) (Fn [(Ref a) (Ref b)] c)] c)` | Two different locks at once |
| `Shared.new` | `(Fn [a] (Shared a))` | |
| `Shared.share` | `(Fn [(Ref (Shared a))] (Shared a))` | |
| `Shared.with` | `(Fn [(Ref (Shared a)) (Fn [(Ref a)] b)] b)` | Only to read |
| `Snapshot.new` | `(Fn [a] (Snapshot a))` | |
| `Snapshot.share` | `(Fn [(Ref (Snapshot a))] (Snapshot a))` | |
| `Snapshot.now` | `(Fn [(Ref (Snapshot a))] (Shared a))` | The value as it is now |
| `Snapshot.with` | `(Fn [(Ref (Snapshot a)) (Fn [(Ref a)] b)] b)` | |
| `Snapshot.replace!` | `(Fn [(Ref (Snapshot a)) a] Unit)` | |
| `AtomicInt.new` `AtomicBool.new` | `(Fn [Int] AtomicInt)` `(Fn [Bool] AtomicBool)` | |
| `AtomicInt.share` `AtomicBool.share` | `(Fn [(Ref AtomicInt)] AtomicInt)` | The same for `AtomicBool` |

The [memory order](concurrency.md#atomics) is in the name. An `AtomicBool` has the same functions with a `Bool`, except those that add or compare. Those that change it give what it was:

| `AtomicInt` | `AtomicBool` | Type |
| --- | --- | --- |
| `AtomicInt.load-relaxed` `AtomicInt.load-acquire` `AtomicInt.load-seq` | `AtomicBool.load-relaxed` `AtomicBool.load-acquire` `AtomicBool.load-seq` | `(Fn [(Ref AtomicInt)] Int)` |
| `AtomicInt.store-relaxed!` `AtomicInt.store-release!` `AtomicInt.store-seq!` | `AtomicBool.store-relaxed!` `AtomicBool.store-release!` `AtomicBool.store-seq!` | `(Fn [(Ref AtomicInt) Int] Unit)` |
| `AtomicInt.swap-acq-rel!` `AtomicInt.swap-seq!` | `AtomicBool.swap-acq-rel!` `AtomicBool.swap-seq!` | `(Fn [(Ref AtomicInt) Int] Int)` |
| `AtomicInt.add-relaxed!` `AtomicInt.add-acquire!` `AtomicInt.add-release!` `AtomicInt.add-acq-rel!` `AtomicInt.add-seq!` | | `(Fn [(Ref AtomicInt) Int] Int)` |
| `AtomicInt.compare-swap-acq-rel!` `AtomicInt.compare-swap-seq!` | | `(Fn [(Ref AtomicInt) Int Int] Int)`: what it has to be, and what it becomes |

`Raw` and the modules in it are what these are made of. They work on addresses, for trusted code that makes something like a lock itself:

| Functions | |
| --- | --- |
| `Raw.new` `Raw.free` | Room for so many values, with nothing in it |
| `Raw.most-bytes` `Raw.size-of` `Raw.as-int` `Raw.as-word` | How large something can be, how large one value is, and the same address as one of an `Int` or a `UInt32` |
| `Raw.sleep` | Sleep while this `UInt32` is in this place |
| `Raw.Count.one-more` `Raw.Count.one-less` | A count of who has something |
| `Raw.Mutex.lock` `Raw.Mutex.unlock` `Raw.Mutex.hold` `Raw.Mutex.give-back` | A lock of one `UInt32`. `hold` gives a value that gives the lock back when it is dropped |
| `Raw.Event.turn` `Raw.Event.sleepers` `Raw.Event.begin` `Raw.Event.sleep` `Raw.Event.end` `Raw.Event.tell` `Raw.Event.tell-all` | Sleep until something changes, without missing it |
| `Raw.Queue.new` `Raw.Queue.claim` `Raw.Queue.push` `Raw.Queue.pop` `Raw.Queue.share` `Raw.Queue.end` | The queue in a `Channel` and a `Ring` |
| `Raw.Queue.close` `Raw.Queue.is-closed` `Raw.Queue.is-done` | Nothing can come in any more, whether that is so, and whether all that came in is out again |

## Files and programs for safe code

`(include "system.slarp")`, after `std.slarp`, has values that stand for a part of the outside world. [Safe code](safe-code.md#give-it-something-to-work-with) cannot
use files and programs by itself. It can only do what is allowed by a `Files` or a `Programs` that your code gave it. Every operation
gives a [`Result`](#result), for `try`. Your own code can use all of this too. `system.slarp` includes `process.slarp`.

### Files of one directory

A `Files` stands for one directory and everything in it.

| Call | Gives | |
| --- | --- | --- |
| `Files.open` | `(Result Files System.Problem)` | `(Files.open "work")`: that directory, by any path your program can use. Not in safe code |
| `Files.in-memory` | `Files` | `(Files.in-memory "a/b.txt" "text" "empty/" "")`: a directory that is only in memory, [for a test](#files-and-time-in-a-test) |
| `Files.under` | `(Result Files System.Problem)` | `(Files.under &files "a/b")`: only that directory in it |
| `Files.read-only` | `(Result Files System.Problem)` | `(Files.read-only &files)`: the same directory, without writing |
| `Files.read` | `(Result (Array Byte) System.Problem)` | `(Files.read &files "a.txt")`: all of that file |
| `Files.write` | `(Result Int System.Problem)` | `(Files.write &files "a.txt" &s)`: creates or replaces it, and says how many bytes |

A path is a literal, or a `(Ref (Array Byte))` if your program builds it. All of these except `Files.read-only` are macros, so to pass one to a
function you have to wrap it: `(fn [name] (Files.read files name))`.

```clojure
(include "std.slarp")
(include "system.slarp")

(defn main []
  (match (Files.open "examples")
    (Result.Ok all)
    (do (println-show &(try [notes (Files.under &all "notes")] (Files.read &notes "today.txt")))
        (println-show &(Files.read &all "notes/tomorrow.txt"))
        (println-show &(Files.read &all "../README.md"))
        (println-show &(try [looking (Files.read-only &all)] (Files.write &looking "x" &(String.from-cstr "y"))))
        0)
    (Result.Err why) (do (println-show &why) 1)))
```

```text
(Result.Ok "Carp is on the menu today.\nThe eel got away.\n")
(Result.Err (System.Problem.Missing "notes/tomorrow.txt"))
(Result.Err (System.Problem.Outside "../README.md"))
(Result.Err (System.Problem.ReadOnly "x"))
```

The limits of a `Files`:

- A path is one or more names with a `/` in between. A path that is empty, that begins or ends with `/`, or that has `.` or `..` as a name gives
  `Outside`, also when it would lead to a place in the directory.
- It never follows a symlink, wherever that leads, and whoever made it at whatever time. The program holds the directory open and opens one name at a time from
  there, each time asking the system not to follow a link. So nobody can put a link there between a check and the opening.
  Only the path that you give to `Files.open` can have links in it.
- A `Files` stands for the directory that was opened, not for its path. If somebody moves that directory, the `Files` goes along.
- A hard link is not a symlink but another name for the same file. If somebody puts a hard link to an outside file in the directory, a `Files` can
  read and write that file. The same goes for a file system that is mounted in the directory, and for a device or a named pipe. Safe code cannot make
  any of these with a `Files`.
- `Files.write` empties the file first. If the disk fills up halfway, it gives `Denied`, and part of the contents is missing.
- A `Files` cannot list, delete or rename files, or make directories yet.

You cannot copy a `Files` with `@`: it owns the open directory, and closes it when it [is dropped](ownership.md#run-code-when-a-value-is-dropped). Lend it with
`&`. `(show &files)` gives only `<Files.Files>`. Code outside the library cannot name the type, so leave the `sig` out.

`Files` works on macOS, Linux and Windows. On another system `Files.open` gives `Denied`. On Windows a name
with a `\` or a `:` in it also gives `Outside`, and a `Files` does not follow other kinds of links either, such as a junction.

### Clock

A `Clock` says what time it is, and can wait. Code that gets a `Clock`, and does not call `now` and `sleep` of `script.slarp` itself, works at any time that a test wants.

| Function | Gives | |
| --- | --- | --- |
| `Clock.real` | `Clock` | The clock of the system. Not in safe code |
| `Clock.at` | `Clock` | `(Clock.at 0)`: one that stands still, at so many microseconds after 1970 |
| `Clock.now` | `Int` | `(Clock.now &clock)`: microseconds since 1970 |
| `Clock.sleep` | | `(Clock.sleep &clock 500)`: waits for so many milliseconds. A clock that stands still is then that much later, at once |

### Files and time in a test

Code that takes a `Files` and a `Clock` needs no disk and no waiting in a test:

```clojure
; notes.slarp
(include "std.slarp")
(include "system.slarp")

; Write this to the log of the day, behind what is there.
(defn note [files clock text]
  (let [name (str "day-" (/ (Clock.now clock) 86400000000) ".txt")
        old  (Result.or (Files.read files &name) [])]
    (Files.write files &name &(str &old text "\n"))))

(sig test-note (Fn [(Ref (Array Byte)) (Ref (Array Byte))] Bool))
(defn test-note [a b]
  (let [files (Files.in-memory) clock (Clock.at 0)]
    (do (note &files &clock a)
        (note &files &clock b)
        (String.= &(Result.or (Files.read &files "day-0.txt") []) &(str a "\n" b "\n")))))
(defn test-midnight []
  (let [files (Files.in-memory "day-0.txt" "first\n") clock (Clock.at 0)]
    (do (Clock.sleep &clock 86400000)
        (note &files &clock "second")
        (String.= &(Result.or (Files.read &files "day-1.txt") []) &(str "second\n")))))
```

```sh
$ slarp test notes.slarp
ok test-note
ok test-midnight
0 of 2 failed
```

- `Files.in-memory` gets a path and its text, a path and its text, and so on. The directories on the way are there too. A path with a `/` at the end, and the text `""`, is an empty directory.
- It answers as a real one does, also if something is wrong: `Missing` for a directory that is not there, `Denied` for a directory that you read as a file, `Outside` and `ReadOnly`.
  `tests/worlds.slarp` does random things with both, and compares what they say. It never has a link in it, and is never full.
- What you get from it with `Files.under` and `Files.read-only` sees the same files, as with a real one.
- Nothing of it reaches a disk, so safe code can make one for its own tests.

### Programs

A `Programs` holds the words that every command has to begin with.

| Function | Gives | |
| --- | --- | --- |
| `Programs.any` | `Programs` | Any command. Not in safe code |
| `Programs.only` | `(Result Programs System.Problem)` | `(Programs.only &programs (sh git log))`: only commands that begin like that |
| `Programs.output` | `(Result (Array Byte) System.Problem)` | `(Programs.output &programs (sh git log -3))`: runs it, and gives what it wrote to stdout |

```clojure
(include "std.slarp")
(include "system.slarp")

(defn main []
  (let [any (Programs.any)]
    (do (println-show &(try [some (Programs.only &any (sh echo))] (Programs.output &some (sh echo hello "to you"))))
        (println-show &(try [some (Programs.only &any (sh echo))] (Programs.output &some (pipe (sh echo hello) (sh sh)))))
        (println-show &(Programs.output &any (sh sh -c "exit 3")))
        0)))
```

```text
(Result.Ok "hello to you\n")
(Result.Err (System.Problem.NotAllowed "sh"))
(Result.Err (System.Problem.Failed 3))
```

- In a [pipe](#running-programs) every program has to be allowed. The first word is compared literally: `/bin/echo` is not `echo`.
- A program that you allow can do everything that you can, with any arguments that come after your words. A `Files` does not limit
  it. Many programs can start others or write files: `find -exec`, `git log --output=x`, and any shell. So choose a program that cannot.
- The program gets nothing on stdin. It does get your environment, current directory and stderr. `cmd-timeout` stops it.
- If the system has no room for another process or pipe, your program stops, as with `run`.
- A `Programs` contains only words, so you can copy it with `@`. The copy allows no more than the original.

### Why not

A `System.Problem` says why an operation failed. Match on it, or pass it on.

| Reason | |
| --- | --- |
| `(System.Problem.Outside path)` | Not a path that stays inside |
| `(System.Problem.Link path)` | There is a symlink in it |
| `(System.Problem.Missing path)` | Nothing there |
| `(System.Problem.ReadOnly path)` | This `Files` cannot write |
| `(System.Problem.Denied path)` | The system refused: no permission, a directory instead of a file or the other way around, a full disk |
| `(System.Problem.NotAllowed program)` | This `Programs` does not allow that program |
| `(System.Problem.Failed code)` | The program ran, and ended with this exit code. 127 if it could not be started |
