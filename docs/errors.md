# Errors

The compiler stops at the first error and prints one line to stderr, with exit code 1:

`x.slarp:12: error: used after move: xs`

Editors know this format and jump to the place. The line is that of the enclosing form, which
can start a bit above the culprit. If the error is in one copy of a
[generic function](functions.md#generic-functions), it ends in which copy and who asked for it:
`..., in same (Fn [Byte Byte] Bool) from x.slarp:5`. The mistake may be there.

In a type, `_` is a part that is not known yet.

## Ownership

[Ownership](ownership.md#when-the-compiler-says-no) shows how to choose between the fixes.

| Message | Cause | Fix |
| --- | --- | --- |
| `used after move` | The value was given away, maybe in one branch only | Lend it with `&`, or give away a copy: `@&x` |
| `moved in a loop` | The second round would have nothing left | Same, or `set!` it again in the loop |
| `still borrowed` | Moved or replaced while a reference into it is in scope | End the `let` of the reference, or copy with `@` |
| `reference outlives the value it borrows` | A reference to a local or temporary, or what holds one, leaves its scope. Or a closure returns one to what it owns. Or `set!` to something that borrows from a newer local | Return the value itself. Capture a reference. Declare what you borrow from first |
| `cannot move out of a closure` | A closure keeps what it captured | `@&x` or `&x` |
| `cannot borrow a reference` | `&` on something that is a reference | Leave out the `&` |
| `cannot borrow Unit` | `&` on something without a value | |
| `needs an owner, cannot be used here` | `!` setter, `static` or raw pointer with a managed value | Use the version without `!` |
| `holds a reference, cannot be used here` | `!` setter, `static` or raw pointer with something that borrows | Use the version without `!` |
| `cannot be replaced in place` | `!` setter with a sum that has fields | Use the version without `!` |
| `cannot store in an array` | `()` as element | |

## Types

| Message | Cause | Fix |
| --- | --- | --- |
| `expected X, got Y` | Two types do not fit. With `expected (Ref T), got T` you forgot `&`, the other way round `@` | For numbers, [match the operands](numbers.md#match-the-operands) |
| `cannot infer type, use the` | Nothing decides the type, or `main` came out generic | `(the (Array Int) [])`, `(the (Maybe Int) (Maybe.Nothing))`, or a `sig` |
| `expected _, got (Array _)` | A type would contain itself, as in `(f [f])` | |
| `cannot compare` | Only numbers and booleans compare | Compare fields, or `String.=` |
| `expected a number, got` | A cast uses a non-numeric type | Use a [numeric type](numbers.md#choose-a-type) for both the input and result |
| `mod needs integers` | Floating-point remainder | Use integer operands |
| `expected a reference, got` | `@`, or a function that wants `&` | |
| `expected an array, got` | | |
| `expected a pointer, got` | `Pointer.` functions work on a `(Ptr T)` | |
| `expected a function, got`, `cannot call this` | The head of a list is not a function | |
| `parameters do not match` | A `fn` has another number of parameters than its type | |
| `parameters do not match sig` | Same, for `defn` and `sig` | |
| `cannot bind Unit` | `let` with something without a value | Use `do` |
| `bad type` | Not a type, or one that cannot be here: `Unit` as parameter, `(Ptr (Ref Int))`, a reference as type argument, a type parameter that the `deftype` does not have | |
| `wrong number of type arguments` | A generic type without its arguments, or arguments for one that is not | `(Maybe Int)` |
| `main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got` | | Return an `Int` from `main` |
| `endless instances, polymorphic recursion` | A generic function calls itself, or a generic type contains itself, with ever new types | |
| `calls nest too deeply to infer, add a sig` | Thousands of functions without a `sig` call each other in a chain | |
| `type too large` | A type that doubles over and over | Add a data type in between |

## Names and forms

| Message | Cause | Fix |
| --- | --- | --- |
| `unbound symbol` | No variable with this name | |
| `unknown function` | No function with this name. Also for a field or variant that does not exist | See [Library](library.md) |
| `already defined` | Two things with one name | Included files share your names |
| `cannot set!` | A parameter, reference, captured value, function or `static` | Bind a new local with `let` |
| `wrong number of arguments` | Often a body with two expressions, or `(+ 1 2 3)` | `do`, or nest |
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

## Top level

| Message | Cause | Fix |
| --- | --- | --- |
| `bad top-level form`, `unknown top-level form` | Only [these](syntax.md#top-level) can be there | Put code in a function |
| `sig without defn` | Or a typo in one of the two | |
| `expected (Fn [args] ret)` | A `sig` or `register` needs a function type | |
| `def needs a literal or (static T n)` | A global cannot be computed | Set it in `main` |
| `bad static` | The size must be a number above 0 | |
| `bad deftype` | See [Data types](data-types.md) | |
| `type must be defined earlier, or used through Array` | Contains itself, or a later type. Also as an argument, as in `(Maybe Node)` in `Node` | Move it up, or use an array |
| `Array needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)`<br>`capturing needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)` | No allocator | `(include "std.slarp")`, or [write one](c.md#your-own-allocator) |
| `bad register` | The linker name is not a string, or empty | |
| `registered with another type than` | One C function, two types | |
| `linker name is reserved` | `main`, or a name that starts with `.` or `slarp.` | |
| `bad include` | Needs one file name in quotes | |
| `include not found`, `cannot read` | Looked next to the file, then in `std/` | |

## Text

| Message | Cause |
| --- | --- |
| `unclosed bracket`, `unclosed string` | The line is where it was opened |
| `unexpected character`, `unexpected end of input` | A bracket too many, or `&` and `@` with nothing after it |
| `bad number` | A malformed decimal, exponent or suffix, such as `1.`, `1e+`, `12ab` or `1.0i8` |
| `integer literal too large` | More than 18 digits without a suffix. Use `i64` or `u64` |
| `integer literal out of range for` | The integer does not fit its suffix, or an unsigned literal has a minus sign |
| `unknown character name` | Only `\space`, `\newline`, `\tab`, `\return` and single characters |
| `unknown string escape` | Only `\n`, `\t`, `\"` and `\\` |
| `nested too deeply` | More than 1000 brackets inside each other |

## Without a line

| Message | Cause |
| --- | --- |
| `input too large, a compiler table is full` | See [limits](compiler.md#limits) |
| `cannot read input` | The compiler could not read stdin |
| `cannot read` with a file | It does not exist, or is not yours to read |
| `cannot write to` with a directory | There has to be room for a temporary file in `TMPDIR` or `/tmp` |
| `no LLVM with MLIR found. Install one, or set LLVM=/prefix` | See [`LLVM`](compiler.md) |
| `cannot fork` | The system is out of processes or memory |
| `use -o, this is not a .slarp or .mlir file` | Without a known extension to take off, the executable would replace the source |
| `this crashed` with a program | A bug in Slarp or LLVM: please keep the program |

These start with `slarp:`. An error that has neither that nor a file and a line comes from LLVM or
the linker. From the linker, or from `lli` if you run a script, it is usually a missing `main` or
a registered function that does not exist. From `mlir-opt` it is a bug in Slarp: please keep the
program.

## When it runs

A program that dies from a signal, exit code above 128, hit one of these: an index
outside an array, no memory left, a bad raw pointer, or a stack that ran out by recursion.
There is no message, though a script shows a stack dump of `lli`. Use `assert` to find out where.
