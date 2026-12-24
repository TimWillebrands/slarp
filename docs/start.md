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
| `slarp mlir x.slarp` | Prints the MLIR. Without a file it reads stdin |
| `slarp check x.slarp` | Only looks for errors, and says how to fix them |
| `slarp sigs x.slarp` | Prints what the file defines, with the types |
| `slarp eval x.slarp '(f 1)'` | Prints the value of an expression |
| `slarp test x.slarp` | Runs the tests in the file |

The last four are for [while you write](#the-loop). `slarp ./check` runs a file that is called `check`.

When you run a script a second time without a change, `slarp` compiles it in the background,
as `slarp com` would. From the third time on it runs that executable, which starts in a few
milliseconds and is optimised. If you change the script, what it includes or the compiler,
this starts over.

The executables are in `~/.cache/slarp`, or in `$XDG_CACHE_HOME/slarp`. Next to each is the
MLIR it was made of, and it only runs for exactly that MLIR. `slarp` cleans up when it makes
the next executable: it deletes those that were not used for 30 days. A program that clang
could not compile keeps running as a script. The note of that failure goes after a day, in the
same cleanup, and then clang gets another try.

`SLARP_CACHE=/directory` picks another place. That directory has to be yours alone, because
what is in it runs as you. `SLARP_CACHE=off` keeps everything in memory.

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

The four commands write what they say about your program to stdout, and errors to stderr. If the program has an
error, they print it as `slarp shop.slarp` would, with the cause and the fix from [Errors](errors.md) below it,
and exit with 1. If that page does not have the message, they print only the message.

**`check`** does not start LLVM, so it only takes the few milliseconds of the compiler. No output and exit
code 0 mean that there is no error.

**`sigs`** prints one definition on each line, in the order of the file: functions, C functions, globals and types.
It leaves out what the file includes: ask for the `sigs` of that file. It also leaves out macros, which have no type.

- After a function or a global comes its type. A small letter in it is a type variable. Put `(sig ...)` around the
  line of a function to use it in your program.
- After a type comes what its `deftype` has: `Shape Dot (Circle [Int])`, or `(Pair a b) [first a second b]`.

**`eval`** prints the [`show`](data-types.md#show) of each expression on a line of its own. It always uses the built-in
`show`, also if the program has another.

- An expression sees what code at the top level of the file does: what it defines and includes, and the
  modules in `use`. `private` is still private.
- Several expressions run in order, in one process. So `'(set! calls 5)' 'calls'` prints `()` and `5`.
- It takes a value that owns memory as it is: `[1 2]` and `&[1 2]` both work.
- `main` does not run, unless you call it. The program needs no `main`, and no library.
- For an error in an expression, the file is `<expression>`, or `<expression 2>` for the second. The line is counted within the expression.
- The exit code is 0, or what the program stopped with: 1 after `panic`.
- From the third time that you evaluate the same expression, an executable runs, as for a script.

**`test`** runs every function in the file whose name starts with `test-`, that has no parameters, and that
gives a `Bool`. The function may be in a module, and private. Then `test` says how many failed. The exit code is 1 if
a test failed, and also if there are no tests.

- Tests of an included file do not run. So `shop-test.slarp` can include `shop.slarp`, `main` and all, and test it.
- Each test runs in a process of its own. A test that panics, traps or exits has failed, whatever the exit code, and stderr says
  how it ended. The others still run, and none sees a global that another one changed.
- `eval` and `test` add functions to the program, with names like `.main`, and the C functions `writev`, `fork`,
  `wait4`, `socketpair` and `readv`. For a program without `alloc`, `eval` adds `malloc` and `free` too. They do not work
  for a program that registers one of these with another type, or that has an `alloc` that gives no memory.
- If a function has such a name and no parameters but gives something else than a `Bool`, stderr says that it is not run.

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

More programs are in [`examples/`](../examples). The tests run them.

## Where to go next

- Writing Slarp: keep the [cheat sheet](cheatsheet.md) open.
- Stuck on a message: look it up in [Errors](errors.md).
- Changing the language: read [Compiler](compiler.md).

## Add or change a page

1. Write `docs/<topic>.md`, starting with a `# Title`.
2. Add it to [the topic list](README.md) with a one-line description.
3. Run `./nob.slarp docs-test`.

A `clojure` block has to be a whole program, because the tests compile it. Put a
`text` block after it with what it prints, or with the error you want to show. Use
inline code for anything smaller.

The tests also run a `sh` block that starts with `$ slarp`. It has to show what a terminal would: commands after `$ `, with
their output. The commands can use a program of the same page that starts with its file name, as `; shop.slarp` does. Other
`sh` blocks do not run.

Link to other topics by file name, like `[Start](start.md)`.
