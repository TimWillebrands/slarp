# Errors

The compiler stops at the first error and prints one line to stderr, with exit code 1:

`x.slarp:12: error: used after move: xs`

[`slarp check`](start.md#the-loop) prints the cause and the fix from this page below it.

Editors know this format and jump to the place. The line is that of the enclosing form, which
can start a bit above the mistake. If the error is in one copy of a
[generic function](functions.md#generic-functions), the message ends with that copy and the line that
asked for it: `..., in same (Fn [Byte Byte] Bool) from x.slarp:5`. The mistake may be on that line.

If the error is in the code of a [macro](macros.md#when-it-goes-wrong), the line is the
one in the macro, and the message ends with the call that got there: `..., in macro first-of from x.slarp:3`.

In a type, `_` is a part that is not known yet. A name like `total~7` is a local that a
macro made, or one that had the name of something a macro meant.

## Ownership

[Ownership](ownership.md#when-the-compiler-says-no) shows how to choose between the fixes.

| Message | Cause | Fix |
| --- | --- | --- |
| `used after move` | The value was given away, maybe in one branch only | Lend it with `&`, or give away a copy: `@&x` |
| `moved in a loop` | The second round would have nothing left | Lend it with `&`, give away a copy with `@&x`, or `set!` it again in the loop |
| `still borrowed` | Moved or replaced while a reference into it is in scope | End the `let` of the reference, or copy with `@` |
| `reference outlives the value it borrows` | A reference to a local or temporary, or what holds one, leaves its scope. Or a closure returns one to what it owns. Or `set!` to something that borrows from a newer local, or from the variable itself, as in `(set! hooks (Array.filter &hooks keep))` for an array of closures | Return the value itself. Capture a reference. Declare what you borrow from first. [Copy closures in a loop](ownership.md#filter-an-array-of-closures) |
| `cannot move out of a closure` | A closure keeps what it captured | `@&x` or `&x` |
| `cannot borrow a reference` | `&` on something that is a reference | Leave out the `&` |
| `cannot borrow Unit` | `&` on something without a value | |
| `needs an owner, cannot be used here` | `!` setter, `static` or raw pointer with a managed value | Use the version without `!` |
| `holds a reference, cannot be used here` | `!` setter, `static` or raw pointer with something that borrows | Use the version without `!` |
| `cannot be replaced in place` | `!` setter with a sum that has fields | Use the version without `!` |
| `cannot store in an array` | `()` as element | |
| `cannot copy` | `@` on a value that has a [drop function](ownership.md#run-code-when-a-value-is-dropped), or has something in it that does. For a function type: a closure of that type captured such a value, at the line it names | Lend it with `&`, or move it |
| `cannot take apart what has a drop function` | `match` moves a managed field out of a value that its drop function wants whole | `match-ref`, or `_` for that field |
| `C cannot take or return what has a drop function` | A `register` with such a value, not a reference to it | `(Ref T)` or `(Ptr T)` |

## Types

| Message | Cause | Fix |
| --- | --- | --- |
| `expected X, got Y` | Two types do not fit. With `expected (Ref T), got T` you forgot `&`, the other way round `@` | For numbers, [match the operands](numbers.md#match-the-operands) |
| `cannot infer type, use the` | Nothing decides the type, or `main` came out generic | `(the (Array Int) [])`, `(the (Maybe Int) (Maybe.Nothing))`, or a `sig` |
| `expected _, got X`, `expected X, got _` | A type would contain itself, as in `(f [f])` | |
| `cannot compare` | Only numbers and booleans compare | Compare fields, or `String.=` |
| `expected a number, got` | A cast uses a non-numeric type | Use a [numeric type](numbers.md#choose-a-type) for both the input and result |
| `mod needs integers` | Floating-point remainder | Use integer operands |
| `bit operations need integers` | A [`bit-` operator](syntax.md#operators) on a float | `cast` to an integer type first |
| `expected a reference, got` | `@`, or a function that wants `&` | |
| `show needs a reference, got` | `show` with a value that owns memory, which it would use up | `(show &x)` |
| `expected an array, got` | | |
| `expected a pointer, got` | `Pointer.` functions work on a `(Ptr T)`. A reference is not one | |
| `expected a function, got`, `cannot call this` | The head of a list is not a function | |
| `parameters do not match` | A `fn` has another number of parameters than its type | |
| `parameters do not match sig` | A `defn` has another number of parameters than its `sig` | |
| `cannot bind Unit` | `let` with something without a value | Use `do` |
| `bad type` | Not a type, or one that cannot be here: `Unit` as parameter, `(Ptr (Ref Int))`, a reference as type argument, a type parameter that the `deftype` does not have | |
| `wrong number of type arguments` | A generic type without its arguments, or arguments for one that is not | `(Maybe Int)` |
| `main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got` | | Return an `Int` from `main` |
| `endless instances, polymorphic recursion` | A generic function calls itself, or a generic type contains itself, with ever new types | |
| `calls nest too deeply to infer, add a sig` | Thousands of functions without a `sig` call each other in a chain | |
| `type too large` | A type that doubles over and over | Add a data type in between |

## Drop functions

What [`implement`](ownership.md#run-code-when-a-value-is-dropped) does not take. A function of the
wrong type gives `expected (Fn [(Ref T)] Unit), got`.

| Message | Cause | Fix |
| --- | --- | --- |
| `cannot implement` | Only `drop` can be implemented | |
| `only a deftype can have a drop function` | A built-in type, or no type at all | Put it in a struct of your own |
| `already has a drop function` | There is one for each type | |
| `drop function outside the module or file of its type` | Who defines a type decides how it ends | Put your own struct around it |

## Names and forms

| Message | Cause | Fix |
| --- | --- | --- |
| `unbound symbol` | No variable with this name. In the code of a macro: not a parameter or a local of the macro. In what a macro made: a template and its caller [do not see each other's locals](macros.md#where-a-name-comes-from). In `private`: the module has no such name | In a template, `%x` |
| `unknown function` | No function with this name. Also for a field or variant that does not exist. `quote` or `unquote`: a `'` or `%` outside a macro | See [Library](library.md) |
| `a name cannot start with a dot` | `.name` is defined or used. Such names are for what `slarp eval` and `slarp test` [add to a program](start.md#the-loop) | Another name. As a word of a [command](library.md) it is fine: `(sh ls .git)` |
| `already defined` | Two things with one name. A macro and a function count. Or the name of a form of the language, such as `mod`, `not` or `Pointer.at`: a call would never reach your definition. Or a macro with a name that is [taken](macros.md#when-it-goes-wrong) | Included files share your names. A [module](modules.md) keeps them apart |
| `cannot set!` | A parameter, reference, captured value, function or `static` | Bind a new local with `let` |
| `wrong number of arguments` | Often a body with two expressions, or `(+ 1 2 3)`. Also for a macro | `do`, or nest |
| `replace! needs a field or an element of a local` | A whole local, a parameter that is a reference, a temporary, or a function of your own in between | `set!` for a whole local. Else [write out the way to the place](ownership.md#take-something-out): `(Array.nth (Point.ys &p) 0)` |
| `asm needs its text in quotes` | Not a string after `asm` | A macro can make the string |
| `bad asm constraints` | The second string is empty, or not [one output, then inputs, then clobbers](c.md#instructions), with commas and no spaces. `*` and `!` cannot be in it | |
| `cond needs a default` | An even number of parts | Add a last expression |
| `bad let bindings` | Not `[name value ...]` | |
| `expected a name` | Something else where a name belongs | |
| `bad parameters`, `expected (fn [parameters] body)` | Parameters go in square brackets | |
| `bad match` | A pattern without a value | |
| `match does not cover` | A variant is missing | Add it, or `_` |
| `not a pattern for` | Not a variant of this type | `(Type.Variant name)`, with the parentheses |
| `match needs a value, use match-ref for` | | `match-ref` |
| `match-ref needs a reference, got` | | `match`, or `&` |
| `cannot match` | Only sum types can be matched | `cond` |

## Modules and macros

| Message | Cause | Fix |
| --- | --- | --- |
| `private` | Named outside the [module](modules.md#private) that keeps it to itself. Also a name in code that a `defndynamic` of a [sealed module](modules.md#sealed) gave to a macro outside it | Use what the module offers. For that code: make the `defndynamic` a macro |
| `private outside a module` | `(private ...)` at the top level | Put it in the `defmodule` |
| `sealed` | A `defmodule`, a definition or a type puts something in a [sealed module](modules.md#sealed), from outside its brackets | Put it in the module, or choose another name |
| `opaque outside a module` | `(opaque ...)` at the top level | Put it in the `defmodule` |
| `opaque is for a type` | The name after `opaque` is a function, a global or a macro | `private` for those. [Opaque](modules.md#opaque-types) is for a type |
| `sealed outside a module` | `(sealed)` at the top level | Put it in the `defmodule` |
| `macro would get names of a sealed module` | A macro of a sealed module calls what you give it with names of its own, and you gave it a macro | [Give it a function](modules.md#sealed) |
| `form would get names of a sealed module` | A macro of a sealed module calls what you give it with names of its own, and you gave it `set!` or `export`, which take a name and not a value | [Give it a function](modules.md#sealed). Only the module changes what is private in it |
| `not allowed in safe code` | A file that was read by `include-safe` uses something that [safe code](safe-code.md) cannot. Or a function that [reaches the outside world](safe-code.md#what-it-can-call), somewhere down the line | Give it a [`Files` or `Programs`](library.md#files-and-programs-for-safe-code), `offer` a function for it, or trust the file: `include` |
| `module of trusted code` | Safe code puts something in a module that trusted code, or the language, has a part in | Give it a module of its own |
| `safe code cannot set! what is of trusted code` | Only trusted code changes its globals. Also when safe code gives the `set!` to a macro of trusted code | Let trusted code offer a function |
| `trusted code cannot call a macro of safe code` | It would write code in trusted code. Also when a trusted macro calls the macro it was given | [Use a function](safe-code.md) |
| `unknown module` | `use` of a module that no `defmodule` or type makes | A typo, or a missing `include` |
| `ambiguous, in more than one used module` | Two modules [in use](modules.md#use) have this name | Write the prefix |
| `bad argument in macro` | The code of a macro got a form it cannot work with, such as `car` of a number, or made a number of more than 18 digits. It says which function | Test first, with `list?` or `empty?` |
| `macro runs too long` | Macros evaluated more than 10,000,000 forms, all together. Often a `defndynamic` that calls itself twice, and each of those twice again | Bind a result with `let`, and use that twice |
| `macro expands without end` | A macro makes a call of itself, a thousand times over | Stop when nothing is left |

A message of your own, from [`macro-error`](macros.md#deciding), has no fixed text.

## Top level

| Message | Cause | Fix |
| --- | --- | --- |
| `bad top-level form`, `unknown top-level form` | Only [these](syntax.md#top-level) can be there. Or a `defmodule`, `use`, `private`, `offer` or `defmacro` without a name, or `sealed` with one | Put code in a function |
| `sig without defn` | The program has no function with this name, or there is a typo in one of the two | |
| `expected (Fn [args] ret)` | A `sig`, a `register` and a [`Pointer.call`](c.md#functions-behind-a-pointer) need a function type | |
| `def needs a literal or (static T n)` | A global cannot be computed | Set it in `main` |
| `bad static` | The size must be a number above 0, and what may come after it a power of two up to 4294967296 | |
| `bad deftype` | See [Data types](data-types.md) | |
| `type must be defined earlier, or used through Array` | Contains itself, or a later type. Also as an argument, as in `(Maybe Node)` in `Node` | Move it up, or use an array |
| `Array needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)`<br>`capturing needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)` | No allocator | `(include "std.slarp")`, or [write one](c.md#your-own-allocator) |
| `bad register` | The linker name is not a string, or empty | |
| `registered with another type than` | Two `register` forms give one C function two types | |
| `bad export` | The linker name is not a string, or empty | |
| `cannot export a generic function, give it a sig` | C needs one type, and nothing in the function decides it | `(sig f (Fn [Int] Int))` |
| `cannot be passed to or from C` | An array, a struct, a sum or a closure in the type of an [exported](c.md#export-a-function) function, or of a [`Pointer.call`](c.md#functions-behind-a-pointer), which does not take a reference either | A `(Ptr T)`. For an exported function also a `(Ref T)` |
| `Pointer.of needs an exported function` | C can only call a function that has a name for the linker, and that is not a closure | `(export f)`, then `(Pointer.of f)` |
| `already exported` | Two functions with one linker name | |
| `already has a linker name` | A function that is exported twice, or that comes from C | Define another function that calls it |
| `exported with another type than` | It takes the place of a C function that is registered with another type | Give both the same `sig` |
| `result of a C function cannot point into` | It returns a reference, or something that holds one, and takes a reference to a type that has no such thing in it. Slarp could not tell what the result borrows | Use a `(Ptr T)` for one of the two, see [C](c.md#call-a-c-function) |
| `linker name is reserved` | `main`, or a name that starts with `.` or `slarp.`. Or an `export` of `main`, which C can call as it is | |
| `bad include` | `include` and `include-safe` need one file name in quotes | |
| `already included as trusted code` | Trusted code has the same file in an `include` and in an `include-safe`. One of the two is a mistake | Choose one |
| `include not found`, `cannot read` | Looked next to the file, then in `std/` | |
| `no tests` | [`slarp test`](start.md#the-loop) found nothing to run. A test is in the file itself, has a name that starts with `test-`, no parameters, and gives a `Bool` | |

## Text

| Message | Cause |
| --- | --- |
| `unclosed bracket`, `unclosed string` | The line is where it was opened |
| `unexpected character`, `unexpected end of input` | A bracket too many, or `&` and `@` with nothing after it. Or an expression for [`slarp eval`](start.md#the-loop) without anything in it |
| `more than one expression` | Each argument of [`slarp eval`](start.md#the-loop) is one form. Give the next one in quotes of its own, or put both in a `do` |
| `bad number` | A malformed decimal, exponent or suffix, such as `1.`, `1e+`, `12ab` or `1.0i8` |
| `integer literal too large` | More than 18 digits without a suffix. Use `i64` or `u64` |
| `integer literal out of range for` | The integer does not fit its suffix, or an unsigned literal has a minus sign |
| `unknown character name` | Only `\space`, `\newline`, `\tab`, `\return` and single characters |
| `unknown string escape` | Only `\n`, `\t`, `\e`, `\"` and `\\` |
| `nested too deeply` | More than 1000 brackets inside each other, also in what a macro builds. Or a macro that evaluates more than 2000 forms inside each other. A `defndynamic` that calls itself in an `if` gets about 1000 deep, and about 660 if the call is also in another form, as in `(+ 1 (f x))` |

## Without a line

| Message | Cause |
| --- | --- |
| `input too large, a compiler table is full` | See [limits](compiler.md#limits) |
| `cannot read input` | The compiler could not read stdin, or it was given a directory |
| `cannot read` with a file | It does not exist, or is not yours to read |
| `cannot write to` with a directory | There has to be room for a temporary file in `TMPDIR` or `/tmp` |
| `cannot fork` | The system is out of processes or memory |
| `use -o, this is not a .slarp or .mlir file` | Without a known extension to take off, the executable would replace the source |
| `the targets are macos, macos-x64, macos-universal, linux, linux-x64, windows-x64, slarpos, pi4 and wasm, not` with a name | See [`slarp com --target`](start.md#scripts-and-executables) |
| `there are no shared libraries for` with a target | [`--library`](c.md#make-a-shared-library) is for Linux, macOS and Windows |
| `this library exports nothing: see docs/c.md` | Nobody could call anything in it. [Export](c.md#export-a-function) a function |
| `cannot find runtime/, that is next to this program` | `slarp` was copied without it. [Make a symlink](start.md#put-it-in-your-path) instead |
| `this program has no main` | A program starts there. Only [an image without a system](freestanding.md#an-image) and [WebAssembly](webassembly.md) can do without |
| `this program exports nothing, so nobody can use the module` | A [WebAssembly](webassembly.md) module needs an `export` or a `main` |
| `a module already has something with this name` with `memory` | A [WebAssembly](webassembly.md) module gives its memory that name. [Export](c.md#export-a-function) the function with another one |
| `the globals do not fit in the 4 GB of WebAssembly` | Make each `static` smaller, or ask for memory when it is needed |
| `asm for WebAssembly can only be memory.grow, not` with an `asm` | An [`asm`](c.md#instructions) is for one processor, and this one is for ARM |
| `asm outside a function is not possible in WebAssembly` | The same |
| `this is registered with another type than it has` with a name | For [WebAssembly](webassembly.md) a function has one type. Register it with the type that it was exported with, or that the library uses |
| `nothing here defines this:` with names | They are registered, or an `asm` uses them, but [nobody has them](c.md#where-c-functions-come-from). For an executable on macOS, and one with the C library on Linux, it is the system that says so when it starts, in its own words |
| `in asm,` with a reason and a line | The assembler does not take that line of an [`asm`](c.md#instructions). A line that it does not know can be a number: `.inst 0xd503201f` |
| `asm can have these constraints:` with a list | [They say](c.md#instructions) in which registers the operands go |
| `there are no registers left for an asm` | It has too many operands, or names too many registers that it changes |
| `asm outside a function cannot go in assembler text` | It is assembler already. For `slarp asm`, put it in a file of its own |
| `an address that is not aligned` | An `asm` takes `:lo12:` of a name for a load or store that is wider than the name is aligned. Put `.balign` in front of it |
| `too much of something in this program` | See [limits](compiler.md#limits) |
| `this is MLIR, only Slarp can be asked about` with a file | `slarp check`, `sigs`, `eval` and `test` read the source |
| `this crashed` with a step | A bug in Slarp: please keep the program |
| `cmd: cannot run` with a program | Not there, or not executable |
| `cmd: command too long`, `cmd: too many arguments` | More than 1 MB of arguments, or 10,000 of them |
| `cmd: cannot fork`, `cmd: cannot make a pipe` | The system is out of processes, memory or open files |

These start with `slarp:`, or with `cmd:` if starting another program went wrong. Any other message that starts with `slarp:` and has no file and
line comes from the back end. That is a bug in Slarp: please keep the program.

## When it runs

A program that dies from a signal, exit code above 128, hit one of these: an index
outside an array, no memory left, a bad raw pointer, a stack that ran out by recursion, or a
division by zero in [safe code](safe-code.md).
There is no message. Use `assert` to find out where.

If a test does not get to its end, [`slarp test`](start.md#the-loop) says how it ended: `test-x: stopped with exit code 1`, as
after `panic`, or `test-x: killed by signal 5`, which is one of the above. With `cannot start a process` the system is
out of processes or memory.
