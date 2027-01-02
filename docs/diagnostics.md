# Diagnostics

How the compiler makes its errors, finds more than one, and answers `check`, `sigs`, `look`, `eval` and `test`. Read this before you change one of those, or
add a check that can fail. For what a user sees, look in [Errors](errors.md) and [Commands](commands.md).

## Errors

An error is one line, and below it the [facts](errors.md#what-the-compiler-knows). `error-begin` starts the message in the
body buffer, `fact` starts a line below the first, and `error-done` completes it. Only `error-stop` writes it and
ends the process.

- To report an error, pass the node that is wrong, not its line: `die-in`, `die-count`, `die-part`, and `expect v t n a` for part
  `a` of form `n`. Inference has the same functions with `ifail` in front. If `gen` may find a better error, inference keeps its own for later,
  with the facts that were true at that moment.
- This costs nothing for a program that compiles, except for `Gen.Lifetimes`. That module writes down where each local was bound and
  moved, and which value made it borrow from what, because the compiler cannot find that out afterwards.
- Check every name with `may-name` before you suggest it. It rejects names that are private there, that safe code cannot use, or that a macro made.
- A fact has to be true, and a `fix:` or `fits:` has to work if somebody follows it. If you are not sure, say nothing. `could-fit` compares two types
  without binding a variable. `Fixes` has the other checks, on the forms after the expander: `can-copy` for a `@`, `may-lend` for a `&`, `may-give` for a name
  by itself, and `may-copy` for a local that could have a copy of what it points to.
- Before you write a `fix:`, ask two things:
  - Does this place want this type? An error about ownership can come before one in the
    types of the same function, which waits in `deferred`. The missing `&` can then be the cause of both. So `wanted-at` says whether
    the place wants the value, a reference, or that this is unknown.
  - Did the author write this? `authored` tells that for a form with everything
    in it, and `by-hand` for the form alone. `place-of` goes from a name in a template to the form that the author gave to the macro.
- One function, `mistake`, makes all errors of inference, and the `ifail` functions are short ways to call it. Inference recurses as deep as the calls
  of the program, and every function that the back end inlines into `infer` takes room on the stack at each step.
  So keep rare code out of `infer` and the functions it calls, because `max-infer-depth` has to fit in 8 MB. The test `deep calls that fit` fails if it does not.
- For inference, a hole is a value with a new type variable as its type. From the first hole on, `define-top` generates nothing, but infers the rest.
  After that `check-holes` knows as much about the type as there is to know, and stops with the error. The function with the hole then counts as
  broken, like any other.

## More than one error

An error ends the process, and its tables are lost. So [`Rounds`](../src/rounds.slarp), in the `slarp` command, compiles the program again to find the
next one. Each round is a separate process, and gets a list of the functions that had an error in the rounds before. The last round finds nothing new.
A program without errors takes one round, so this costs it nothing.

- With `Broken.telling`, `error-stop` writes a line for `Rounds` in front of the error: a 0 byte, the number of the top-level form that the error is in, the node of
  that form, how to go on, and which functions and macros can be the cause. The forms are counted after **Flatten**, which gives the same ones each round.
- There are three ways to go on: `goes-on` without that form, `ends` if the program cannot do without it, or `ends-apart` if the error came outside
  the check of functions.
- Set `Broken.at-form` where you start on a form, before its first check. Set it to 0 where an error is about more than one form. 0 ends the run. A check that
  comes later, about a copy or `main`, has to set it again. Otherwise it still names the caller, so the caller gets this error, and its own error is lost.
- An error in an instance of a function of the library counts for the function of the program that asked for the instance. `Blame.culprit` finds that function.
- **A broken function** loses its body before **Walk**, so nothing in it is checked. With a `sig` it keeps its type. Without one it is in
  `fn-lost`, and every use of it gets a new type variable.
- **An unsure function** has such a variable in its type or its body: `fn-unsure`. The compiler does infer it, because an error that is there with a
  variable is there with any type. It does not generate it, because `gen` has to know all types. So its errors about ownership wait for the next run.
  A new check that needs the type of a function has to leave out unsure functions.
- **Blame.** A function without a `sig` can be wrong and still have a type. Then the errors are in its callers. So each error lists the
  functions without a `sig`, and the macros, that its types can come from. `Rounds.hide` shows one error for each of those, and none if that
  function has an error itself. `Blame` only looks at the forms. If in doubt, it lists too many.
- **A wrong form or a wrong type.** `die-in` and `ifail` are for a form that is wrong whatever the types are, and blame nobody. Use `die-use` or
  `ifail-use` if a type in it is wrong. An error about a local that was moved or borrowed, or about the type of a function as a whole, sets `at-name`. An error that
  only knows its line sets `at-line`.
- **The first error** that the first round finds is always shown. It is the same one that the compiler would show without rounds.
- **Functions that were not checked.** `Broken.skip` is for a function that is left out without an error in it. `missed-instances` tells whether a
  broken function can have asked for an instance, and `lacks-alloc` whether there would have been an error about `alloc`. In those cases the last
  round exits with `round-partly`, not `round-done`, and `Rounds.more` adds the line that there may be more errors. It also adds that line if an error
  was hidden, or ended the run.
- After an error `compile` stops before it writes the helpers, because a function that is left out may have asked for `alloc`.

If you add a check, ask of every error whether it can follow from a mistake in another function. If so, it needs one of the measures above. To test
that, break one function at a time in a large program: each should give one error. Then break several at once. Every function that gives an error
alone should then be in the list, or there should be the line about more errors.

We rejected two other designs. To go on in the same process, every check would need a value for what went wrong, in about 190 places that now never
return, and the tables would have to be repaired after half a function. A process for each function would cost time for programs without errors, and
the processes could not share which instances and strings there are.

SlarpOS does not set `telling`, so it shows only the first error. A source that
cannot be read twice, such as a pipe, also gives only the first error, with the line that there may be more.

## check

For `check` and the commands below, `slarp` sets `Ask.asked` before it calls `compile`. Without that, the compiler adds nothing of what follows
to the IR.

- `check` runs the front end and throws its output away. If the compiler wrote only the form below an error, the cause and the
  fix come from [`src/explain.slarp`](../src/explain.slarp), which looks the message up in the tables of `docs/errors.md`, next to `slarp`.
  `./nob.slarp docs-test` checks that it finds every message there.
- If there is no error, `check` goes on with [`Tries`](../src/compiler/tries.slarp). It makes instances of each generic function with a `sig` in the file,
  and checks them like any other. Each type variable gets a different type, because a function that only goes wrong if two of them are the same is right for its `sig`.
  - It tries whole numbers first. Every operation on a value works for those, so any error becomes a warning.
  - Then it tries closures, twice. Of all types that can be copied, closures have the strictest ownership: they own memory and may borrow. But they
    have no `+`, and cannot be in raw memory, and a `sig` cannot say that a function needs that. So the first try skips errors about ownership, which
    are those that go through `Gen.Lifetimes.about`: `Tries.stop` returns for them, and the compiler goes on. If there is any other error, the
    function was not meant for every type, and there is no warning. If there is none, the second try shows the errors about ownership.
  - An error ends the process, so `Rounds.try-all` does this in a process from `os_again`, which starts with a copy of all tables. That process
    reports through a pipe which function it begins and what the warning is. After an error, `try-all` starts the next process behind that function.
    Without errors one process is enough. A full table, or a crash, ends only that process. On Windows such a process starts from the beginning, as
    [for a test](#eval-and-test), so it first compiles the program again.
- A new error about when a value moves, ends or is borrowed has to call `about`. Otherwise it counts as something that the type does not support, and gives no warning.

## sigs and look

- When everything has been checked, `sigs` writes the output of `emit-sigs` instead of the IR.
- `look` does the same with `Look.look`, which finds names in the expanded program. Without a file that program is `std/all.slarp`, so add a new file of `std/` there.
- If `look` fails, `slarp` compiles once more, with `Ask.again`. `Source` then puts `std.slarp` in front of a program that has none.
  `sigs` only gets that second try if the first error can come from what is missing: `is-part` in [`src/slarp.slarp`](../src/slarp.slarp). If the second try
  fails too, `sigs` shows the first error, so that it always agrees with `check`.
- `look` treats code from `include-safe` as trusted, because it is not a check: see `minds-safety`. The other commands, `sigs` too, apply the rules of safe code.
- If `look` fails again, `error-end` still calls `Look.look`, if all definitions are known (`ns-final`). It takes a type from inference
  if that is done, and otherwise from the source. `Ask.expanded` says whether every name was written in full. If not,
  `look` prints no `reaches`.
- For `reaches`, `look` follows the same table of names as `check-outside`, from [the expander](front-end.md#modules-and-macros). `note-used` only fills that
  table for safe code and for `look`, so it costs other programs nothing. `look` cannot use `check-outside` itself: that does not run without safe code,
  stops at names that are offered, and does not say which C function it found. `is-given` works out from the types what the parameters can bring along.
- For raw memory, `Look.find-raw` keeps a mask for each function: a bit for each parameter that it only reads as a C string, and `all-raw` for any
  other access through a pointer. Every `Pointer.get`, `Pointer.set!` and `Array.append-raw` counts, unless `is-inside` sees a `static` with a number
  as index. `read-before` lists the functions of the library that somebody has checked by hand. A new library function that uses a pointer counts as
  raw memory until someone adds it to that list. A new built-in form that follows a pointer has to be in `name-use`.

## eval and test

`eval` and `test` add a function `.main` to the program, which then runs like any script. `add-asked` adds it after the expander, when all forms are
known and flat.

- `is-main` says that the system calls `.main`. The `main` of the program is then a function like any other.
- `Ask` also adds the functions that `.main` needs, written in Slarp, because the program may not include the library.
- No program can use a name that starts with a dot: `ns-meaning` only accepts one from a node in `own-ctx`, which `Ask` gives to
  the names it writes. So safe code cannot call `.again`.
- `Gen.Verdict` finds the places where a false comparison makes the test false. It adds code for that case only, which uses the values that were
  compared. So each value is worked out once, and inference and the messages of the compiler are the same as without tests.
- `Gen.Verdict` writes that text itself, with functions of `add-tests` such as `.words`, because the `alloc` of the program may count, fail or not
  exist. The `show` of the program normally writes to an array. If it gets the address of `.here` instead, `.show.byte` passes each byte to `.said`,
  which cuts the value off and escapes control bytes. After the cut `.going` is false, and `.show` starts on no other part. So a large value costs
  little, although `.show` still walks an array to its end.
- `settle-tests` decides which functions are a test, right before `.main` is checked, as it needs their types. It is not in `infer`, which has to stay small.
- For a test with parameters, `draw-test` writes a function that makes the inputs and calls the test. `Draws` writes the part for each type. Every choice in it is a
  number of `.pull`, which is random for a new input and comes from a tape for one that was there before. So `.shrink` needs to know nothing about types:
  it leaves out parts of the tape or makes its numbers smaller, and looks whether the test still fails in the same way.
- Each of these steps is a fork of the process of the test, without stdout and stderr. So a crash is a result like any other. Where a new process is not a copy,
  `os_copies` gives 0, and the steps are calls.
- `Draws` may only make what the test could make itself: `may-name` decides that, as for the names that an error suggests. So no input is a key that a module keeps to itself.
- All of this only runs if `.telling` says that this test is the one that runs, so a test that another one calls builds no text.
- A test reports its result on a socket that the tests share, because the test itself decides its exit code.
- Each test gets a process from `os_again`, with the number of that test. On macOS and Linux that is a `fork`. On Windows it is the program from its start:
  there `os_again` gives -2 for the tests before that one, which are left out, and then 0. The number is in the variable `SLARP_AGAIN`.
- Two forms exist only in this code. `(.show x)` is a `show` that takes `x`, whatever its type. `(.test ...)`
  becomes its argument if inference finds that the test gives a `Bool`, and nothing otherwise: see `settle-test`.

## fmt, lint, editor and docs

These use the reader of the compiler and nothing behind it. [`src/style.slarp`](../src/style.slarp) finds the files. It starts `slarp --fmt` or `slarp --lint` for each, because the tables of
the reader are for one file, and a mistake in its brackets ends the process.

- [`src/format.slarp`](../src/format.slarp) first has `Reader` read the file, which finds the mistakes. Then it reads the text again into its own forms, that keep the
  comments and the number of lines that end in front of each form. It prints those at once, and `place-of` says how far a line goes in.
- Before a list is printed, `align` gives the values in it their column, from the widths that `width-of` counts. In a module it only counts a value that is on one line: the forms of a module are
  printed one by one, and a later one can still get more lines.
- If a line is too wide, `mend` ends one more line somewhere, in `form-ends`, and prints that form of the file again. So what it prints only depends on
  the words and on where lines end, and a second run changes nothing.
- `same-words` compares what was printed with the source, before `Style` writes it.
- [`src/lint.slarp`](../src/lint.slarp) looks at the nodes of the reader, before any macro runs. For a new rule, add a line to `look-at`. It needs no types, and may never be wrong:
  there is no way to make an exception. Put what it finds in `tests/style/findings.slarp`, what is close to that and fine in `tests/style/fine.slarp`, and a row in [Style](style.md#what-lint-finds).
- [`src/guide.slarp`](../src/guide.slarp) answers `slarp docs` from the pages that `docs/README.md` links to, so a page that is not there cannot be found. Nothing lists the topics:
  the headings and the tables are the index. Call a heading what a reader would ask for. [`src/manual.slarp`](../src/manual.slarp) makes a page for a terminal of the answer.
- [`src/editor.slarp`](../src/editor.slarp) makes the files for the editors. A new form goes in one of its lists of words, and `./nob.slarp docs-test` says so if it is in a table of
  [Syntax](syntax.md) and not there. A new form with a body goes in `Format.body-forms`, which the editors use too.
