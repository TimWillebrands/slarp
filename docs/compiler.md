# Compiler

This page is for changing Slarp itself. To add a form, a rule or a function, go to
[Add something to the language](#add-something-to-the-language). To change these pages, go to [Add or change a page](#add-or-change-a-page).

The compiler is written in Slarp, in [`src/`](../src). [`src/slarpc.slarp`](../src/slarpc.slarp)
reads Slarp on stdin and writes [MLIR](https://mlir.llvm.org/) to stdout: that is the front end. [`src/native.slarp`](../src/native.slarp)
reads that text and makes a program: the back end. [`src/slarp.slarp`](../src/slarp.slarp) is the
command around them. No other program takes part, and nothing of LLVM: only the language between the two halves comes from there.

| Step | By | Makes |
| --- | --- | --- |
| Compile the program, and [the runtime](#the-runtime) of the target | The front end, each in a process of its own | MLIR, in files without a name |
| `slarp x.slarp` | The back end, in a process of its own. Then `os_run` of the runtime starts what it made | A running program |
| `slarp com x.slarp` | The back end | An executable, for `--target pi4` [an image](freestanding.md#an-image), or with `--library` [a shared library](c.md#make-a-shared-library) |
| `slarp asm x.slarp` | The back end | Text for [an assembler](c.md#use-it-from-c) |
| `slarp check x.slarp`, `slarp sigs x.slarp` | Only the front end | [The errors, or the types](#check-sigs-eval-and-test) |

To see what happens in between, start with `slarp mlir x.slarp`. `slarp com x.mlir` takes it
from there.

| Variable | Picks | Otherwise |
| --- | --- | --- |
| `SLARP_STD` | The standard library | `std/` next to `slarp` |
| `SLARP_FILE` | The path of a program on stdin, for errors and to find what it includes | `<stdin>`, and the current directory |
| `TMPDIR` | Where temporary files go | `/tmp` |

`runtime/` and `std/` are next to `slarp`, or next to the folder that it is in. The second is for `build/`.

## From source to MLIR

1. **Read.** Text becomes a table of nodes. `include` reads the other file on the spot. A line
   number also says which file it is in.
2. **Expand.** `expand-program` runs every macro and writes every name in full. The result
   has no `defmodule`, `use`, `private`, `opaque`, `sealed`, `offer` or `defmacro` in it, and the steps below
   know nothing of them. See [Modules and macros, inside](#modules-and-macros-inside).
3. **Declare.** First all types, then all globals and signatures. That is why order is free.
   The fields of a generic type are kept as terms with variables in them. For every type it is
   used with, `settle` gives it fields and a layout of their own.
4. **Infer.** Each function body is typed by unification. Functions that call each other are
   done together. What stays open becomes a type variable. This step writes the types that are
   not obvious, such as that of `[]`, in `node-type`.
5. **Generate.** `gen` walks the body once more. It checks types and ownership, and writes
   MLIR as it goes. Every variable gets a stack slot, which the back end removes again. Lambdas
   wait until their function is finished.
6. **Instances.** Every generic function that was used, for every type it was used with,
   goes through steps 4 and 5 again. That can ask for more instances.
7. **Helpers.** A drop and a copy function for each managed type, a show function for each type
   that is shown, and the string literals.

Types are checked twice, by inference and by `gen`. If both see an error, the compiler shows
the one from `gen`.

## From MLIR to a program

The front end makes only about 60 kinds of instructions, so the back end does not know all of MLIR: only the lines that come out of `src/compiler/`, as they
are written there. If you generate something new, teach it to `Native.Reader`. It has the plan of [QBE](https://c9x.me/compile/): a graph for one function at a
time, and only the steps that [matter for Slarp](os.md#without-llvm). Each is a file in `src/native/` with a module `Native.X`, and starts with what it does:

| Step | Files |
| --- | --- |
| Read a function: a graph of blocks, in which each value is made in one place | `text`, `types`, `constants`, `names`, `symbols`, `reader`, `graph` |
| Make it smaller, a few rounds long | `shape`, `slots`, `simplify`, `tidy`, `loads`, `heap`, `inline`, `sweep`, `loops` |
| Keep it, for the functions that call it | `library` |
| Choose instructions and registers | `chain`, `select`, `registers` |
| Write them as numbers | `emit`, `code`. For an x86-64 `emit-x64`, with `x64` for how each instruction is written |
| Take the text of `asm`, also as numbers | `assembler`, with `assembler-x64` for the instructions of an x86-64 |
| Give everything an address, and make the file | `parts`, `image`, `elf` for Linux, SlarpOS and the Pi, `macho` and `sha` for macOS, `pe` for Windows, `file` |
| Or write it as text | `listing` |
| Or write it as [WebAssembly](webassembly.md), right after `chain`: there are no registers to choose | `wasm` for a function, `module` for what is around them |

`program` says in which order. A program is made of units: the first is yours, the second is the runtime. Names that start with `.` or `slarp.` belong to one
unit. If both define another name, yours counts.

### Two processors

All steps are the same for both processors, up to the last one that writes the instructions. `select` and `registers` ask `Image.is-x64` where it matters: which numbers
fit in an instruction, which registers there are, and which of those a call changes. This is what differs:

- A register is a number from 0 to 63, and 32 and up is for floats. On an x86-64 the first 16 are the numbers of the processor itself, so 0 is `rax`.
- An instruction of `select` has two operands and a result. On an x86-64 the result takes the place of one operand, so `emit-x64` first moves that
  one there, and `registers` tries to give both the same register.
- The code of ARM is counted in instructions of 4 bytes, and that of an x86-64 in bytes. `Image.step` says which.
- Every address in the code of an x86-64 is how far it is from there. So is every address in a library and in a program for macOS. Nothing in the data of a
  program is an address, so whoever loads it has nothing to change, wherever it ends up.
- Windows passes arguments in other registers than Linux and macOS do, see `next-on-x64` in `registers`.

`./nob.slarp speed` compares the back end with that of the bootstrap. Run it before and after a change, and keep a new step only if it helps each time.

### The runtime

`runtime/` has what a program needs from the system it is for. Slarp compiles it with each program, and only what the program uses goes in.

| File | Has |
| --- | --- |
| `linux` | The C functions that `std/` and the compiler use, made of calls of the Linux kernel |
| `libc` | Only how a program starts with the C library of Linux. It takes the place of `linux` for a program that [needs more of C](c.md#where-c-functions-come-from) |
| `linux-x64`, `libc-x64` | The same two for an x86-64, whose kernel has other numbers for its calls. What they share with `linux` is in `linux-calls` |
| `macos` | How a script starts. The rest is in the C library of macOS |
| `macos-x64` | Only the name of the system |
| `windows-x64` | How a program starts on Windows |
| `windows-calls` | What has another name in the C library of Windows than elsewhere |
| `library` | For a [shared library](c.md#make-a-shared-library) on Linux and macOS: nothing but `wide`, as the C library is there already |
| `slarpos` | The same C functions, made of calls of SlarpOS |
| `wasm` | An allocator that lets the memory grow. The host has the rest |
| `pi4` | Nothing but `wide` |
| `c`, `memory`, `wide` | What the others share: C functions that need no system, an allocator, and the large numbers that `show` of a float counts in |

A new C function in `std/` also has to go in `linux-calls` and `slarpos`. Without the first, every program that uses it gets the C library of Linux. If Windows has it
by another name, put that in `windows-calls`.

## Where things are

`slarpc.slarp` includes the parts and has `compile`, which runs them in the order above.
Each part is a [module](modules.md) with a file of its own in `src/compiler/`.

| Module | File | What |
| --- | --- | --- |
| `Tables` | [`tables.slarp`](../src/compiler/tables.slarp) | The tables that all of the compiler shares, and their limits |
| `Output` | [`output.slarp`](../src/compiler/output.slarp) | What the compiler writes: the buffer for the MLIR, and a message when it cannot go on |
| `Diagnostics` | [`diagnostics.slarp`](../src/compiler/diagnostics.slarp) | The error that the compiler stops with: where it is, and what led to it |
| `Nodes` | [`nodes.slarp`](../src/compiler/nodes.slarp) | The forms of the program as the reader left them, and the names in it |
| `Reader` | [`reader.slarp`](../src/compiler/reader.slarp) | Text becomes nodes |
| `Numbers` | [`numbers.slarp`](../src/compiler/numbers.slarp) | Numeric types and literals |
| `Source` | [`source.slarp`](../src/compiler/source.slarp) | The files of a program: the one on stdin, and what it includes |
| `Types` | [`types.slarp`](../src/compiler/types.slarp) | Types: what they are made of, how they are written and how MLIR spells them |
| `Expand.State` | [`expand/state.slarp`](../src/compiler/expand/state.slarp) | The tables of modules and macros |
| `Expand.Names` | [`expand/names.slarp`](../src/compiler/expand/names.slarp) | What a name means where it is written: modules, use and private |
| `Expand.Values` | [`expand/values.slarp`](../src/compiler/expand/values.slarp) | The values that macros work with: the nodes of the reader |
| `Expand.Eval` | [`expand/eval.slarp`](../src/compiler/expand/eval.slarp) | The evaluator that runs macros at compile time |
| `Expand.Macros` | [`expand/macros.slarp`](../src/compiler/expand/macros.slarp) | A macro call becomes what the macro returns |
| `Expand.Survey` | [`expand/survey.slarp`](../src/compiler/expand/survey.slarp) | First round over the program: what is defined, and where |
| `Expand.Guard` | [`expand/guard.slarp`](../src/compiler/expand/guard.slarp) | What a sealed module keeps out, and what safe code cannot do |
| `Expand.Flatten` | [`expand/flatten.slarp`](../src/compiler/expand/flatten.slarp) | Second round: open every defmodule, until only definitions are left |
| `Expand.Walk` | [`expand/walk.slarp`](../src/compiler/expand/walk.slarp) | Third round: write every name in a body in full |
| `Expand` | [`expand.slarp`](../src/compiler/expand.slarp) | Modules and macros: from here on the program is flat, with every name in full |
| `Infer.Terms` | [`infer/terms.slarp`](../src/compiler/infer/terms.slarp) | Type inference: terms with variables in them, and how they unify |
| `Infer.Errors` | [`infer/errors.slarp`](../src/compiler/infer/errors.slarp) | Type inference: its errors, which wait for the ones of gen |
| `Infer.Syntax` | [`infer/syntax.slarp`](../src/compiler/infer/syntax.slarp) | Type inference: types as they are written, with their variables |
| `Infer.Functions` | [`infer/functions.slarp`](../src/compiler/infer/functions.slarp) | Type inference: one function, or a group that call each other, at a time |
| `Infer.Expressions` | [`infer/expressions.slarp`](../src/compiler/infer/expressions.slarp) | Type inference: the type of every form |
| `Gen.Instructions` | [`gen/instructions.slarp`](../src/compiler/gen/instructions.slarp) | The MLIR instructions that the rest of gen is made of |
| `Gen.Scope` | [`gen/scope.slarp`](../src/compiler/gen/scope.slarp) | The locals that are in scope |
| `Gen.Ownership` | [`gen/ownership.slarp`](../src/compiler/gen/ownership.slarp) | Moves and borrows: who owns a value, and what a reference may outlive |
| `Gen.Drops` | [`gen/drops.slarp`](../src/compiler/gen/drops.slarp) | Drop functions: which type has one, what may not be copied, and the call |
| `Gen.Expressions` | [`gen/expressions.slarp`](../src/compiler/gen/expressions.slarp) | Code for expressions: checks types and ownership, and writes MLIR |
| `Gen.Arrays` | [`gen/arrays.slarp`](../src/compiler/gen/arrays.slarp) | Code for arrays |
| `Gen.Layout` | [`gen/layout.slarp`](../src/compiler/gen/layout.slarp) | How a sum type lies in memory |
| `Gen.Data` | [`gen/data.slarp`](../src/compiler/gen/data.slarp) | Code for structs, sums and match |
| `Gen.Asm` | [`gen/asm.slarp`](../src/compiler/gen/asm.slarp) | Code for `asm`: instructions that the language has no word for |
| `Gen.Forms` | [`gen/forms.slarp`](../src/compiler/gen/forms.slarp) | Code for a call, and for every list: which built-in form it is |
| `Gen.Closures` | [`gen/closures.slarp`](../src/compiler/gen/closures.slarp) | Code for lambdas and function values |
| `Gen.Instances` | [`gen/instances.slarp`](../src/compiler/gen/instances.slarp) | A generic function, once for each type it is used with |
| `Gen.Helpers` | [`gen/helpers.slarp`](../src/compiler/gen/helpers.slarp) | The functions that the compiler writes itself: drop, copy, and the strings |
| `Gen.Show` | [`gen/show.slarp`](../src/compiler/gen/show.slarp) | The same for `show`: what a value of each type looks like |
| `Declare` | [`declare.slarp`](../src/compiler/declare.slarp) | The top-level forms: types, globals and signatures |
| `Settle` | [`settle.slarp`](../src/compiler/settle.slarp) | Give every type that is used its fields and layout, and generate each function |
| `Linker` | [`linker.slarp`](../src/compiler/linker.slarp) | The names that the linker sees: what is registered, and what is exported |
| `Ask` | [`ask.slarp`](../src/compiler/ask.slarp) | The value of an expression, or a run of the tests: the same program with another `main` |
| `Sigs` | [`sigs.slarp`](../src/compiler/sigs.slarp) | What a file defines, with the types |

Every file starts the same way:

- `(use ...)` lists the modules whose names it uses. That is all a module depends on.
- `(private ...)` lists the names that are only for the module itself. Whatever is not
  in that list, other modules may use. Take a name out of the list when you need it
  elsewhere, and put new helpers in.

Inside `Infer`, `Errors` means `Infer.Errors`, as [any name](modules.md#what-a-name-means) is
looked up from the inside out. So no module at the top has the name of one inside
`Expand`, `Infer` or `Gen`: that is why it is `Diagnostics` next to `Infer.Errors`, and
`Expand.State` next to `Tables`.

## Ownership, inside

For every local, the compiler notes whether it was moved, and which range of locals it may borrow
from. There are no lifetimes in types, and there is no analysis afterwards.

- The range belongs to the value, not to its type. Whatever is built from a value gets its
  range (`absorb-value`), if its type can hold a reference or a function (`borrows`).
- A reference has a second range, for what it points to. That is what `@` leaves.
- Ranges only grow. `gen-while` generates a loop again if a `set!` in it made one grow,
  because the start of the loop also follows its end. It throws away the first attempt.
- None of this exists at runtime: a reference in a struct or a closure is a pointer.

Moving a value out of a slot leaves zeroes, and dropping zeroes does nothing. So each
scope can drop all its locals, without knowing at runtime which were moved.

A type with a [drop function](ownership.md#run-code-when-a-value-is-dropped) is managed, and a value of
it is never all zero: a struct ends in a byte that is 1, and the tags of a sum start at 1
(`tag-of`). `.drop` looks at that, calls the function and then drops the fields. Drop functions need
two more things, in `Gen.Drops`:

- **Copies.** `find-owned` says whether a type has a drop function somewhere inside. Function types do
  not show what they captured. So `note-copy` and `note-capture` write down which are copied
  and which hold what, and `check-copies` compares them when all code has been generated.
- **Looking back.** Dropping memory never follows a reference, but a drop function may. So a
  local that was moved in one branch only (`env-kept`) still counts as borrowing. A loop that fills
  a moved local again is generated once more, as its second round starts with a value.

## Show, inside

`(show x)` calls `.show<t>`, which adds the text of a value of type `t` to an array. The first use
of a type asks for its function (`ask-show`), and writing that asks for those of the types inside it,
until there are no new ones. A program without `show` has none of this in its MLIR.

- `emit-show-fn` is the one place that decides how a value of a type looks, also when it is inside
  another. If a type could bring its own, that would go there.
- `show` is not a reserved name, unlike the other built-in forms. `classify` only sees it in a program that
  defines no `show`, `ns-classify` treats it as any other name, and a local comes first.
- The digits of a float are worked out exactly, in integers of 1152 bits. So that needs no table of
  powers and no C function. The code for it is only there if the program shows a float.

## Check, sigs, eval and test

For these commands, `slarp` sets `Ask.asked` before it calls `compile`. Without that, the compiler adds none of what follows
to the MLIR.

- `check` is the compiler with its output thrown away. The cause and the fix come from
  [`src/explain.slarp`](../src/explain.slarp), which looks the message up in the tables of `docs/errors.md`, next to `slarp`.
  `./nob.slarp docs-test` checks that it finds every message there.
- `sigs` writes the output of `emit-sigs` instead of the MLIR, when everything has been checked.
- `eval` and `test` add a function `.main` to the program. `add-asked` does that after the expander, so that the forms are
  known and flat.
  - `is-main` says that the system calls `.main`. The `main` of the program is then a function like any other.
  - `Ask` also adds what `.main` needs, written in Slarp, because the program may not include the library.
  - No program can use a name with a dot in front: `ns-meaning` only takes one from a node in `own-ctx`, which `Ask` gives to
    the names it writes. So safe code cannot call `.fork`.
  - A test reports how it went on a socket that the tests share, because the test itself decides its exit code.
- Two forms only mean something in there. `(.show x)` is a `show` that takes `x`, whatever its type. `(.test ...)`
  becomes its argument if inference finds that the test gives a `Bool`, and nothing otherwise: see `settle-test`.
- The result is a program that runs as any script.

## Modules and macros, inside

A module is a prefix and nothing else. So the expander has three rounds over the top-level
forms, and no step after it changes.

1. **Survey** notes every name that is defined, with its module in front, and every `use`,
   `private` and macro.
2. **Flatten** opens each `defmodule` and top-level `do`, and runs macro calls at the top
   level, until only definitions are left.
3. **Walk** goes through each body. It replaces a macro call by what the macro returns, and
   each name by its full name, [looked up](modules.md#what-a-name-means) from where it was
   written.

A macro is run by a small evaluator, `dy-eval`. Its values are the nodes of the reader,
so a form is a value as it is. The program that comes out is the same, byte for byte, as
if it had been written out by hand: `tests/run.slarp` compares the two.

For every name, the compiler keeps where it was written (`node-ctx`) and by whom (`node-mark`): the
program, or one expansion of a macro. A name is looked up where it was written, so a template keeps
its meaning where the macro is called, private names included.

A local binds only the names of its own writer. So does a definition, and `ns-own` looks for that
before anything else: the nearest that the same expansion defined, or else, for a macro that a macro
made, the nearest that its maker defined. A form that a macro puts in a macro it makes still belongs
to the caller, but is no longer where the caller wrote it. So it gets a mark of its own, below zero.

The steps after this one go by the name alone. So the walk gives a local another name, such as
`total~7`, when a macro wrote it, or when it has the name of something a macro means.

A sealed module is a `defmodule` form, not a name. So `check-sealed` in `Expand.Guard` looks once, after
everything is flat, at where each module, definition and macro stands (`ctx-within`). Three checks cannot wait
that long:

- `check-given` looks at each call for a macro of the module that gives its names to a macro it got from its
  caller. In that case the name of the macro was there before (`older`), and the names were not.
- `check-named` does the same for `set!` and `export`, which take a name too.
- `check-returned` is for a `defndynamic`, which hands code to whoever calls it. If the caller is outside, it marks the
  names in that code that the module wrote as lent (`node-lent`). `ns-meaning` then keeps what is private from them,
  whenever they are looked up.

Safe code is what `include-safe` read. Every node knows whether safe code wrote it (`node-safe`, from `now-safe` when
the node is made), as every name knows where it was written. While the evaluator runs safe code, everything it
makes is safe code. `Source` reads those files after all others, so that what is trusted does not depend on the
order. `Expand.Guard` then checks at three moments:

- Before the walk, `check-owners` looks at what safe code defines.
- During the walk, `check-name` and `check-set` look at what its names mean.
- After the walk, `check-forms` looks at the program that comes out.

The steps after that treat safe code as any other, except that `gen-arith` makes a bad division in it stop the program.

What safe code can do outside the program does not come from a list of names. During the walk, `note-used` writes down every name that is not
a local, with the top-level form it ends up in. Then `check-outside` marks what reaches C, the machine, or a value that only a sealed
module can make, then what uses that, and so on until nothing is added. It stops at what is offered (`ns-offered`) and at the
functions that print (`speaks`). A marked name in a form of safe code is an error, also if a macro of trusted code wrote it. The check
looks at the program after the macros, so there is no other way to write a name. The price is that a function that is only mentioned
counts as called. A local is not mistaken for a function.

`tests/authority.slarp` checks the same for `std/` without the compiler: it reads the library as text, works out which C functions each
definition can end up in, and tries to use it from safe code. What may be used has to be in the list in that file, with its reason and
the C functions it calls.

Why not in MLIR? MLIR has nested modules, and can rewrite itself with patterns. But
names and macros have to be settled before types are, and types before there is any MLIR
to write. And a nested `module @Geo` does not help: `func.call` cannot name a function
in another module. So the front end handles modules and macros, and the back end gets a flat program.

## Bootstrapping

You need a Slarp compiler to compile the Slarp compiler. As in
[Porth](https://gitlab.com/tsoding/porth), a compiled copy of itself is checked in: `bootstrap/slarp.wasm`. It is a [WebAssembly module](webassembly.md), so the same file
works on every system that has Node.js or Bun. `node bootstrap/slarp.mjs` lets it make a first
`./slarp` of the source. With that you run `nob.slarp`, which builds the source with the bootstrap once more, lets the result
build itself, checks that it reproduces its own output exactly, and puts it in place. `JS=bun ./nob.slarp` does that with Bun.

If you break `./slarp`, it cannot run `nob.slarp` either. Then run `node bootstrap/slarp.mjs` again.

Do the same if `./nob.slarp` fails after a `git pull`. Your `./slarp` is then older than the source, and may not know what that uses. One from before
Slarp had its own back end still looks for LLVM:

```sh
node bootstrap/slarp.mjs
./nob.slarp
```

The module is [`src/bootstrap.slarp`](../src/bootstrap.slarp): both halves of the compiler, without the command around them. A module cannot
open files or start a second process. [`slarp.mjs`](../bootstrap/slarp.mjs) reads the files for it, and runs the module three times: for the program,
for its [runtime](#the-runtime), and to make an executable of the two. It can make that for any `--target` but `wasm`, also on a system where
Slarp itself does not run yet, such as Windows:

```sh
node bootstrap/slarp.mjs com examples/primes.slarp -o primes.exe --target windows-x64
```

So `src/`, `runtime/`, `nob.slarp`, `std/cmd.slarp` and `std/malloc.slarp` can only use what the *bootstrap* knows, not
everything in these docs. The rest of `std/` and the tests are free to use it all.
To use a new feature in the compiler:

1. Build the feature without using it, with tests. Commit.
2. Run `./nob.slarp bootstrap`. It writes `bootstrap/slarp.wasm`, the same on any system. Commit only that.
3. Now the compiler may use it.

`./nob.slarp check-bootstrap` checks that this file is what the bootstrap before it makes of
the source, byte for byte. So you can check that the module in the repository comes from its source. Never edit it by hand, and do not squash a new bootstrap together with a feature
that it needs.

## Add something to the language

1. Write a program that uses it, in `tests/`, with the output you expect.
2. For a built-in form, change `classify` and `infer-form` in `Infer.Expressions` for its
   type, and `gen-list` in `Gen.Forms` for its code. If it binds names, as `let` does, or
   takes a type, as `the` does, teach that to `scan-list` in `Gen.Closures` and to
   `ns-walk-list` in `Expand.Walk` as well. A new built-in type that is not a number goes
   in `ns-is-type-word` in `Expand.Names`.
   Does it make or follow a raw pointer, call C, or skip a check? Then add it to `unsafe-form`, `unsafe-top` or
   `unsafe-function`, at the top of `Expand.Guard`, and to the table in [Safe code](safe-code.md). The same goes for
   a function in `std/` that believes what it is told about memory. The compiler finds one that reaches the outside world by
   itself, and refuses it. If safe code should have it after all, `offer` it, and give the reason in
   [`tests/authority.slarp`](../tests/authority.slarp).
3. For a new rule, add to [`tests/errors.md`](../tests/errors.md) a program that is rejected and a
   similar one that is accepted. Add to [`tests/mutants.md`](../tests/mutants.md) a change that
   takes the rule out of the compiler.
4. Document it. A new error message has to be in [Errors](errors.md).

| Check | Tells you |
| --- | --- |
| `./nob.slarp test` | The compiler reproduces itself, and the tests pass |
| `./nob.slarp mutants` | Whether the tests notice a broken rule |
| `./nob.slarp lean` | Whether the [proof](ownership.md#is-it-true) holds, and the compiler agrees with it |
| `./nob.slarp docs-test` | Whether the examples in these pages work |
| `./nob.slarp check-bootstrap` | Whether the bootstrap is what the one before it makes of the source |
| `./nob.slarp native-test` | Whether programs do the same with and without the steps of the back end that only make them better |
| `./nob.slarp wasm-test` | Whether programs, and the compiler itself, do the same as [WebAssembly](webassembly.md). It needs Node.js |
| `./nob.slarp os-test` | Whether [SlarpOS](../slarpos) works, in the emulator. That also runs the compiler and most test programs on it |

`./nob.slarp test Modules` runs only the checks with that word in their name, and
`./nob.slarp mutants borrow` only those mutants. How to run a part, and how to judge a
failure, is in [the verify skill](../.agents/skills/verify-slarp/SKILL.md).

## Add or change a page

1. Write `docs/<topic>.md`, starting with a `# Title`.
2. Add it to [the topic list](README.md) with a one-line description.
3. Run `./nob.slarp docs-test`.

A `clojure` block has to be a whole program, because the tests compile it. Put a
`text` block after it with what it prints, or with the error you want to show. Use
inline code for anything smaller.

A program with its output after it runs from another directory. So it can include the library, but not a file of the repository
such as `examples/plugin.slarp`. Leave the `text` block out for such a program: then the tests only compile it.

The tests also run a `sh` block that starts with `$ slarp`. It has to show what a terminal would: commands after `$ `, with
their output. The commands can use a program of the same page that starts with its file name, as `; shop.slarp` does. Other
`sh` blocks do not run.

Link to other topics by file name, like `[Start](start.md)`.

## Limits

The compiler allocates nothing. All its tables have a fixed size, and
`check-room` stops the compiler when one is full. A limit is a `def` whose name starts with `max-`, right above its tables.
To raise it, change both that number and the size of each table below it. The back end has tables of its own, in `src/native/`, and says
`too much of something in this program`.

These are the main ones. The source has the others.

| What | At most |
| --- | --- |
| Source, all files together | 4 MB |
| Output | 16 MB |
| Different names | 20,000 |
| Included files | 1,000 |
| Nodes: names, numbers, strings and lists, in the source and made by macros | 500,000 |
| Brackets inside each other | 1,000 |
| Modules, counting each file and each `defmodule` | 10,000 |
| Times a macro call makes another macro call | 1,000 |
| Forms that a macro evaluates inside each other. A call in an `if` is two | 2,000 |
| Forms that macros evaluate, all together | 10,000,000 |
| Forms that `=` compares in macros, all together | 10,000,000 |

A program with macros reaches the limits for nodes and for depth of evaluation first. What a macro
works out on the way counts as nodes too: a number, a `Bool` or the rest of a list is a new node.
