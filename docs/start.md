# Start

Slarp is a small Lisp with static types and no garbage collector. The compiler
works out who frees what, as in [Carp](https://github.com/carp-lang/Carp), and
makes a native executable without another compiler, an assembler or a linker. It is
written in Slarp itself.

Slarp is young. Read [what is missing](cheatsheet.md#not-there-yet)
before you plan something big.

## Run your first program

You need macOS with Apple silicon, or Linux on an x86-64 or a 64-bit ARM processor. Slarp also [runs on Windows](#on-windows), and makes programs
[for more systems](commands.md#targets). To get it and build it you need git and [Node.js](https://nodejs.org) 22 or later. What Slarp makes needs neither.

1. Get the source. The commands on this page run in that directory.

   ```sh
   git clone https://github.com/TimWillebrands/slarp.git
   cd slarp
   ```

2. Let the compiled copy in the repository make the first `./slarp`, and let that build the
   real one from source. This takes a few seconds. It worked if the last command exits with 0.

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

The other pages write `slarp`, without `./`. To use that, make a symlink in a directory that is in your `PATH`, such as:

```sh
ln -s "$PWD/slarp" ~/.local/bin/slarp
```

Do not copy the file. `slarp` looks for `std/` and `runtime/` next to itself, so a copy says `slarp: cannot find runtime/`.

### On Windows

On Windows, the same command makes a `slarp.exe`:

```sh
node bootstrap/slarp.mjs
```

You can also make it on another system, with `node bootstrap/slarp.mjs slarp.exe windows-x64`. Then put it on the Windows computer in a directory with
the `src/`, `std/`, `runtime/` and `docs/` of the same source. `slarp.exe` has all the commands of `slarp`, and it can compile itself:

```sh
.\slarp.exe hello.slarp
.\slarp.exe com src/slarp.slarp -o newer.exe
```

- To run it from anywhere, add that directory to your `PATH`. A symlink works too, but on Windows not every user may make one.
- `nob.slarp` does not work there: it needs `sh` and other programs that Windows does not have.

## The tour

This program keeps the fish that are worth more than 50, and adds up what they are worth:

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
  Most of [ownership](ownership.md) comes down to these two.
- Types can have parameters. `(Maybe Int)` is an `Int` that can be missing, and the
  library's [`Maybe`](library.md#maybe) is an ordinary [generic type](data-types.md#generic-types).
- `price` and `above` have no type annotations. They are [inferred](functions.md).
- `bucket`, `keep` and the closure are freed at the end of `let`.

More programs are in [`examples/`](../examples). The tests run them.

## The loop

Write, check, look things up, try a function, test, run, tidy up: each step is one command. To try them, save this as
`shop.slarp`. One of its tests is wrong on purpose:

```clojure
; shop.slarp
(include "std.slarp")

(defmodule Shop
  (deftype Item [name (Array Byte) price Int])
  (defn item [name price] (Item.init (String.from-cstr name) price))
  ; What all of these cost.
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
$ slarp look shop.slarp Shop.total main Array.length
Shop.total (Fn [(Ref (Array Shop.Item))] Int)
  shop.slarp:8
  ; What all of these cost.
  reaches nothing
main (Fn [] Int)
  shop.slarp:15
  reaches write
Array.length (Fn [(Ref (Array a))] Int)
  built in
$ slarp look shop.slarp total
slarp: nothing here is called total. Close: Shop.total
$ slarp eval shop.slarp '(Shop.item "carp" 7)' '(discount 200 25)'
(Shop.Item "carp" 7)
150
$ slarp eval shop.slarp '(discount "carp" 25)'
<expression>:1: error: expected Int, got (Ptr Byte)
  in: (discount "carp" 25)
  "carp" is argument 1 of discount (Fn [Int Int] Int), defined at shop.slarp:10
$ slarp test shop.slarp
ok test-discount
shop.slarp:13: test-total: got 7, wanted 8
FAILED test-total
1 of 2 failed
$ echo $?
1
$ slarp shop.slarp
open
$ slarp fmt shop.slarp
$ slarp lint shop.slarp
```

- **`check`** only looks for errors. It takes a few milliseconds, so run it after every change. No output and exit code 0 mean that there is no error.
- **`sigs`** prints what the file defines, with the types that you left out.
- **`look`** finds a definition by its name, wherever it is: in the file, in what it includes, or in the language. Use it instead of `grep`.
- **`eval`** prints the value of each expression. It does not run `main`, and the file does not need one.
- **`test`** runs every function whose name starts with `test-` and that gives a `Bool`. It [makes inputs](commands.md#tests-with-parameters) for one with parameters.
- **`fmt`** gives the file [the layout](style.md) that all Slarp has. This one had it already.
- **`lint`** says what compiles and can be simpler. `slarp editor neovim` gives you [colours](style.md#editors), and works for `vim` and `vscode` too.

An error comes with [what the compiler knows](errors.md#what-the-compiler-knows) about it, and you get [the first of each function](errors.md#more-than-one).
Write a `?` for what you do not know yet, and `check` says [what fits there](errors.md#holes).

[Commands](commands.md) has the rest: exit codes, patterns for `look`, and what a failed test says.

## Scripts and executables

| Command | Does |
| --- | --- |
| `slarp x.slarp a b` | Compiles and runs, with arguments `a` and `b`. Nothing is left behind |
| `slarp com x.slarp -o x` | Makes an executable |
| `slarp com x.slarp --target windows-x64` | Makes one for [another system](commands.md#targets) |

Slarp compiles a script each time that you start it. For a small one that takes 15 to 30 milliseconds. After that it is as fast as an executable, because it is the
same machine code.

An executable runs without Slarp and without other files. On Linux it needs no library either, unless the program registers a C function that
[Slarp does not have itself](c.md#where-c-functions-come-from).

### By its own name

To run a program by its own name, [put `slarp` in your `PATH`](#put-it-in-your-path), and
start the file with this line:

```clojure
#!/usr/bin/env slarp
(include "std.slarp")

(defn main [] (do (println "a script") 0))
```

```text
a script
```

Then `chmod +x hello.slarp` and `./hello.slarp`. [Scripts](scripts.md) is about programs that work with files and with other programs.

## Where to go next

- Writing Slarp: keep the [cheat sheet](cheatsheet.md) open.
- Writing a script: read [Scripts](scripts.md).
- Making a loop quicker: see [Vectors, lanes or a shader](concurrency.md#vectors-lanes-or-a-shader).
- Looking for a command or an option: see [Commands](commands.md).
- Stuck on a message: look it up in [Errors](errors.md).
- Running code that you do not trust: read [Safe code](safe-code.md).
- Writing a kernel or a driver: read [Without an operating system](freestanding.md).
- Changing the language or these pages: read [Compiler](compiler.md).
