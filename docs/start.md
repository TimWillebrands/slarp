# Start

Slarp is a small Lisp with static types and no garbage collector. The compiler
works out who frees what, as in [Carp](https://github.com/carp-lang/Carp), and
makes a native executable without the help of another compiler, an assembler or a linker. It is
written in Slarp itself.

It is young. Expect sharp edges, and read [what is missing](cheatsheet.md#not-there-yet)
before you plan something big.

## Run your first program

You need macOS with Apple silicon, or Linux on an x86-64 or a 64-bit ARM processor. Slarp itself does not run on another system yet, but it makes programs
[for more](#scripts-and-executables). To get it and build it you need git, and [Node.js](https://nodejs.org) or [Bun](https://bun.sh). What Slarp makes needs neither.

1. Get the source. The commands on this page run in that directory.

   ```sh
   git clone https://github.com/TimWillebrands/slarp.git
   cd slarp
   ```

2. Let the compiled copy in the repository make the first `./slarp`, and let that build the
   real one from source. This takes about two seconds. It worked if the last command ends with exit code 0.

   ```sh
   node bootstrap/slarp.mjs
   ./nob.slarp
   ```

3. Save this as `hello.slarp`:

```clojure
(include "std.slarp")

(defn main []
  (do (println "hello, pond")
      0))
```

```text
hello, pond
```

4. Run it:

   ```sh
   ./slarp hello.slarp
   ```

The number that `main` returns is the exit code.

### Put it in your PATH

The rest of these pages write `slarp`, without `./`. For that, make a symlink in a directory that is in your `PATH`, such as:

```sh
ln -s "$PWD/slarp" ~/.local/bin/slarp
```

Do not copy the file. `slarp` looks for `std/` and `runtime/` next to itself, so a copy says `slarp: cannot find runtime/`.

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

## The loop

Write, check, look at the types, try a function, test, run. Each step is one command. To try them, save this as
`shop.slarp`. One of its tests is wrong on purpose:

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

**`check`** makes no program, so it only takes a few milliseconds. No output and exit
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

## Scripts and executables

| Command | Does |
| --- | --- |
| `slarp x.slarp a b` | Compiles and runs, with arguments `a` and `b`. Nothing is left behind |
| `slarp com x.slarp -o x` | Makes an executable. Without `-o` it gets the name of the file without `.slarp` |
| `slarp com x.slarp --target linux` | Makes it for [another system](#for-another-system) |
| `slarp com x.slarp --library` | Makes [a shared library](c.md#make-a-shared-library): a `.so`, `.dylib` or `.dll` |
| `slarp asm x.slarp` | Prints it as assembler, [to use in a program in C](c.md#use-it-from-c) |
| `slarp mlir x.slarp` | Prints the MLIR. Without a file it reads stdin |
| `slarp check x.slarp` | Only looks for errors, and says how to fix them |
| `slarp sigs x.slarp` | Prints what the file defines, with the types |
| `slarp eval x.slarp '(f 1)'` | Prints the value of an expression |
| `slarp test x.slarp` | Runs the tests in the file |

The last four are for [while you write](#the-loop). `slarp ./check` runs a file that is called `check`.

A script is the same machine code as an executable, so it is as fast once it runs. It is compiled each time that you start it. For a
small one that takes about 15 milliseconds. If that is too long, make an executable.

An executable does not need Slarp, or a file next to it. On Linux it needs no library either, unless the program registers a C function that
[Slarp does not have itself](c.md#where-c-functions-come-from).

### For another system

Slarp makes a program for any of these, wherever it runs itself:

| Target | Is for |
| --- | --- |
| `macos` | A Mac with Apple silicon |
| `macos-x64` | A Mac with an Intel processor |
| `macos-universal` | Both, in one file |
| `linux` | Linux on a 64-bit ARM processor |
| `linux-x64` | Linux on an x86-64: a processor of Intel or AMD |
| `windows-x64` | Windows 10 and later on an x86-64. It has [less of the library](c.md#where-c-functions-come-from) |
| `slarpos` | [SlarpOS](os.md) |
| `pi4` | [An image](freestanding.md#an-image) of a Raspberry Pi 4 without a system |
| `wasm` | [WebAssembly](webassembly.md) |

### By its own name

To run a program by its own name, [put `slarp` in your `PATH`](#put-it-in-your-path), and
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

## Where to go next

- Writing Slarp: keep the [cheat sheet](cheatsheet.md) open.
- Stuck on a message: look it up in [Errors](errors.md).
- Running code that you do not trust: read [Safe code](safe-code.md).
- Writing a kernel or a driver: read [Without an operating system](freestanding.md).
- Changing the language or these pages: read [Compiler](compiler.md).
