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
| `slarp com x.slarp --target pi4` | Makes [an image](freestanding.md#an-image) for a Raspberry Pi 4 without a system. `slarpos` makes a program for [SlarpOS](os.md) |
| `slarp mlir x.slarp` | Prints the MLIR. Reads stdin without a file |
| `slarp check x.slarp` | Only looks for errors, and says how to fix them |
| `slarp sigs x.slarp` | Prints what the file defines, with the types |
| `slarp eval x.slarp '(f 1)'` | Prints what an expression is |
| `slarp test x.slarp` | Runs the tests in the file |

The last four are for [while you write](#the-loop). `slarp ./check` runs a file that is called `check`.

A script that runs a second time without a change is compiled in the background, as
`slarp com` would. From the third time on that executable runs: it starts in a few
milliseconds and is optimised. Change the script, what it includes or the compiler, and
it starts over. The executables are in `~/.cache/slarp`, or in `$XDG_CACHE_HOME/slarp`,
each next to the MLIR it was made of: it only runs for exactly that MLIR. They go when
they were not used for 30 days. A program that clang could not make runs as a script. After a day that is
forgotten, when the next program is made. `SLARP_CACHE=/directory` picks another place,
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

## The loop

Write, check, look at the types, try a function, test, run. Each step is one command.

```clojure
; shop.slarp
(include "std.slarp")

(defmodule Shop
  (deftype Item [name (Array Byte) price Int])
  (defn item [name price] (Item.init (String.from-cstr name) price))
  (defn total [items] (Array.reduce items 0 (fn [sum item] (+ sum @(Item.price item))))))

(defn discount [price percent] (- price (/ (* price percent) 100)))

(defn test-discount [] (= (discount 200 10) 180))
(defn test-total [] (= (Shop.total &[(Shop.item "carp" 7)]) 8))

(defn main [] (do (println "open") 0))
```

```sh
$ slarp check shop.slarp
$ slarp sigs shop.slarp
Shop.Item [name (Array Byte) price Int]
Shop.item (Fn [(Ptr Byte) Int] Shop.Item)
Shop.total (Fn [(Ref (Array Shop.Item))] Int)
discount (Fn [Int Int] Int)
test-discount (Fn [] Bool)
test-total (Fn [] Bool)
main (Fn [] Int)
$ slarp eval shop.slarp '(Shop.item "carp" 7)' '(discount 200 25)'
(Shop.Item "carp" 7)
150
$ slarp eval shop.slarp '(discount "carp" 25)'
<expression>:1: error: expected Int, got (Ptr Byte)
  cause: Two types do not fit. With `expected (Ref T), got T` you forgot `&`, the other way round `@`
  fix: For numbers, match the operands (docs/numbers.md#match-the-operands)
$ slarp test shop.slarp
ok test-discount
FAILED test-total
1 of 2 failed
$ echo $?
1
$ slarp shop.slarp
open
```

What they say about your program goes to stdout, and errors go to stderr. If the program has an error, all
four print it as `slarp shop.slarp` would, with below it the cause and the fix from [Errors](errors.md),
and exit with 1. A message that is not in there stands alone.

**`check`** starts no LLVM and takes as long as the compiler does: a few milliseconds. No output and exit
code 0 is good.

**`sigs`** has one definition on each line, in the order of the file: functions, C functions, globals and types.
What the file includes is not there, ask that file. Nor are macros, which have no type.

- After a function or a global comes its type. A small letter in it is a type variable. Put `(sig ...)` around the
  line of a function to have it in your program.
- After a type comes what its `deftype` has: `Shape Dot (Circle [Int])`, or `(Pair a b) [first a second b]`.

**`eval`** prints the [`show`](data-types.md#show) of each expression on a line of its own. It is always the built-in
one, also if the program has another `show`.

- An expression sees what code at the top level of the file does: what it defines and includes, and the
  modules in `use`. `private` is still private.
- More than one run in order, in one process. So `'(set! calls 5)' 'calls'` prints `()` and `5`.
- It takes a value that owns memory as it is: `[1 2]` and `&[1 2]` both work.
- `main` does not run, unless you call it. The program needs no `main`, and no library.
- An error is in `<expression>`, or in `<expression 2>` for the second. The line is that of the expression.
- The exit code is 0, or what the program stopped with: 1 after `panic`.
- An expression that you evaluate again is an executable from the third time on, as a script is.

**`test`** runs every function in the file that has a name that starts with `test-`, no parameters, and
gives a `Bool`. It may be in a module, and private. Then it says how many failed. The exit code is 1 if one did, and
also if there are no tests.

- Tests of an included file do not run. So `shop-test.slarp` can include `shop.slarp`, `main` and all, and test it.
- Each is a process of its own. A test that panics, traps or exits has failed, whatever the exit code, and stderr says
  how it ended. The others still run, and none sees a global that another one changed.
- `eval` and `test` add functions to the program, with names like `.main`, and the C functions `writev`, `fork`,
  `wait4`, `socketpair` and `readv`. For a program without `alloc`, `eval` adds `malloc` and `free` too. A program that
  registers one of these with another type, or has an `alloc` that gives no memory, cannot be asked.
- If a function has the name and no parameters but gives something else, stderr says that it is not run.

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

A `sh` block that starts with `$ slarp` runs too, and has to show what a terminal would: commands after `$ `, with
their output. It finds a program of the same page that starts with its name, as `; shop.slarp`. Other `sh` blocks
are not run.

Link to other topics by file name, like `[Start](start.md)`.

A `clojure` block has to be a whole program: it is compiled by the tests. Put a
`text` block after it with what it prints, or with the error you want to show. Use
inline code for anything smaller.
