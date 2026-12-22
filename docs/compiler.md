# Compiler

One file, [`src/slarpc.slarp`](../src/slarpc.slarp), written in Slarp. It reads Slarp on
stdin and writes MLIR to stdout. The [`slarp`](../slarp) script does the rest.

| Step | By | Makes |
| --- | --- | --- |
| Compile | `build/slarpc` | `x.mlir` |
| Lower to the LLVM dialect | `mlir-opt` | `x.llvm.mlir` |
| Translate | `mlir-translate` | `x.ll` |
| Optimise and link | `clang -O2` | `x` |

`SLARPC` picks another compiler, `LLVM` another LLVM.

## From source to MLIR

1. **Read.** Text becomes a table of nodes. `include` reads the other file on the spot. A line
   number also says which file it is in.
2. **Expand.** `expand-program` runs every macro and writes every name in full. What it
   leaves has no `defmodule`, `use`, `private` or `defmacro` in it, and the steps below
   know nothing of them. See [Modules and macros, inside](#modules-and-macros-inside).
3. **Declare.** First all types, then all globals and signatures. That is why order is free.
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
is all there is: no lifetimes, no analysis afterwards.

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
if it had been written out by hand: `tests/run.sh` compares the two.

Every name knows where it was written (`node-ctx`) and by whom (`node-mark`): the program,
or one expansion of a macro. A name is looked up where it was written, so a template
keeps its meaning where the macro is called, private names included. A local binds only
the names of its own writer. The steps after this one go by the name alone, so the walk
gives a local another name, such as `total~7`, when it is a macro's, or when it has the
name of something a macro means.

Why not in MLIR? MLIR has nested modules, and can rewrite itself with patterns. But
names and macros have to be settled before types are, and types before there is any MLIR
to write. And a nested `module @Geo` does not get far: `func.call` cannot name a function
in another module, and `mlir-translate` leaves what is in one out of the LLVM IR. So
modules and macros are a matter of the front end, and MLIR gets a flat program.

## Bootstrapping

You need a Slarp compiler to compile the Slarp compiler. As in
[Porth](https://gitlab.com/tsoding/porth), a compiled copy of itself is checked in:
`bootstrap/slarpc.mlir`. `make` uses it to build the source, then lets the result
build itself, until it reproduces its own output exactly.

So `src/slarpc.slarp` can only use what the *bootstrap* knows, not everything in these docs.
To use a new feature in the compiler:

1. Build the feature without using it, with tests. Commit.
2. Run `make bootstrap`. Commit only `bootstrap/slarpc.mlir`.
3. Now the compiler may use it.

`make check-bootstrap` checks that the file is what the commit before it produces. Never edit
it by hand.

## Add something to the language

1. Write a program that uses it, in `tests/`, with the output you expect.
2. For a built-in form, change `classify` and `infer-form` for its type, and `gen-list` for
   its code. If it binds names, as `let` does, teach that to `scan-list` and to
   `ns-walk-list` as well. A new built-in type goes in `ns-is-type-word`.
3. For a new rule, add to `tests/run.sh` a program that is rejected and a similar one that is
   accepted. Add to `tests/mutants.py` a version of the compiler without the rule.
4. Document it. A new error message has to be in [Errors](errors.md).

| Check | Tells you |
| --- | --- |
| `make test` | The compiler reproduces itself, and the tests pass |
| `make mutants` | Whether the tests notice a broken rule |
| `make lean` | Whether the [proof](ownership.md#is-it-true) holds, and the compiler agrees with it |
| `make docs-test` | Whether the examples in these pages work |
| `make check-bootstrap` | Whether the bootstrap is honest |

How to judge a failure is in [the verify skill](../.agents/skills/verify-slarp/SKILL.md).

## Limits

The compiler allocates nothing. All its tables have a fixed size, and
`check-room` stops when one is full. To raise a limit, change both.

| What | At most |
| --- | --- |
| Source, all files together | 4 MB |
| Output | 16 MB |
| Different names | 20,000 |
| Included files | 1,000 |
| Brackets inside each other | 1,000 |
| Modules, counting each file and each `defmodule` | 10,000 |
| Times a macro call makes another macro call | 1,000 |
| Forms that `=` compares in macros, all together | 10,000,000 |
