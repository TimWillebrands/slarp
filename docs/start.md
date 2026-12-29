# Start

Slarp is a small Lisp with static types and no garbage collector. The compiler
works out who frees what, as in [Carp](https://github.com/carp-lang/Carp), and
makes a native executable without the help of another compiler, an assembler or a linker. It is
written in Slarp itself.

It is young. Expect sharp edges, and read [what is missing](cheatsheet.md#not-there-yet)
before you plan something big.

## Run your first program

You need macOS with Apple silicon, or Linux on an x86-64 or a 64-bit ARM processor. Slarp also [runs on Windows](#on-windows), and makes programs
[for more systems](#scripts-and-executables). Apart from git to get the source, there is nothing to install.

1. Get the source. The commands on this page run in that directory.

   ```sh
   git clone https://github.com/TimWillebrands/slarp.git
   cd slarp
   ```

2. Take the compiled copy in the repository as the first `./slarp`, and let that build the
   real one from source. This takes about a second. It worked if the last command ends with exit code 0.

   ```sh
   cp bootstrap/slarp-macos slarp    # or bootstrap/slarp-linux-x64, or slarp-linux on ARM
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

### On Windows

There is no compiled copy for Windows in the repository, but any other `slarp` makes one:

```sh
slarp com src/slarp.slarp --target windows-x64 -o slarp.exe
```

Put that on the Windows computer in a directory with the `src/`, `std/`, `runtime/` and `docs/` of the same source. There it does all that `slarp` does, and it can make itself again:

```sh
.\slarp.exe hello.slarp
.\slarp.exe com src/slarp.slarp -o newer.exe
```

- To have it in your `PATH`, add that directory. A symlink works too, but on Windows not everybody may make one.
- `nob.slarp` needs `sh` and some more programs that Windows does not have.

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

Write, check, look things up, try a function, test, run. Each step is one command. To try them, save this as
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
```

These commands write what they say about your program to stdout, and errors to stderr. If the program has
errors, they print [the first of each function](errors.md#more-than-one) as `slarp shop.slarp` would, with
[what the compiler knows](errors.md#what-the-compiler-knows) about it,
and exit with 1. If that is only the form that is wrong, they add the cause and the fix from [Errors](errors.md). `look` is [milder](#look).

Write a `?` for what you do not know yet, and `check` says [what fits there](errors.md#holes).

**`check`** makes no program, so it only takes a few milliseconds. No output and exit
code 0 mean that there is no error. A `warning:` is about a [generic function](functions.md#generic-functions) that compiles now, and would not for
each type that its `sig` allows. The exit code is then 0 too.

**`sigs`** prints one definition on each line, in the order of the file: functions, C functions, globals and types.
It leaves out what the file includes, and macros, which have no type: use `look` for those.

- It says no to the same programs as `check`, with the same error. There is one exception: a file that
  relies on its user for `std.slarp`, as many in [`modules/`](../modules/README.md) do. If the file is right with that, it prints the types.

- After a function or a global comes its type. A small letter in it is a type variable. Put `(sig ...)` around the
  line of a function to use it in your program.
- After a type comes what its `deftype` has: `Shape Dot (Circle [Int])`, or `(Pair a b) [first a second b]`.

**`look`** finds a definition by its name, wherever it is. [Look](#look) says what all of it means.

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

- If the last thing that a test does is a comparison that is false, stderr says what was compared. That can be in a branch of an `if`, `cond` or
  `match`, and on either side of an `and`.
  - `got 7, wanted 8` is for `=` and `String.=`, if one of the two is written out: a number, `true`, `[1 2]`,
    or `&(String.from-cstr "carp")`. That is the one that was wanted, whether it comes first or last.
  - Otherwise it is the comparison with its values, such as `(< 9 9) is false`. The same goes for a call of a function with a name: `(fresh? (Fish.Carp 3)) is false`.
    A `not=` of your own is such a function too: only its name says what it does.
  - Values look as with `show`, but end after 300 bytes: `[0 1 2 ...(more)`. Two that only differ after that look the same.
  - A byte that a terminal obeys is written as `\e`, or with its number as `\x07`. The language can read the first, and not the second.
  - Nothing is said if one of the values is a function or a raw pointer, or if the function that was called took it.
  - A test that is called by another one says nothing: it is that other one that runs.
- Tests of an included file do not run. So `shop-test.slarp` can include `shop.slarp`, `main` and all, and test it.
- Each test runs in a process of its own. A test that panics, traps or exits has failed, whatever the exit code, and stderr says
  how it ended. The others still run, and none sees a global that another one changed. On Windows that is the program from its start, so the globals are made once more
  for each test.
- `eval` and `test` add functions to the program, with names like `.main`, and the C functions `writev`, `os_again`,
  `wait4`, `socketpair` and `readv`. For a program without `alloc`, `eval` adds `malloc` and `free` too. They do not work
  for a program that registers one of these with another type. Nor does `eval` if the `alloc` of the program gives no memory.
- If a function has such a name and no parameters but gives something else than a `Bool`, stderr says that it is not run.

### Look

`slarp look FILE PATTERN ...` finds definitions in the file and in all that it includes, the library too. Use it instead of
`grep`: it knows that `(defn total` in `(defmodule Shop` is `Shop.total`, and what a macro defines.

- A pattern is a full name. `*` in it is any text, so put it in quotes: `'Array.*'`, `'*total*'`. `Shop.Item.price` finds the type `Shop.Item`,
  whose line has the field.
- For each definition it prints the name and the type as `sigs` does, the file and line, and the comment right above it or its `sig`. For a
  macro it prints `defmacro` and the parameters. A name that is `private` is there too, and says so. `built in` is for what the
  language has itself, such as `Array.nth`. It does not have forms such as `let` and `+`.
- If nothing fits a pattern, stderr says so, with the closest names, and the exit code is 1.

A function also has a line `reaches`, with what it can do outside the program:

| It says | It means |
| --- | --- |
| `reaches write, open` | These C functions, by the name that C has for them, or `asm`, `Pointer.get-volatile`, `Pointer.set-volatile!` and `Pointer.at` with an address that is not 0. The function mentions them, or something that it mentions does, however many calls lie in between |
| `raw memory` | It reads or writes through a [raw pointer](c.md#raw-memory), and `look` cannot tell that this stays in memory of the program. It can be a device |
| `a C string that it is given` | It reads through a pointer among its parameters, up to the 0 at the end, as `print` does. Whoever calls it with a literal does not get this. With any other pointer that is `raw memory` |
| `what it is given` | Its parameters can bring code along, and it is not known which: a function, a value with a [drop function](ownership.md#run-code-when-a-value-is-dropped), or a value of any type, such as `a` |
| `unknown: f is not defined` | The program has an error, and what `f` does cannot be known |
| `reaches nothing` | None of these. It can still use arrays, change globals, stop at a mistake such as a bad index, or never end |

- A mention counts as a call, so the list can have too much in it. `(Array.each &xs print-int)` counts as `write` for the function that this is in, and
  not for `Array.each`: that reaches what it is given.
- The memory behind arrays and closures does not count, whatever the `alloc` and `dealloc` of the program do for it. A function that calls these by name
  does reach what they reach.
- `raw memory` is about `Pointer.get`, `Pointer.set!` and `Array.append-raw`, wherever the pointer came from: memory, a parameter, `Pointer.add` or C.
  Working with arrays and strings does not give it, nor does a literal for `print` or `String.from-cstr`. Neither does a number as index that is inside a `static`: `(Pointer.get table 3)`. Any other
  index does, as nothing checks it.
- Of a few functions in the library, such as `print-int`, `cstr-length` and `String.slice`, `look` takes for granted that they stay in a buffer of their own or in
  the strings that they get, or stop at the 0 of a C string.
- [Safe code](safe-code.md#what-it-can-call) has a stricter rule about the same mentions. `look` does not check that rule: `check` does.

The file does not have to be a whole program. If it does not compile, `look` tries again with `std.slarp`, and with all code trusted. If there is
still an error, stderr has the error, and stdout what is known all the same, with exit code 0:

- A type that is in a `sig` is always there. Where one had to be inferred and was not, it says `type not inferred`.
- If the names could not be worked out, as with an unknown module in a `use`, types are as they are written in the file, there is no `reaches`,
  and `std.slarp` is only searched if the file includes it. That is so for the files in `src/compiler/`. Ask about the program that
  includes them to get everything: `slarp look src/slarp.slarp 'Expand.Guard.*'`.
- If a bracket is missing, there is only the error.

## Scripts and executables

| Command | Does |
| --- | --- |
| `slarp x.slarp a b` | Compiles and runs, with arguments `a` and `b`. Nothing is left behind |
| `slarp com x.slarp -o x` | Makes an executable. Without `-o` it gets the name of the file without `.slarp` |
| `slarp com x.slarp --target linux` | Makes it for [another system](#for-another-system) |
| `slarp com x.slarp --library` | Makes [a shared library](c.md#make-a-shared-library): a `.so`, `.dylib` or `.dll` |
| `slarp asm x.slarp` | Prints it as assembler, [to use in a program in C](c.md#use-it-from-c) |
| `slarp ir x.slarp` | Prints [the IR](compiler.md), the instructions that it compiles to. Without a file it reads stdin |
| `slarp check x.slarp` | Only looks for errors, and says how to fix them. Also tries generic functions with other types |
| `slarp sigs x.slarp` | Prints what the file defines, with the types |
| `slarp look x.slarp 'Array.*'` | [Finds definitions](#look), with their type, place and comment, and what they reach outside the program |
| `slarp eval x.slarp '(f 1)'` | Prints the value of an expression |
| `slarp test x.slarp` | Runs the tests in the file |

The last five are for [while you write](#the-loop). `slarp ./check` runs a file that is called `check`.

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
| `windows-x64` | Windows 10 and later on an x86-64. See what is [different in C](c.md#on-windows) there |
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
