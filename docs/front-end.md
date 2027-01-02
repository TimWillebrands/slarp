# Front end

The front end, in [`src/compiler/`](../src/compiler), compiles Slarp to the IR. Read this before you change a form, a type, a rule about
ownership, or modules and macros. For the steps of such a change, see [Compiler](compiler.md#add-something-to-the-language). For how the compiler makes its errors, see
[Diagnostics](diagnostics.md).

## From source to the IR

1. **Read.** Text becomes a table of nodes. `include` reads the other file on the spot. A line
   number also says which file it is in.
2. **Expand.** `expand-program` runs every macro and writes every name in full. The result
   has no `defmodule`, `use`, `private`, `opaque`, `sealed`, `offer` or `defmacro` in it, so the steps below
   do not deal with them. See [Modules and macros](#modules-and-macros).
3. **Declare.** First all types, then all globals and signatures. So definitions can be in any order.
   The fields of a generic type are kept as terms with variables in them. `settle` works out the fields and the layout separately for every type
   that it is used with.
4. **Infer.** Each function body is typed by unification. Functions that call each other are
   inferred together. A type that stays open becomes a type variable. This step writes the types that are
   not obvious, such as that of `[]`, in `node-type`.
5. **Generate.** `gen` walks the body once more. It checks types and ownership, and writes
   the IR as it goes. Every variable gets a stack slot, which the back end removes again. Lambdas
   wait until their function is finished.
6. **Instances.** Every generic function that was used, for every type it was used with,
   goes through steps 4 and 5 again. That can ask for more instances.
7. **Helpers.** A drop and a copy function for each managed type, a show function for each type
   that is shown, and the string literals.

Types are checked twice, by inference and by `gen`. If both see an error, the compiler shows
the one from `gen`.

## Where things are

[`slarpc.slarp`](../src/slarpc.slarp) includes the parts and has `compile`, which runs them in the order above.
Each part is a [module](modules.md) with its own file in `src/compiler/`.

| Module | File | What |
| --- | --- | --- |
| `Tables` | [`tables.slarp`](../src/compiler/tables.slarp) | The tables that all of the compiler shares, and their limits |
| `Output` | [`output.slarp`](../src/compiler/output.slarp) | What the compiler writes: the buffer for the IR, and a message when it cannot go on |
| `Diagnostics` | [`diagnostics.slarp`](../src/compiler/diagnostics.slarp) | The error that the compiler stops with: where it is, and what led to it |
| `Broken` | [`broken.slarp`](../src/compiler/broken.slarp) | The functions that have an error, when the program is compiled [again without them](diagnostics.md#more-than-one-error) |
| `Blame` | [`blame.slarp`](../src/compiler/blame.slarp) | What else an error can be the fault of than the function that it is in |
| `Facts` | [`facts.slarp`](../src/compiler/facts.slarp) | What the compiler knows about an error, on the lines below it: the form, the types, the way out |
| `Fixes` | [`fixes.slarp`](../src/compiler/fixes.slarp) | Would it work? What `Facts`, `Gen.Lifetimes` and `Holes` ask before they say what to write instead |
| `Near` | [`near.slarp`](../src/compiler/near.slarp) | Which names are like one that means nothing, or like what is missing |
| `Holes` | [`holes.slarp`](../src/compiler/holes.slarp) | Holes: a `?` where an expression goes. The program does not compile, but says what fits there |
| `Nodes` | [`nodes.slarp`](../src/compiler/nodes.slarp) | The forms of the program as the reader left them, and the names in it |
| `Reader` | [`reader.slarp`](../src/compiler/reader.slarp) | Text becomes nodes |
| `Brackets` | [`brackets.slarp`](../src/compiler/brackets.slarp) | Which lines need other brackets to agree with the indentation, for the hint below an error about a bracket |
| `Numbers` | [`numbers.slarp`](../src/compiler/numbers.slarp) | Numeric types and literals |
| `Source` | [`source.slarp`](../src/compiler/source.slarp) | The files of a program: the one on stdin, and what it includes |
| `Operators` | [`operators.slarp`](../src/compiler/operators.slarp) | [Operators](data-types.md#operators) for the types of a program, and [fields by their name](data-types.md#a-field-by-its-name) |
| `Shaders` | [`shaders.slarp`](../src/compiler/shaders.slarp) | [Shaders](back-end.md#shaders): which functions one needs, and what those cannot do. `gen` notes for each function what it uses, and a walk from each shader finds what is wrong |
| `Vectors` | [`vectors.slarp`](../src/compiler/vectors.slarp) | [Vectors](back-end.md#vectors): what there is for them besides the operators, and the code for it |
| `Types` | [`types.slarp`](../src/compiler/types.slarp) | Types: what they are made of, how they are written, in Slarp and in the IR |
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
| `Gen.Instructions` | [`gen/instructions.slarp`](../src/compiler/gen/instructions.slarp) | The instructions that the rest of gen is made of |
| `Gen.Scope` | [`gen/scope.slarp`](../src/compiler/gen/scope.slarp) | The locals that are in scope |
| `Gen.Ownership` | [`gen/ownership.slarp`](../src/compiler/gen/ownership.slarp) | Moves and borrows: who owns a value, and what a reference may outlive |
| `Gen.Lifetimes` | [`gen/lifetimes.slarp`](../src/compiler/gen/lifetimes.slarp) | Where a local was bound, moved and lent: for the errors about ownership, and for nothing else |
| `Gen.Drops` | [`gen/drops.slarp`](../src/compiler/gen/drops.slarp) | Drop functions: which type has one, what may not be copied, and the call |
| `Gen.Expressions` | [`gen/expressions.slarp`](../src/compiler/gen/expressions.slarp) | Code for expressions: checks types and ownership, and writes the IR |
| `Gen.Arrays` | [`gen/arrays.slarp`](../src/compiler/gen/arrays.slarp) | Code for arrays |
| `Gen.Layout` | [`gen/layout.slarp`](../src/compiler/gen/layout.slarp) | How a sum type lies in memory |
| `Gen.Data` | [`gen/data.slarp`](../src/compiler/gen/data.slarp) | Code for structs, sums and match |
| `Atomics` | [`atomics.slarp`](../src/compiler/atomics.slarp) | The [atomics](memory.md#atomics): their names, types and code. They go to the back end as an `asm` |
| `Gen.Asm` | [`gen/asm.slarp`](../src/compiler/gen/asm.slarp) | Code for `asm`: instructions that the language has no word for |
| `Gen.Forms` | [`gen/forms.slarp`](../src/compiler/gen/forms.slarp) | Code for a call, and for every list: which built-in form it is |
| `Gen.Closures` | [`gen/closures.slarp`](../src/compiler/gen/closures.slarp) | Code for lambdas and function values |
| `Gen.Instances` | [`gen/instances.slarp`](../src/compiler/gen/instances.slarp) | A generic function, once for each type it is used with |
| `Gen.Helpers` | [`gen/helpers.slarp`](../src/compiler/gen/helpers.slarp) | The functions that the compiler writes itself: drop, copy, and the strings |
| `Gen.Show` | [`gen/show.slarp`](../src/compiler/gen/show.slarp) | The same for `show`: what a value of each type looks like |
| `Gen.Verdict` | [`gen/verdict.slarp`](../src/compiler/gen/verdict.slarp) | What a test that fails says about its comparison |
| `Gen.Reach` | [`gen/reach.slarp`](../src/compiler/gen/reach.slarp) | What each function reads, writes and calls, and where a pointer in it can lead. For `Races` |
| `Races` | [`races.slarp`](../src/compiler/races.slarp) | Once all functions are there: [no data race](concurrency.md), from every place where threads begin |
| `Declare` | [`declare.slarp`](../src/compiler/declare.slarp) | The top-level forms: types, globals and signatures |
| `Settle` | [`settle.slarp`](../src/compiler/settle.slarp) | Give every type that is used its fields and layout, and generate each function |
| `Linker` | [`linker.slarp`](../src/compiler/linker.slarp) | The names that the linker sees: what is registered, and what is exported |
| `Draws` | [`draws.slarp`](../src/compiler/draws.slarp) | Code that makes an input of each type, for a test with parameters |
| `Ask` | [`ask.slarp`](../src/compiler/ask.slarp) | The value of an expression, or a run of the tests: the same program with another `main` |
| `Sigs` | [`sigs.slarp`](../src/compiler/sigs.slarp) | What a file defines, with the types |
| `Look` | [`look.slarp`](../src/compiler/look.slarp) | Definitions by name: what they are, where they are, and what they reach |
| `Tries` | [`tries.slarp`](../src/compiler/tries.slarp) | Generic functions with types that nothing uses them with, for the warnings of `check` |

Every file starts the same way:

- `(use ...)` lists the modules whose names it uses. The module depends on no others.
- `(private ...)` lists the names that are only for the module itself. Other modules may use
  every name that is not in the list. Take a name out of the list when you need it
  elsewhere, and put new helpers in.

Slarp looks up [any name](modules.md#what-a-name-means) from the inside out, so inside `Infer`, `Errors` means `Infer.Errors`.
A module at the top must therefore not have the name of one inside
`Expand`, `Infer` or `Gen`. So there is a `Diagnostics` next to `Infer.Errors`, and an
`Expand.State` next to `Tables`.

## Ownership

For every local, the compiler notes whether it was moved, and which range of locals it may borrow
from. Types have no lifetimes, and no separate analysis runs afterwards.

- The range belongs to the value, not to its type. A new value that is built from another gets the range of that value
  (`absorb-value`), if its type can hold a reference or a function (`borrows`).
- A reference has a second range, for what it points to. After `@`, only that second range is left.
- Ranges only grow. If a `set!` in a loop made one grow, `gen-while` throws the code of the loop away and generates it again,
  because the start of the loop also follows its end.
- None of this exists at runtime: a reference in a struct or a closure is a pointer.

Moving a value out of a slot leaves zeroes, and dropping zeroes does nothing. So each
scope can drop all its locals, without knowing at runtime which were moved.

A type with a [drop function](ownership.md#run-code-when-a-value-is-dropped) is managed, and a value of
it is never all zero: a struct ends in a byte that is 1, and the tags of a sum start at 1
(`tag-of`). `.drop` checks for that, calls the drop function and then drops the fields. `Gen.Drops` has
two more rules for drop functions:

- **Copies.** `find-owned` says whether a type has a drop function somewhere inside. A function type does
  not show what the function captured. So `note-copy` writes down which function types are copied, `note-capture`
  what each of them holds, and `check-copies` compares the two when all code has been generated.
- **Looking back.** Dropping memory never follows a reference, but a drop function may. So a
  local that was moved in one branch only (`env-kept`) still counts as borrowing. A loop that gives a moved local
  a value again is generated once more, because its second round starts with that value.

## Show

`(show x)` calls `.show<t>`, which adds the text of a value of type `t` to an array. The first use
of a type asks for its show function (`ask-show`). Writing that function asks for those of the types inside it,
until there are no new ones. A program without `show` has none of this in its IR.

- Only `emit-show-fn` decides how a value of a type looks, also when the value is inside
  another one. If types could ever define their own `show`, that would go here.
- `show` is not a reserved name, unlike the other built-in forms. `classify` only sees it in a program that
  defines no `show`, `ns-classify` treats it as any other name, and a local comes first.
- `(str a b ...)` is a form of its own, `f-text`, in the same file. It adds text as it is, and calls `.show<t>` for the rest. `String.of` is the same
  form under a name that is reserved, for the library. `(String.word "ls" ls)` is what `sh` makes of a name: its text, and an error if that is a local.
- `show` works out the digits of a float exactly, in integers of 1152 bits, without a table of
  powers or a C function. The code for this is only in programs that show a float.

## Modules and macros

A module is only a prefix of a name. So modules need three rounds over the top-level
forms, in the expander, and no change to the steps after it.

1. **Survey** notes every name that is defined, with its module in front, and every `use`,
   `private` and macro.
2. **Flatten** opens each `defmodule` and top-level `do`, and runs macro calls at the top
   level, until only definitions are left.
3. **Walk** goes through each body. It replaces a macro call by what the macro returns, and
   each name by its full name, [looked up](modules.md#what-a-name-means) from where it was
   written.

A small evaluator, `dy-eval`, runs the macros. Its values are the nodes of the reader,
so a form needs no conversion to be a value. The expanded program is the same, byte for byte, as
if you had written it out by hand: `tests/cases.slarp` compares the two.

For every name, the compiler keeps where it was written (`node-ctx`) and who wrote it (`node-mark`): the
program, or one expansion of a macro. It looks up a name where it was written. So the names in a template keep
their meaning where the macro is called, private names included.

A list, a `&` or a `@` has no name to look up. For those, `node-made` says that a macro made it while it ran (`now-made`). Only
errors use that, to tell what the author wrote.

A local binds only names with the same writer. So does a definition, and `ns-own` looks for that
before anything else: the nearest one that the same expansion defined, or else, for a macro that a macro
made, the nearest one that its maker defined. If a macro makes another macro and puts a form of its caller in it, that form still belongs
to the caller, but it is no longer where the caller wrote it. So it gets a separate mark, below zero.

The later steps see only the name. So the walk renames a local, to a name such as
`total~7`, when a macro wrote it, or when it has the name of something that a macro refers to.

A sealed module is a `defmodule` form, not a name. So `check-sealed` in `Expand.Guard` checks once, after
everything is flat, where each module, definition and macro stands (`ctx-within`). Three checks cannot wait
that long:

- `check-given` checks each call: does a macro of the module give names of the module to a macro that it got from its
  caller? Then the name of the macro was there before the expansion (`older`), and the other names were not.
- `check-named` does the same for `set!` and `export`, which take a name too.
- `check-returned` is for a `defndynamic`, which gives code to its caller. If the caller is outside the module, it marks the
  names in that code that the module wrote as lent (`node-lent`). Whenever `ns-meaning` looks up such a name, it does not find what is private.

Safe code is the code that `include-safe` reads. Every node knows whether safe code wrote it (`node-safe`, set from `now-safe` when
the node is made). While the evaluator runs safe code, everything it
makes is safe code. `Source` reads the files of safe code after all others, so that the order of the includes does not change what is trusted.
`Expand.Guard` then checks at three moments:

- Before the walk, `check-owners` checks what safe code defines.
- During the walk, `check-name` and `check-set` check what its names mean.
- After the walk, `check-forms` checks the expanded program.

The steps after that treat safe code as any other, with one exception: in safe code, `gen-arith` makes the program stop if it divides the smallest
number by -1. A division by 0 stops the program in all code.

No list of names decides what safe code can do outside the program. During the walk, `note-used` writes down every name that is not
a local, with the top-level form it ends up in. Then `check-outside` marks every definition that reaches C, the machine, or a value that only a sealed
module can make, then every definition that uses a marked one, and so on until nothing is added. It stops at names that are offered (`ns-offered`) and at the
functions that print (`speaks`). A marked name in a form of safe code is an error, also if a macro of trusted code wrote it. The check
runs after the macros, so a macro cannot hide a name from it. The price is that a function that is only mentioned
counts as called. The check does not mistake a local for a function.

`tests/authority.slarp` checks the same for `std/` without the compiler: it reads the library as text, works out which C functions each
definition can end up in, and tries to use it from safe code. Every definition that safe code may use has to be in the list in that file, with the reason and
the C functions that it calls.

## Threads

The check for [data races](concurrency.md) runs last, on the functions as they are in the program, each instance of a generic one apart. It is skipped if
nothing in the program is `concurrent` in a way that begins a thread, lends something to an `fn` or holds one. It has two parts:

- **What a function does.** While the code is made, `Gen.Reach` notes for every function and every `fn` what it writes, which globals it uses and what it calls. For
  every value it knows what that can *reach*: the place of an input, what that input points to, what is inside that, or memory of the whole program. An input is a capture or a
  parameter. What the function made itself is in none of these.
- **Who else is there.** `Races` starts at `main`, and at each function that is an `entry` or an `interrupt`. It follows every call, and keeps for each input whether others
  can be in what it points to. Behind a call that begins lanes or a thread, that is so for all that the `fn` captured. A write there is an error. So is a global, a `static` or a C
  function that did not say that it is `concurrent`. A function is looked at once for each combination of what is shared and which functions it got.

What goes to a thread is also checked by its type, in `find-uncrossed`: a raw pointer, a reference that would live on, and a type with a drop function cannot go, unless the type says
that it is `concurrent`. The type of a function does not show what a closure captured, so `Races` looks at which closures the program makes, and what each of them captured.
It finds more of those while it walks, so it walks again until nothing is added.

Three things are easy to forget there, and have their own events in `Gen.Reach`:

- **A drop runs code.** At the end of a scope, and at each `set!`, the drop function of the value can use what that value refers to. So what the dropped values can reach is noted as well.
- **A raw pointer hides where it came from.** What is read through one counts as memory that others can have. `Pointer.at` of a number is noted apart, for threads and interrupts.
- **A type can hide a reference.** The rules for [borrows](ownership.md) read types. If a function gives something that points into an input, and its type does not say so, that is an error, but only in a program that this
  check runs for.

`Expand.Survey` reads `(concurrent ...)`, and keeps it with the name: `as-lanes` and the others in `Expand.State`. `Races` believes it and does not look into such a function, except for `entry` and
`interrupt`. [`tests/orders.slarp`](../tests/orders.slarp) tests the functions of the library that are believed.

## Limits

The compiler allocates no memory while it runs. All its tables have a fixed size, and
`check-room` stops the compiler when one is full. A limit is a `def` whose name starts with `max-`, right above its tables.
To raise it, change both that number and the size of each table below it. For nodes there is one number, `most-nodes` in `Tables`: a table with something
for every node is a `by-node`, which gets its size from there. If there are too many, the message says how many the source has, and which macro
made the most. The back end has its own tables, in `src/native/`. If one of those is full, the message is
`too much of something in this program`. A table that is empty again at every
function has `check-function` instead: `this function is too large, split it in two:` with the name of the function.

All tables of the front end together have to stay below 1 GB, with room for a heap, and so do those of the back end. On SlarpOS each of the two is an
app of its own, and [an app](os.md) has no more addresses for them. `./nob.slarp os-test itself` stops with `an address that is not its own` if it is too much.

These are the main ones. The source has the others.

| What | At most |
| --- | --- |
| Source, all files together | 4 MB |
| Output | 64 MB |
| Different names | 60,000 |
| Different types: each struct and sum, each instance of a generic one, each reference, pointer, array and function | 40,000 |
| Included files | 1,000 |
| Nodes: names, numbers, strings and lists, in the source and made by macros | 1,500,000 |
| Brackets inside each other | 1,000 |
| Modules, counting each file and each `defmodule` | 10,000 |
| Times a macro call makes another macro call | 1,000 |
| Forms that a macro evaluates inside each other. A call in an `if` is two | 2,000 |
| Forms that macros evaluate, all together | 10,000,000 |
| Forms that `=` compares in macros, all together | 10,000,000 |

A program with macros reaches the limits for nodes and for depth of evaluation first. Every value that a macro
works out counts as a node too: a number, a `Bool` or the rest of a list.
