# Compiler

Read this before you change Slarp itself: it has the parts of the compiler, how to add something, how to check it, and where the first compiler comes from. Each part has
its own page:

| To change | Read |
| --- | --- |
| A form, a type, a rule about ownership, modules or macros | [Front end](front-end.md) |
| What an error says, or `slarp check`, `sigs`, `look`, `eval` and `test` | [Diagnostics](diagnostics.md) |
| `slarp fmt`, `lint`, `editor` or `docs` | [fmt, lint, editor and docs](diagnostics.md#fmt-lint-editor-and-docs) |
| The machine code, a processor, or a system that programs run on | [Back end](back-end.md) |
| These pages | [Add or change a page](#add-or-change-a-page) |

## The parts

The compiler is written in Slarp, in [`src/`](../src). [`src/slarpc.slarp`](../src/slarpc.slarp)
is the front end: it reads Slarp on stdin and writes the *IR*, simple instructions as text, to stdout. [`src/native.slarp`](../src/native.slarp)
is the back end: it reads that text and makes a program. [`src/slarp.slarp`](../src/slarp.slarp) is the
command around them. They use no other program, and nothing else reads the IR.

| Step | By | Makes |
| --- | --- | --- |
| Compile the program, and [the runtime](back-end.md#the-runtime) of the target | The front end, each in a process of its own | The IR, in files without a name |
| `slarp x.slarp` | The back end, in a process of its own. Then `os_run` of the runtime starts what it made | A running program |
| `slarp com x.slarp` | The back end | An executable, for `--target pi4` [an image](freestanding.md#an-image), or with `--library` [a shared library](c.md#make-a-shared-library) |
| `slarp asm x.slarp` | The back end | Text for [an assembler](c.md#use-it-from-c) |
| `slarp check x.slarp`, `slarp sigs x.slarp`, `slarp look x.slarp main` | Only the front end | [The errors, the types, or definitions](diagnostics.md#check) |

To see the IR of a program, run `slarp ir x.slarp`. `slarp com x.ir` makes a program of
it.

## Add something to the language

1. Write a program that uses it, in `tests/`, with the output you expect.
2. For a built-in form, change `classify` and `infer-form` in `Infer.Expressions` for its
   type, and `gen-list` in `Gen.Forms` for its code. If it binds names, as `let` does, or
   takes a type, as `the` does, teach that to `scan-list` in `Gen.Closures` and to
   `ns-walk-list` in `Expand.Walk` as well. A new built-in type that is not a number goes
   in `ns-is-type-word` in `Expand.Names`.
   If it makes or follows a raw pointer, calls C, or skips a check, add it to `unsafe-form`, `unsafe-top` or
   `unsafe-function`, at the top of `Expand.Guard`, and to the table in [Safe code](safe-code.md). Do the same for
   a function in `std/` that does not check what its caller says about memory. You do not have to add a function that reaches the outside world: the compiler finds it
   and refuses it in safe code. If it reads, writes or calls something in a new way, note that as an event in `Gen.Reach`, or [the check for data races](front-end.md#threads) does not
   see it. If safe code should be able to use it, `offer` it, and give the reason in
   [`tests/authority.slarp`](../tests/authority.slarp).
3. For a new rule, add to [`tests/errors.md`](../tests/errors.md) a program that is rejected and a
   similar one that is accepted. Add to [`tests/mutants.md`](../tests/mutants.md) a change that
   takes the rule out of the compiler.
4. Document it. A new error message has to be in [Errors](errors.md).
5. Run [the checks](#check-a-change). If the compiler should use it too, [the bootstrap](#use-a-new-feature-in-the-compiler) comes first.

## Check a change

| Check | Tells you |
| --- | --- |
| `./nob.slarp` | Whether the source compiles, and the new `./slarp` reproduces itself. Do this after every change |
| `./nob.slarp test` | Whether the tests pass |
| `./nob.slarp mutants` | Whether the tests notice a broken rule |
| `./nob.slarp lean` | Whether the [proof](ownership.md#is-it-true) holds, and the compiler agrees with it |
| `./nob.slarp docs-test` | Whether the examples in these pages work |
| `./nob.slarp check-bootstrap` | Whether the bootstrap is what the one before it makes of the source |
| `./nob.slarp native-test` | Whether programs do the same with and without the steps of the back end that only make them better |
| `./nob.slarp wasm-test` | Whether programs, and the compiler itself, do the same as [WebAssembly](webassembly.md), and whether the source makes a good next bootstrap |
| `./nob.slarp gpu-test` | Whether [shaders](gpu.md) do the same as the functions that they are made from, on this graphics processor and on a simulated V3D |
| `./nob.slarp windows-test` | Whether `slarp.exe` does the same as `./slarp`, and makes itself again. It needs Wine. CI does it on Windows |
| `./nob.slarp os-test` | Whether [SlarpOS](../slarpos) works, in the emulator. That also runs the compiler and most test programs on it |

`./nob.slarp test Modules` runs only the checks with that word in their name, and
`./nob.slarp mutants borrow` only those mutants. How to run a part, and how to judge a
failure, is in [the verify skill](../.agents/skills/verify-slarp/SKILL.md).

## Bootstrapping

You need a Slarp compiler to compile the Slarp compiler. So the repository has a compiled copy, as that of [Porth](https://gitlab.com/tsoding/porth) does:
`bootstrap/slarp.wasm`, a [WebAssembly module](webassembly.md) that is the same for every system. Node.js runs it:

```sh
node bootstrap/slarp.mjs    # makes ./slarp
./nob.slarp                 # makes it again, and checks that it reproduces itself
```

`./nob.slarp` starts from the bootstrap too, whenever the source has changed. The compiler that it makes then compiles itself, which has to give the
same file, byte for byte. That file becomes the new `./slarp`.

### If ./slarp does not work

`nob.slarp` is a script that `./slarp` runs. So if you break `./slarp`, or if it is too old for the source after a `git pull`, `./nob.slarp` fails as
well. Run the two commands above again.

### Use a new feature in the compiler

The bootstrap compiles `src/`, `runtime/`, `nob.slarp`, `std/cmd.slarp` and `std/malloc.slarp`. So these can only use what the *bootstrap* knows, not
everything in these docs. The rest of `std/` and the tests are free to use it all. To use something new in the compiler:

1. Build the feature without using it, with tests. Commit.
2. Run `./nob.slarp bootstrap`. If the tests pass, it writes `bootstrap/slarp.wasm`, the same on any system. Commit only that.
3. Now the compiler may use it.

Never edit the module by hand, and do not squash a new one together with a feature that it needs: `./nob.slarp check-bootstrap` makes it again from
the source of its commit, with the bootstrap before it, and compares every byte. So anybody can check that the module comes from its source.

### What is in the module

As little as possible: the front end, and the part of the back end that makes WebAssembly. It knows no processor and no system, so there is a step in between:

| Step | Compiles | To |
| --- | --- | --- |
| `bootstrap/slarp.wasm` | [`src/bootstrap-native.slarp`](../src/bootstrap-native.slarp) | A module of the compiler as it is in `src/` now, with all targets. It is not kept |
| That module | `src/slarp.slarp` | `./slarp` |

A new target, or a mistake in the code for a processor, therefore never needs a new bootstrap. The source of the module itself is
[`src/bootstrap.slarp`](../src/bootstrap.slarp).

With a file and a target, the script makes the compiler for another system, also where Slarp itself does not run:

```sh
node bootstrap/slarp.mjs slarp.exe windows-x64
```

[`slarp.mjs`](../bootstrap/slarp.mjs) is the only part that is not Slarp. It opens the files, and gives the module five functions that work as in C:
`open`, `close`, `read`, `write` and `exit`. Another program that runs WebAssembly can do the same, if it knows [vectors](vectors.md). The script
stops in Bun, because version 1.2.15 now and then runs the module wrong.

## Add or change a page

Write each page for one kind of reader. If a page gets a second kind, split it.

1. Write `docs/<topic>.md`, starting with a `# Title`. Say in the first lines who it is for, or what it lets them do.
2. Add it to [the topic list](README.md) with a one-line description.
3. Run `./nob.slarp docs-test`. It also finds links to a page or a heading that does not exist.

A `clojure` block has to be a whole program, because the tests compile it. Put a
`text` block after it with what it prints, or with the error you want to show. Use
inline code for anything smaller.

A program with its output after it runs from another directory. So it can include the library, but not a file of the repository
such as `examples/plugin.slarp`. Leave the `text` block out for such a program: then the tests only compile it.

The tests also run a `sh` block that starts with `$ slarp`. It has to show what a terminal would: commands after `$ `, with
their output. The commands can use a program of the same page that starts with its file name, as `; shop.slarp` does. Other
`sh` blocks do not run.

Link to other topics by file name, like `[Start](start.md)`.
