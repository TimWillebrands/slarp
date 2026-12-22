# Start

Slarp is a small Lisp with static types and no garbage collector. The compiler
works out who frees what, as in [Carp](https://github.com/carp-lang/Carp), and
compiles through [MLIR](https://mlir.llvm.org/) to a native executable. It is
written in Slarp itself.

It is young. Expect sharp edges, and read [what is missing](cheatsheet.md#not-there-yet)
before you plan something big.

## Run your first program

You need `make` and an LLVM that includes MLIR. On macOS that is `brew install llvm`.
Anywhere else, set `LLVM` to its prefix, such as `LLVM=/usr/lib/llvm-23`.

1. Build the compiler. This takes a few seconds.

   ```sh
   make
   ```

2. Save this as `hello.slarp`:

```clojure
(include "std.slarp")

(defn main []
  (do (println "hello, pond")
      0))
```

```text
hello, pond
```

3. Compile and run it:

   ```sh
   ./slarp hello.slarp -o build/hello && build/hello
   ```

The number that `main` returns is the exit code. Next to the executable you also
find what the compiler made on the way: `.mlir`, `.llvm.mlir` and `.ll`.

## The tour

Types are inferred, functions are values, and nothing here leaks.

```clojure
(include "std.slarp")

(deftype Fish (Carp [Int]) (Herring [Int]) Boot)

; What is it worth? Looks at the fish without taking it.
(defn price [fish]
  (match-ref fish
    (Fish.Carp grams) (* 3 @grams)
    (Fish.Herring grams) @grams
    (Fish.Boot) 0))

; Returns a function that remembers `limit`.
(defn above [limit] (fn [fish] (> (price fish) limit)))

(defn main []
  (let [bucket [(Fish.Carp 700) (Fish.Boot) (Fish.Herring 90) (Fish.Carp 20)]
        keep (Array.filter &bucket (above 50))
        total (Array.reduce &keep 0 (fn [sum fish] (+ sum (price fish))))]
    (do (print-int (Array.length &keep)) (print " fish, worth ")
        (print-int total) (println "")
        0)))
```

```text
3 fish, worth 2250
```

- `deftype` makes a [data type](data-types.md). `match-ref` has to cover every variant.
- `&bucket` lends the array out, `@grams` copies a number out of a reference.
  That is most of [ownership](ownership.md).
- Types can have parameters. `(Maybe Int)` is an `Int` that can be missing, and the
  library's [`Maybe`](library.md#maybe) is an ordinary [generic type](data-types.md#generic-types).
- `price` and `above` have no type annotations. They are [inferred](functions.md).
- `bucket`, `keep` and the closure are freed at the end of `let`.

More programs are in [`examples/`](../examples). They run in the tests, so they work.

## Where to go next

- Writing Slarp: keep the [cheat sheet](cheatsheet.md) open.
- Stuck on a message: look it up in [Errors](errors.md).
- Changing the language: read [Compiler](compiler.md).

## Add or change a page

1. Write `docs/<topic>.md`, starting with a `# Title`.
2. Add it to [the topic list](README.md) with a one-line description.
3. Run `make docs-test`.

Link to other topics by file name, like `[Start](start.md)`. `make docs` shows the
pages in a browser.

A `clojure` block has to be a whole program: it is compiled by the tests. Put a
`text` block after it with what it prints, or with the error you want to show. Use
inline code for anything smaller.
