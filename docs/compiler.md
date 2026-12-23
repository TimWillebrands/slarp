# Compiler

One file, [`src/slarpc.slarp`](../src/slarpc.slarp), written in Slarp. It reads Slarp on
stdin and writes MLIR to stdout. [`src/slarp.slarp`](../src/slarp.slarp) is the command
around it. That connects these with pipes:

| Step | By | Makes |
| --- | --- | --- |
| Compile | `slarp`, in a process of its own | MLIR |
| Lower to the LLVM dialect | `mlir-opt` | MLIR |
| Translate | `mlir-translate` | LLVM IR |
| `slarp x.slarp` | `lli` | A running program |
| `slarp com x.slarp` | `clang -O2` | An executable |

To see what happens in between, start with `slarp mlir x.slarp`. `slarp com x.mlir` takes it
from there.

| Variable | Picks | Otherwise |
| --- | --- | --- |
| `LLVM` | The LLVM, by its prefix | The usual places of Homebrew and apt |
| `SLARP_STD` | The standard library | `std/` next to `slarp` |
| `SLARP_FILE` | The path of a program on stdin, for errors and to find what it includes | `<stdin>`, and the current directory |

## From source to MLIR

1. **Read.** Text becomes a table of nodes. `include` reads the other file on the spot. A line
   number also says which file it is in.
2. **Expand.** `expand-program` runs every macro and writes every name in full. What it
   leaves has no `defmodule`, `use`, `private` or `defmacro` in it, and the steps below
   know nothing of them. See [Modules and macros, inside](#modules-and-macros-inside).
3. **Declare.** First all types, then all globals and signatures. That is why order is free.
   The fields of a generic type are kept as terms with variables in them. Each type it is
   used at gets fields and a layout of its own, in `settle`.
4. **Infer.** Each function body is typed by unification. Functions that call each other are
   done together. What stays open becomes a type variable. This leaves the types that are
   not obvious, such as that of `[]`, in `node-type`.
5. **Generate.** `gen` walks the body once more. It checks types and ownership, and writes
   MLIR as it goes. Every variable gets a stack slot, which LLVM removes again. Lambdas
   wait until their function is finished.
6. **Instances.** Every generic function that was used, for every type it was used with,
   goes through steps 4 and 5 again. That can ask for more instances.
7. **Helpers.** A drop and a copy function for each managed type, and the string literals.

Types are checked twice. Inference finds out what is what, `gen` has the last word. If
both see an error, the one from `gen` is shown.

## Ownership, inside

Every local knows whether it was moved, and which range of locals it may borrow from. That
is all there is: no lifetimes in types, no analysis afterwards.

- The range belongs to the value, not to its type. Whatever is built from a value gets its
  range (`absorb-value`), if its type can hold a reference or a function (`borrows`).
- A reference has a second range, for what it points to. That is what `@` leaves.
- Ranges only grow. `gen-while` generates a loop again if a `set!` in it made one grow,
  because the start of the loop also follows its end. It throws away the first attempt.
- At runtime there is nothing of this: a reference in a struct or a closure is a pointer.

Moving a value out of a slot leaves zeroes, and dropping zeroes does nothing. So each
scope can simply drop all its locals. It does not need to know what was moved at runtime.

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

Every name knows where it was written (`node-ctx`) and by whom (`node-mark`): the program,
or one expansion of a macro. A name is looked up where it was written, so a template keeps
its meaning where the macro is called, private names included. A local binds only the
names of its own writer, and so does a definition, before anything else is looked up
(`ns-own`): the nearest that the same expansion defined, or else, for a macro that a macro
made, the nearest that its maker defined. A form that a macro puts in a macro it makes is
still its caller's, but no longer where the caller wrote it: it gets a mark of its own,
below zero. The steps after this one go by the name alone, so the walk gives a local
another name, such as `total~7`, when it is a macro's, or when it has the name of
something a macro means.

Why not in MLIR? MLIR has nested modules, and can rewrite itself with patterns. But
names and macros have to be settled before types are, and types before there is any MLIR
to write. And a nested `module @Geo` does not get far: `func.call` cannot name a function
in another module, and `mlir-translate` leaves what is in one out of the LLVM IR. So
modules and macros are a matter of the front end, and MLIR gets a flat program.

## Bootstrapping

You need a Slarp compiler to compile the Slarp compiler. As in
[Porth](https://gitlab.com/tsoding/porth), a compiled copy of itself is checked in:
`bootstrap/slarp.mlir`. [One command](start.md#run-your-first-program) turns that into a first
`./slarp`. It runs `nob.slarp`, which builds the source with the bootstrap, lets the result
build itself, checks that it reproduces its own output exactly, and puts it in place.

If you break `./slarp`, it cannot run `nob.slarp` either. Then use that one command again.

So `src/`, `nob.slarp` and `std/cmd.slarp` can only use what the *bootstrap* knows, not
everything in these docs. The rest of `std/` and the tests are free to use it all.
To use a new feature in the compiler:

1. Build the feature without using it, with tests. Commit.
2. Run `./nob.slarp bootstrap`. Commit only `bootstrap/slarp.mlir`.
3. Now the compiler may use it.

`./nob.slarp check-bootstrap` checks that the file is what the bootstrap before it makes of
the source. Never edit it by hand, and do not squash a new bootstrap together with a feature
that it needs.

## Add something to the language

1. Write a program that uses it, in `tests/`, with the output you expect.
2. For a built-in form, change `classify` and `infer-form` for its type, and `gen-list` for
   its code. If it binds names, as `let` does, or takes a type, as `the` does, teach that to
   `scan-list` and to `ns-walk-list` as well. A new built-in type that is not a number goes
   in `ns-is-type-word`.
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
| `./nob.slarp check-bootstrap` | Whether the bootstrap is honest |

`./nob.slarp test Modules` runs only the checks with that word in their name, and
`./nob.slarp mutants borrow` only those mutants. How to run a part, and how to judge a
failure, is in [the verify skill](../.agents/skills/verify-slarp/SKILL.md).

## Limits

The compiler allocates nothing. All its tables have a fixed size, and
`check-room` stops when one is full. To raise a limit, change both.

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

A program with macros reaches the nodes and the depth of evaluation first. What a macro
works out on the way counts as nodes too: a number, a `Bool` or the rest of a list is a new one.
