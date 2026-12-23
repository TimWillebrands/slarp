# Start

Slarp is a small Lisp with static types and no garbage collector. The compiler
works out who frees what, as in [Carp](https://github.com/carp-lang/Carp), and
compiles through [MLIR](https://mlir.llvm.org/) to a native executable. It is
written in Slarp itself.

It is young. Expect sharp edges, and read [what is missing](cheatsheet.md#not-there-yet)
before you plan something big.

## Run your first program

You need an LLVM that includes MLIR. On macOS that is `brew install llvm`.

1. Make a first `./slarp` from the compiled copy in the repository, and let that build the
   real one from source. This takes a few seconds.

   ```sh
   LLVM=$(brew --prefix llvm)    # or /usr/lib/llvm-23, for example
   $LLVM/bin/mlir-opt --convert-scf-to-cf --convert-cf-to-llvm --convert-arith-to-llvm \
       --convert-func-to-llvm --reconcile-unrealized-casts bootstrap/slarp.mlir |
     $LLVM/bin/mlir-translate --mlir-to-llvmir |
     $LLVM/bin/clang -O2 -Wno-override-module -x ir - -o slarp
   ./nob.slarp
   ```

   `slarp` finds LLVM in the usual places. If yours is somewhere else, keep `LLVM` set to it.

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

3. Run it:

   ```sh
   ./slarp hello.slarp
   ```

The number that `main` returns is the exit code.

## Scripts and executables

| Command | Does |
| --- | --- |
| `slarp x.slarp a b` | Compiles in memory and runs, with arguments `a` and `b` |
| `slarp com x.slarp -o x` | Makes an executable. That takes longer, but it is optimised |
| `slarp mlir x.slarp` | Prints the MLIR. Reads stdin without a file |

A script that runs a second time without a change is compiled in the background, as
`slarp com` would. From the third time on that executable runs: it starts in a few
milliseconds and is optimised. Change the script, what it includes or the compiler, and
it starts over. The executables are in `~/.cache/slarp`, or in `$XDG_CACHE_HOME/slarp`,
each next to the MLIR it was made of: it only runs for exactly that MLIR. They go when
they were not used for 30 days. `SLARP_CACHE=/directory` picks another place,
which has to be yours alone: what is in it runs as you. `SLARP_CACHE=off` keeps
everything in memory.

To run a program by its own name, put `slarp` in your `PATH`, as a symlink if you like, and
start the file with a line for the system:

```clojure
#!/usr/bin/env slarp
(include "std.slarp")

(defn main [] (do (println "a script") 0))
```

```text
a script
```

Then `chmod +x hello.slarp` and `./hello.slarp`.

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
3. Run `./nob.slarp docs-test`.

Link to other topics by file name, like `[Start](start.md)`.

A `clojure` block has to be a whole program: it is compiled by the tests. Put a
`text` block after it with what it prints, or with the error you want to show. Use
inline code for anything smaller.
