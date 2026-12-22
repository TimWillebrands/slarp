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
2. **Declare.** First all types, then all globals and signatures. That is why order is free.
3. **Infer.** Each function body is typed by unification. Functions that call each other are
   done together. What stays open becomes a type variable. This leaves the types that are
   not obvious, such as that of `[]`, in `node-type`.
4. **Generate.** `gen` walks the body once more. It checks types and ownership, and writes
   MLIR as it goes. Every variable gets a stack slot, which LLVM removes again. Lambdas
   wait until their function is finished.
5. **Instances.** Every generic function that was used, for every type it was used with,
   goes through steps 3 and 4 again. That can ask for more instances.
6. **Helpers.** A drop and a copy function for each managed type, and the string literals.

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
   its code.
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
