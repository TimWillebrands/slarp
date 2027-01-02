# Commands

Every command of `slarp`, what it prints and how it exits. To try most of them on one small file first, start with [the loop](start.md#the-loop).

| Command | Does |
| --- | --- |
| `slarp x.slarp a b` | Compiles and runs, with arguments `a` and `b`. Nothing is left behind |
| `slarp com x.slarp -o x` | Makes an executable. Without `-o` it gets the name of the file without `.slarp` |
| `slarp com x.slarp --target linux` | Makes it for [another system](#targets) |
| `slarp com x.slarp --library` | Makes [a shared library](c.md#make-a-shared-library): a `.so`, `.dylib` or `.dll` |
| `slarp shaders x.slarp -o folder` | Writes [the code of its shaders](#shaders), a file for each |
| `slarp asm x.slarp` | Prints it as assembler, [to use in a program in C](c.md#use-it-from-c) |
| `slarp ir x.slarp` | Prints [the IR](compiler.md#the-parts), the instructions that it compiles to. Without a file it reads stdin |
| `slarp check x.slarp` | [Only looks for errors](#check), and says how to fix them. Also tries generic functions with other types |
| `slarp sigs x.slarp` | [Prints what the file defines](#sigs), with the types |
| `slarp look 'Array.*'` | [Finds definitions](#look) in the library, or also in a file that you name first, with their type, place and comment, and what they reach outside the program |
| `slarp eval x.slarp '(f 1)'` | [Prints the value](#eval) of an expression |
| `slarp test x.slarp` | [Runs the tests](#test) in the file, and [makes inputs](#tests-with-parameters) for those with parameters |
| `slarp fmt x.slarp` | [Lays the file out](#fmt) as all Slarp is |
| `slarp lint x.slarp` | [Finds what says less or more than it means](#lint) |
| `slarp docs ownership copy` | [Prints a part of these docs](#docs) |
| `slarp editor neovim` | [Teaches an editor](#editor) the colours of Slarp |

`slarp ./check` runs a file that is called `check`.

`check`, `sigs`, `look`, `eval` and `test` write what they say about your program to stdout, and errors to stderr. If the program has errors, they
print [the first one of each function](errors.md#more-than-one), as `slarp x.slarp` would, and exit with 1. Below an error is [what the compiler
knows](errors.md#what-the-compiler-knows) about it. If the compiler knows only which form is wrong, these commands add the cause and the fix from
[Errors](errors.md). [`look`](#look) prints what it can in spite of an error.

## check

`slarp check FILE` makes no program, so it only takes a few milliseconds. No output and exit code 0 mean that there is no error. A `warning:` means
that a [generic function](functions.md#generic-functions) compiles for the types that the program uses, but not for every type that its `sig` allows.
The exit code is still 0.

## sigs

`slarp sigs FILE` prints one definition on each line, in the order of the file: functions, C functions, globals and types.
It leaves out included files, and macros, which have no type. Use `look` for those.

- It rejects the same programs as `check`, with the same error. The one exception is a file that leaves it to its user to include
  `std.slarp`, as many in [`modules/`](../modules/README.md) do. If such a file compiles with `std.slarp`, `sigs` prints its types.
- A function or a global is followed by its type. A lowercase name in a type is a type variable. Put `(sig ...)` around the
  line of a function to paste it into your program.
- A type is followed by its variants or fields, as in its `deftype`: `Shape Dot (Circle [Int])`, or `(Pair a b) [first a second b]`.

## look

`slarp look PATTERN ...` finds definitions in the library, and `slarp look FILE PATTERN ...` in the file and in everything it includes. Use it instead
of `grep`: it knows that `(defn total` in `(defmodule Shop` is `Shop.total`, and it finds what a macro defines.

- A pattern is a full name. `*` stands for any text. Put such a pattern in quotes: `'Array.*'`, `'*total*'`. `Shop.Item.price` finds the type `Shop.Item`,
  because its line has the field.
- For each definition it prints the name and the type as `sigs` does, the file and line, and the comment right above it or its `sig`. For a macro it
  prints `defmacro` and the parameters. Private names are marked `private`. Those of an included file are only there if you give the whole name, as you cannot use them. Functions of the language itself, such as `Array.nth`, are
  marked `built in`. `look` does not find forms such as `let` and `+`.
- If nothing fits a pattern, stderr says so, with the closest names, and the exit code is 1.

For a function, the line `reaches` says what it can do outside the program:

| It says | It means |
| --- | --- |
| `reaches write, open` | The function mentions these C functions, directly or through any number of calls. They have the names that C uses. `asm`, `Pointer.get-volatile`, `Pointer.set-volatile!`, and `Pointer.at` with an address that is not 0, are listed in the same way |
| `raw memory` | It reads or writes through a [raw pointer](memory.md#raw-memory), and `look` cannot tell whether that stays in the memory of the program. It can be a device |
| `a C string that it is given` | It reads through a pointer among its parameters, up to the 0 at the end, as `print` does. A caller that passes a literal does not get this line. A caller that passes any other pointer gets `raw memory` |
| `what it is given` | A parameter can bring code along that `look` cannot know: a function, a value with a [drop function](ownership.md#run-code-when-a-value-is-dropped), or a value of any type, such as `a` |
| `unknown: f is not defined` | The program has an error, so `look` cannot know what `f` does |
| `reaches nothing` | None of these. The function can still use arrays, change globals, stop at a mistake such as a bad index, or never end |

- A mention counts as a call, so the list can be too long. A function with `(Array.each &xs print-int)` in it reaches `write`.
  `Array.each` does not: it reaches what it is given.
- Allocating and freeing arrays and closures does not count, whatever the `alloc` and `dealloc` of the program do. A function that calls these two by name
  does reach what they reach.
- `Pointer.get`, `Pointer.set!` and `Array.append-raw` give `raw memory`, wherever the pointer came from: memory, a parameter, `Pointer.add` or C.
  One case does not: an index that is written as a number and is inside a `static`, as in `(Pointer.get table 3)`. Nothing checks any other index.
  Arrays, strings, and a literal for `print` or `String.from-cstr` do not give `raw memory`.
- `look` trusts a few functions of the library, such as `print-int`, `cstr-length` and `String.slice`, to stay within a buffer or the strings that they get,
  or to stop at the 0 of a C string.
- [Safe code](safe-code.md#what-it-can-call) has a stricter rule about the same mentions. `check` checks that rule, `look` does not.

The file does not have to be a whole program. If it does not compile, `look` tries again with `std.slarp`, and with all code trusted. If there is
still an error, it goes to stderr, what `look` does know goes to stdout, and the exit code is 0:

- A type from a `sig` is always there. If the compiler could not infer a type, the line says `type not inferred`.
- If the compiler could not work out the names, as with an unknown module in a `use`, types are shown as they are written in the file, there is no `reaches`,
  and `look` only searches `std.slarp` if the file includes it. This happens with the files in `src/compiler/`. Ask about the program that
  includes them to get everything: `slarp look src/slarp.slarp 'Expand.Guard.*'`.
- If a bracket is missing, `look` prints only the error.

## eval

`slarp eval FILE EXPRESSION ...` prints the [`show`](data-types.md#show) of each expression on a line of its own. It always uses the built-in
`show`, also if the program has another.

- An expression can use the same names as code at the top level of the file: what the file defines and includes, and the
  modules in `use`. Private names stay private.
- Several expressions run in order, in one process. So `'(set! calls 5)' 'calls'` prints `()` and `5`.
- A value that owns memory needs no `&`: `[1 2]` and `&[1 2]` print the same.
- `main` does not run, unless you call it. The program needs no `main`, and no library.
- An error in an expression has `<expression>` as its file, or `<expression 2>` for the second. The line is counted within the expression.
- The exit code is 0, or the one that the program stopped with: 1 after `panic`.

## test

`slarp test FILE` runs every function in the file whose name starts with `test-` and that gives a `Bool`. The function may be in a module, and private. If it has
parameters, it gets [many inputs](#tests-with-parameters). At the end `test` says how many failed. The exit code is 1 if
a test failed, and also if there are no tests.

- If a test ends with a comparison that is false, stderr shows what it compared. The comparison can be in a branch of an `if`, `cond` or
  `match`, on either side of an `and`, and on the last side of an `or`.
  - For `=` and `String.=`, stderr says `got 7, wanted 8` if one of the two is written out: a number, `true`, `[1 2]`,
    or `&(String.from-cstr "carp")`. The one that is written out is the wanted one, whether it comes first or last.
  - Any other comparison is shown with its values, such as `(< 9 9) is false`. So is a call of a function with a name: `(fresh? (Fish.Carp 3)) is false`.
    A `not=` that you define yourself counts as such a function, because only its name says what it does.
  - Values look as with `show`, but end after 300 bytes: `[0 1 2 ...(more)`. Two values that only differ after that look the same.
  - Control bytes, which a terminal would obey, are written as `\e`, or by number as `\x07`. So are bytes that are no UTF-8. In Slarp source you can write the first, but not the second.
  - If one of the values is a function or a raw pointer, or if the function that was called took it, stderr does not show the comparison.
  - If a test calls another test, only the outer one shows its comparison.
- Tests of an included file do not run. So `shop-test.slarp` can include `shop.slarp`, with its `main`, and test it.
- Each test runs in a separate process. A test that panics, traps or exits has failed, whatever the exit code, and stderr says how it ended. The other
  tests still run, and none sees a global that another one changed. On Windows each process starts the program from the beginning, so it makes the
  globals again.
- `eval` and `test` add functions to the program, with names like `.main`, and the C functions `writev`, `os_again`,
  `wait4`, `socketpair` and `readv`, and for a test with parameters `os_copies`, `os_quiet` and `os_end`. For a program without `alloc`, `eval` adds `malloc` and `free` too, and so does a test with parameters. Neither command works
  for a program that registers one of these with another type. `eval` does not work either if the `alloc` of the program gives no memory.
- If a function has a name that starts with `test-` but does not give a `Bool`, stderr says that it is not run.

### Tests with parameters

Give a test parameters, and `slarp test` makes inputs for it from their types. So you say what is true for each input, and do not think of the inputs yourself:

```clojure
; pages.slarp
(include "std.slarp")
(defn pages [rows size] (/ rows size))
(sig test-pages (Fn [Int] Bool))
(defn test-pages [rows] (or (< rows 0) (>= (* 10 (pages rows 10)) rows)))
```

```sh
$ slarp test pages.slarp
pages.slarp:5: test-pages: fails for rows = 1
pages.slarp:5: test-pages: (>= 0 1) is false
FAILED test-pages
1 of 1 failed
```

- A test gets 1000 inputs, or as many as `slarp test FILE --inputs 5000` says. The first is the smallest there is: 0, `false`, `[]`, and the first variant of
  a sum type. After that there are small and large ones. Some have the largest and the smallest numbers of their type, and many have numbers and characters that are written out in
  your program: if it looks for a `\=`, there is text with a `=` in it.
- If one fails, `slarp test` looks for a smaller one that fails in the same way, and shows that one: with fewer elements, and numbers closer to 0. Then the test runs once
  more, with that input. Only this time you see what it prints, and what it compared.
- A panic, an index outside an array, an exit and a test that takes more than 5 seconds count too, and get smaller in the same way.
- The inputs are the same each time that you test the same program, so the same mistake gives the same answer. Write a test without parameters for an input that you want to keep.
- There are inputs for numbers, `Bool`, arrays, structs, sum types, and a reference to one of these. Without a `sig`, the type is the one that Slarp infers. If any type will do, it is `Int`.
  Text is an `(Array Byte)` with mostly letters in it. A float is never infinite or not a number. An array that is in three others is empty.
- Random text is hardly ever `(1+2)*3`. If only such text gets anywhere, take a sum type with its parts, and make the text in the test:
  `(deftype Part Open Close Plus (Number [Byte]))` and `(sig test-calc (Fn [(Array Part)] Bool))`.
- There are none for a function, a raw pointer, a vector, a type with a drop function, and a type that the test cannot make itself, because it is
  [private or opaque](modules.md) there. stderr says so, and the test does not run. Take the parts as parameters then, and make the value in the test.
- Overflow is no error in Slarp, so a large number can give a negative sum. Take a smaller type if your function is not for such numbers: a `Byte` or an `Int16`, or `(mod n 1000)`.
- `fails for n = 25, but only after the inputs before it` means that the test depends on a global that it changed before.
- On Windows all inputs run in one process. So there is no limit on the time, and an input that stops the test is not shown.

## fmt

`slarp fmt FILE ...` gives each file [the one layout](style.md#layout), and prints the paths of those that it changed.

- A folder stands for all `.slarp` files in it and in the folders in it, without what starts with a dot and without links. `-` stands for stdin, and then the result goes to stdout.
- `slarp fmt --check FILE ...` changes nothing. It prints the paths of the files that are not laid out like that, and the exit code is 1 if there are any. Use it in CI.
- If a file has an error in its brackets or its words, stderr says where, the file stays as it was, and the exit code is 1. `fmt` still does the others.

## lint

`slarp lint FILE ...` prints [what it finds](style.md#what-lint-finds) to stderr, with the line, the form and what to write instead. The exit code is 1 if it found something. It takes folders
and `-` as `fmt` does, and changes nothing.

## docs

`slarp docs TOPIC ...` says what these pages have on each topic. It is the `man` of Slarp, and made from the same Markdown that you read now.

```sh
slarp docs                           # which pages there are
slarp docs 'read a file' map         # any words: you do not have to know which page has them
slarp docs still borrowed            # two topics. Put quotes around the words of one
slarp docs ownership                 # a page: on a terminal all of it, and otherwise its headings
slarp docs ownership.md#copy         # a part of a page, as a link here has it, or docs/ownership.md#copy as an error has it
```

- For words it prints the part that has them in its heading, the rows of tables about a name with them in it, such as `Array.sort`, and links to
  where else to look. If no heading and no name has them, it prints the paragraphs of the best part that do.
- Capitals do not matter, nor does an `s` at the end. `*` is for [`look`](#look), and does nothing here.
- On a terminal the answer goes through `less`, or through the program in `PAGER`. A link there can be followed: with `less` 668 or later, Ctrl-O Ctrl-N goes
  to the next link and Ctrl-O Ctrl-O opens it, and `q` goes back. Many terminals open a link that you click with Command or Ctrl. Without a terminal you get the Markdown.

The pages come from `docs/` next to the program. The exit code is 1 if there is nothing on one of the topics, and stderr says which.

## editor

`slarp editor neovim`, `vim` or `vscode` [writes the files](style.md#editors) that give Slarp its colours there, and prints their paths. With a folder behind it, they go in that folder. If there is a file in
the way that `slarp editor` did not write, it stays, and the exit code is 1.

## Targets

On each system that `slarp` runs on, it can make programs for all of these:

| Target | Is for |
| --- | --- |
| `macos` | A Mac with Apple silicon |
| `macos-x64` | A Mac with an Intel processor |
| `macos-universal` | Both, in one file |
| `linux` | Linux on a 64-bit ARM processor |
| `linux-x64` | Linux on an x86-64: a processor of Intel or AMD |
| `windows-x64` | Windows 10 and later on an x86-64. [C is different](c.md#on-windows) there |
| `slarpos` | [SlarpOS](os.md) |
| `pi4` | [An image](freestanding.md#an-image) of a Raspberry Pi 4 without a system |
| `wasm` | [WebAssembly](webassembly.md) |

## Shaders

Each target has its own kind of [shaders](gpu.md). `--gpu` picks another one:

| `--gpu` | Is | For |
| --- | --- | --- |
| `spirv` | SPIR-V 1.5, for Vulkan 1.3 | Linux and Windows |
| `metal` | Text in the language of Metal 3.0 | macOS |
| `v3d` | Instructions of the V3D 4.2 | A [Raspberry Pi 4](gpu.md#raspberry-pi-4). No target uses it yet |
| `none` | Nothing: the shaders run on the processor | All other targets |

`slarp com x.slarp --gpu v3d` puts them in the program. `slarp shaders x.slarp --gpu spirv -o folder` only writes them, in a folder that is there: `bend.comp.spv` for a kernel
`bend`, `.vert` and `.frag` for the other two stages, and `.metal` or `.v3d` at the end for the other kinds. Without `--gpu` it takes the kind of this computer. It only
writes the shaders that the program uses.

## Variables

| Variable | Picks | Otherwise |
| --- | --- | --- |
| `SLARP_STD` | The standard library | `std/` next to `slarp` |
| `SLARP_FILE` | The path of a program on stdin, for errors and to find what it includes | `<stdin>`, and the current directory |
| `TMPDIR` | Where temporary files go | `/tmp`, and on Windows `TEMP` |

`slarp` looks for `runtime/` and `std/` next to itself, and next to the folder that it is in. The second place is for a `slarp` in `build/`.
