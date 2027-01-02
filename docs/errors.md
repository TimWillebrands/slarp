# Errors

The compiler prints the first error of [each function](#more-than-one) to stderr and exits with code 1. An error looks like
`x.slarp:12: error: used after move: xs`, and below that line is [what the compiler knows](#what-the-compiler-knows)
about it. Many editors know this format and can jump to the place. The line number is that of the enclosing form, which
can start a bit above the mistake. If the error is in one copy of a
[generic function](functions.md#generic-functions), the message ends with that copy and the line that
asked for it: `..., in same (Fn [Byte Byte] Bool) from x.slarp:5`. The mistake may be on that line.

If the error is in the code of a [macro](macros.md#when-it-goes-wrong), the line number is that
of the line in the macro, and the message ends with the call of the macro: `..., in macro first-of from x.slarp:3`.

In a type, `_` is a part that is not known yet. A name like `total~7` is a local that a
macro made, or a local with the same name as something that a macro refers to.

## What the compiler knows

The lines below an error start with two spaces, and are the same for every command. They only have facts that follow from
your program. If there are none, you see only the form.

```clojure
(defmodule Shop
  (sig total (Fn [Int Int] Int))
  (defn total [price amount] (* price amount)))

(defn main [] (Shop.total 5))
```

```text
x.slarp:5: error: wrong number of arguments: Shop.total
  in: (Shop.total 5)
  wants 2: (Fn [Int Int] Int), defined at x.slarp:2
  got 1
```

- `in:` is the innermost form that is wrong. In a long form, `...` replaces the parts that are deep inside. If a macro made
  the form, you see the code that the macro made.
- `near:` is a name that you may have meant, with its type. You can use that name at that place: it is no private name of another
  module, and in [safe code](safe-code.md) it is one that safe code can call. If there is no `near:`, no name is similar.
- `wants`, `got` and `defined at` are about the number of arguments. In a type, a lowercase name is any type. A place in
  `std/` is in the library.
- `"s" is argument 2 of` and similar lines say which part has the wrong type, and where it is used.
- `moved at` and `borrowed by` say where a value went, or which variable still borrows it. If that variable borrows from more than one place, you see
  the line that made it borrow from this one. Some variables borrow [from neither](ownership.md#hold-a-reference), and the line then says so.
- `hint:` is there if a bracket is missing, or if there is one too many. It shows a line of your program with other brackets at its end, so that they agree
  with the indentation. There is one hint for each line that has to change: copy all of them, and the brackets match. It is a guess: if
  the indentation is wrong, so is the hint. A tab counts as one column. There is no hint if the indentation does not help, or if more than
  six lines would change.
- `fix:` is what to write instead. You only get one that works at that place: a `&` if the value lives as long as the
  reference is used, a `@` if the value can be copied, a name by itself if nothing else needs the value, a suffix if the
  number fits. If there is more to choose, or the compiler is not sure, there is no `fix:`. After the fix there can still be
  another error, about something else.
- `all~1, which is xs, is argument 1 of` is about a name in the template of a macro: in the template, `all` stands for the `xs` that you
  passed. The `fix:` is then about `xs`. There is no `fix:` if another place in the macro needs `xs` unchanged.

If `in:` is the only line below the error, [`slarp check`](commands.md#check), `sigs`, `eval` and `test` add the cause and
the fix from the tables on this page.

## More than one

One run gives the first error of every function that has one, in the order of the program. So fix all of them before you
run it again:

```clojure
(defn area [w h] (* w "h"))
(defn double [n] (* 2 (area n 1)))
(defn label [n] (shwo n))
(defn main [] (double 1 2))
```

```text
x.slarp:1: error: expected Int, got (Ptr Byte)
  in: (* w "h")
  "h" is argument 2 of *, which takes two of one type
x.slarp:3: error: unknown function: shwo
  in: (shwo n)
  near: show (Fn [(Ref a)] (Array Byte))
x.slarp:4: error: wrong number of arguments: double
  in: (double 1 2)
  wants 1: (Fn [a] Int), defined at x.slarp:2
  got 2
slarp: there may be errors in more functions than these
```

The compiler leaves out an error that can be the result of another one. If it is still there after your fix, you see it in the next run:

- A function with an error and no `sig` has no type. The compiler does not check code that depends on that type, as in `double`.
- If several calls of one function without a `sig` are wrong, the function itself may be wrong. You see only the first of these errors. The same goes for a macro of
  your program.
- A form that is written in a wrong way, such as `(let [x] 1)` or a parameter that is no name, is never the result of another error. You always see it.

The compiler trusts a `sig`, so with one you see more errors at once.

A function of the library can be wrong for one type and right for another, such as `Array.filter` for a type that cannot be copied. Each function
of yours that uses it with such a type gets that error. The end of the line says so: `in Array.filter ... from x.slarp:6`.

If no code uses a function with such a type, you get a `warning:` of `slarp check`, which ends in `which its sig allows`. For what
`check` tries, see [Generic functions](functions.md#generic-functions). You get no warnings as long as there are errors.

Some errors end the run, and hide those that would come later: errors about brackets, `include`, macros at the top level, types, a `sig`,
or a name that is defined twice.

`slarp: there may be errors in more functions than these` is the last line if

- an error was left out, or there are more than ten;
- a function without an error in it was not checked to the end, because it uses a function that has no type now, such as `double`, or `main` that calls it;
- a function with an error uses a generic one of your program, which may be wrong for that type;
- an error ended the run while the functions were being checked.

Without that line, all functions that are not in the list were checked and have no error. A function in the list can still have a second error. An
error about brackets or `include` comes before the compiler looks at functions, so you do not get the line with it.

You only get the first error if the program comes from a pipe, with [`slarp look`](commands.md#look), and on
[SlarpOS](os.md).

## Holes

Write `?`, or a name like `?price`, where you do not know what to write yet. The compiler
says what fits there:

```clojure
(deftype Item [price Int amount Int])
(sig total (Fn [(Ref Item)] Int))
(defn total [item] (* @(Item.price item) @(Item.amount item)))
(sig discount (Fn [Int Int] Int))
(defn discount [price percent] (- price (/ (* price percent) 100)))

(defn main []
  (let [item (Item.init 5 6)]
    (discount ? 10)))
```

```text
x.slarp:9: error: hole ? wants Int
  in: (discount ? 10)
  locals: item Item
  fits: (total &item) (Fn [(Ref Item)] Int)
  fits: @(Item.price &item) (Fn [(Ref Item)] (Ref Int))
  fits: @(Item.amount &item) (Fn [(Ref Item)] (Ref Int))
  fits: (discount ? ?) (Fn [Int Int] Int)
```

There are at most 8 lines with `fits:`, the best first: locals, then calls that take your locals. Definitions of your
program come before those of the library. A `?` in such a call is an argument that you still have to find. `_` is a type that nothing decides.
`locals` starts with the innermost local, and does not say which ones were moved. A local that owns memory only fits by its plain name if nothing
else uses it, and otherwise as a copy: `@&xs`.

- A program with a hole never compiles, even if nothing uses the function with the hole.
- If the same function has another error in its types, you see that one first. If a function has more than one hole, you see the first one that the compiler reached.
- `(? x y)` is a hole for a function: it wants a `(Fn [...] ...)`.
- In the template of a macro, a hole does not see the locals of the caller.
- `?` is not reserved. A name like `list?` is not a hole, and neither is a `?x` that you defined or bound yourself.

## Ownership

[Ownership](ownership.md#when-the-compiler-says-no) shows how to choose between the fixes.

| Message | Cause | Fix |
| --- | --- | --- |
| `used after move` | The value was given away, maybe in one branch only | Lend it with `&`, or give away a copy: `@&x` |
| `moved in a loop` | The second round would have nothing left | Lend it with `&`, give away a copy with `@&x`, or `set!` it again in the loop |
| `still borrowed` | Moved or replaced while a reference into it is in scope | End the `let` of the reference, or bind a copy: `first @(Array.nth &xs 0)` |
| `reference outlives the value it borrows` | A reference to a local or temporary, or a value that holds one, leaves its scope. Or a closure returns a reference to a value that it owns. Or `set!` to something that borrows from a newer local, or from the variable itself, as in `(set! hooks (Array.filter &hooks keep))` for an array of closures | Return the value itself. Capture a reference. Declare what you borrow from first. [Copy closures in a loop](ownership.md#filter-an-array-of-closures) |
| `cannot move out of a closure` | A closure keeps what it captured | `@&x` or `&x` |
| `cannot borrow a reference` | `&` on something that is a reference | Leave out the `&` |
| `cannot borrow Unit` | `&` on something without a value | |
| `needs an owner, cannot be used here` | `!` setter, `static` or raw pointer with a managed value | Use the version without `!` |
| `holds a reference, cannot be used here` | `!` setter, `static` or raw pointer with something that borrows | Use the version without `!` |
| `cannot be replaced in place` | `!` setter with a sum that has fields | Use the version without `!` |
| `cannot store in an array` | `()` as element | |
| `cannot copy` | `@` on a value that has a [drop function](ownership.md#run-code-when-a-value-is-dropped), or that holds one that does. For a function type: a closure of that type captured such a value, at the line it names | Lend it with `&`, or move it |
| `cannot take apart what has a drop function` | `match` moves a managed field out of a value, but its drop function needs the whole value | `match-ref`, or `_` for that field |
| `C cannot take or return what has a drop function` | A `register` with such a value, not a reference to it | `(Ref T)` or `(Ptr T)` |

## Types

| Message | Cause | Fix |
| --- | --- | --- |
| `expected X, got Y` | Two types do not match: the code has a Y where an X is needed. With `expected (Ref T), got T` you forgot `&`, the other way round `@` | For numbers, [match the operands](numbers.md#match-the-operands) |
| `hole` | A [hole](#holes) is not filled in yet | Write what fits |
| `cannot infer type, use the` | Nothing decides the type, or `main` came out generic | `(the (Array Int) [])`, `(the (Maybe Int) (Maybe.Nothing))`, or a `sig` |
| `expected _, got X`, `expected X, got _` | A type would contain itself, as in `(f [f])` | |
| `cannot compare` | Only numbers and booleans compare | Compare fields, or `String.=`. [Vectors](vectors.md#compare-and-choose) have `eq` and `lt` |
| `cannot cast to X, got Y` | One of the two is a [vector](vectors.md#other-lanes). A cast keeps the number of lanes, and a mask is not a number | `low`, `high` or `narrow` for lanes of another width, `splat` for one number |
| `expected a number, got` | A cast uses a non-numeric type | Use a [numeric type](numbers.md#choose-a-type) for both the input and result |
| `mod needs integers` | Floating-point remainder | Use integer operands |
| `vectors of integers have no / and no mod` | No processor has an instruction for it | `cast` to a [vector](vectors.md) of floats, or `bit-shift-right` |
| `a mask only has bit-and, bit-or, bit-xor and bit-not` | Another operator on what a [comparison of vectors](vectors.md#compare-and-choose) gives | `select` to turn it into numbers |
| `a lane has to be a literal from` | The number of a lane is part of the instruction, and has to be within the number of [lanes](vectors.md#functions) | `store!` the vector in an array, and take the element from there |
| `bit operations need integers` | A [`bit-` operator](syntax.md#operators) on a float | `cast` to an integer type first |
| `expected a reference, got` | `@`, or a function that wants `&` | |
| `show needs a reference, got` | `show` with a value that owns memory, which it would use up | `(show &x)` |
| `a word, and also a variable` | In `(run ls path)` a name is its own text, but there is a variable with this name too | For the value: `&path`, or `[path]` if it is a reference already. For the text: `"path"` |
| `str needs a reference, got` | `str` with a variable that owns memory, which it would use up | `(str &x)` |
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

These are the errors of [`implement`](ownership.md#run-code-when-a-value-is-dropped). A function of the
wrong type gives `expected (Fn [(Ref T)] Unit), got`.

| Message | Cause | Fix |
| --- | --- | --- |
| `cannot implement` | Only `drop`, `swizzle` and [the operators `+`, `-`, `*`, `/` and `mod`](data-types.md#operators) can be implemented | |
| `only a deftype can have a drop function` | A built-in type, or no type at all | Put it in your own struct |
| `already has a drop function` | A type can have only one | |
| `drop function outside the module or file of its type` | Only the module or file that defines a type can give it a drop function | Put your own struct around it |

## Operators and fields

These are about [operators](data-types.md#operators) and [fields by their name](data-types.md#a-field-by-its-name).

| Message | Cause | Fix |
| --- | --- | --- |
| `only a deftype can have an operator` | `implement` for a built-in type, or no type at all | Put it in your own struct |
| `a type with parameters cannot have an operator` | `implement` of an operator for a generic type | A function, or a type without parameters |
| `operator outside the module or file of its type` | Only the module or file that defines a type can say what an operator does for it | Put your own struct around it |
| `an operator needs a function with a sig and no type variables` | The function has no `sig`, or is generic | Write its `sig` |
| `an operator needs a function of two values, one of them of the type, got` | | |
| `a swizzle needs a function of fields with one type, that makes the type, got` | `(implement swizzle Vec2 f)` wants an `f` such as `(Fn [Float32 Float32] Vec2)` | |
| `safe code can use this operator, so its function needs an offer` | The function reaches the outside world, and the program has [safe code](safe-code.md#what-it-can-call) | `(offer function)` if safe code may do that. Otherwise make it a function without an operator |
| `already has a function for these types` | Two functions for one operator take the same types | |
| `no + for X and Y`, `no - for`, `no * for`, `no / for`, `no mod for` | The operator has no function for these two types, in this order | `implement` one. Between two number types, [match the operands](numbers.md#match-the-operands) |
| `no field` | The struct has no such field. With more letters: a letter without a field, fields of different types, or no `swizzle` for that many | |
| `the type of this is not known here, add a sig` | `(.x v)` needs to know what `v` is | A `sig`, or `(the Point v)` |
| `expected a struct, got` | `(.x v)` of something else | |
| `this would use it up, lend it with &` | `(.x v)` of a struct that owns memory | `(.x &v)` |
| `a field that owns memory cannot be copied like this` | `(.xs &v)` of an array, for example | `(T.xs &v)` for a reference to it, and `@` of that for a copy |

## Shaders

A [shader](gpu.md) can do less than another function. If the mistake is in a function that the shader calls, the error ends with the way there:
`in f from x.slarp:7` is the function with the mistake, and the line that calls it.

| Message | Cause | Fix |
| --- | --- | --- |
| `a shader has no values of type` | An array, a function, a `Float64`, a vector of 16 bytes, or a type that owns memory | [What to use instead](gpu.md#what-a-shader-can-do) |
| `a shader has no text` | A `"text"`, also for `panic` or `assert` | |
| `a shader cannot change a global` | Many calls of the shader run at once, and the graphics processor cannot reach the globals of the program | Write to memory that is an argument |
| `a shader cannot read a global that something changes` | The shader gets the value that the global has in the source | Make it an argument |
| `a shader cannot call C` | A function from `register` | [The functions of `Gpu`](gpu.md#numbers) |
| `a shader cannot call a function that calls itself` | A graphics processor has no stack | A loop |
| `a shader cannot use asm`, `a shader has no pointers to code` | Those are for the processor of the computer | |
| `a shader has atomics of its own, such as Gpu.atomic-add!` | [An atomic of `Pointer`](memory.md#atomics) is for the processor of the computer | [Those of `Gpu`](gpu.md#groups) |
| `only a compute shader has memory of its group` | A `static` in what a vertex or fragment shader does | |
| `a shader needs the name of a function` | `(Shader.compute f 64 1 1)` with something else than a function that is defined with `defn` | |
| `a shader needs a function with a sig and no type variables` | The function has no `sig`, or is generic | Write its `sig` |
| `a compute shader needs a (Fn [(Ptr arguments)] Unit), got`, `a vertex shader needs a (Fn [(Ptr arguments) (Ptr out)] Unit), got`, `a fragment shader needs a (Fn [(Ptr arguments) (Ptr in) (Ptr out)] Unit), got` | [The type](gpu.md#without-the-modules) that this kind of shader has | |
| `a group of a compute shader needs three numbers, that are written out` | The size of a group is a part of the code, so it has to be three literals from 1 to 1024 | |
| `a group of a compute shader has at most 1024 members` | The three numbers multiplied | Start more groups |
| `the arguments of a compute shader take at most 128 bytes, put them in memory`, `the arguments of a vertex shader take at most 80 bytes`, `the arguments of a fragment shader take at most 48 bytes` | More does not fit in what a graphics processor gets with the command | A struct in memory, and its pointer as the argument |
| `what goes between the stages of a shader starts with a Vec4 for the place, got` | The first four numbers of what a vertex shader gives say [where the corner is](gpu.md#triangles) | Put a `Vec4` first |
| `a fragment shader gives four numbers of one type for each picture, got` | A colour is four `Float32`, `Int32` or `UInt32` | `(vec4 x 0f32 0f32 1f32)` for one number |
| `between the stages of a shader go at most 64 numbers of 32 bits, got`, `a fragment shader gives at most 32 numbers of 32 bits, got` | The type is too large, or has something else in it than `Float32`, `Int32` and `UInt32` | |
| `on-gpu needs a function with a sig and no type variables` | The same as for a shader | Write its `sig` |
| `on-gpu needs the name of an instruction in quotes` | `(on-gpu f "sqrt")` | |
| `each call of a shader can only have its own static` | `(on-gpu x "own")`, where `x` is not a [`static`](gpu.md#memory-of-one-call) | Make it one: `(def x (static Int32 64))` |

Some mistakes only show when the code for the graphics processor is made. Those [have no line](#without-a-line).

## Threads and lanes

[Threads and lanes](concurrency.md) explains the rules. An error in a function that a lane or a thread calls has the place where it is written in
that function, and below it which calls lead there and where the lanes or the thread start.

| Message | Cause | Fix |
| --- | --- | --- |
| `data race: X is shared, and written here` | An `fn` that runs on lanes changes something that it captured, or something that the function around it lends it only to read. All lanes have that | `Lanes.split!` gives each lane a part of its own, and `Lanes.sum` makes a total. What all lanes change goes in a `Lock` or an `AtomicInt` |
| `data race: others can use this memory, and it is written here` | The same, through a raw pointer or a value that came out of a function | Give each thread memory of its own, or say `(concurrent f)` of the function if it takes care of this |
| `data race: X is shared by the whole program, and written here` | A lane or a thread does `set!` of a global | An `AtomicInt` or a `Lock`, or let the `fn` give what it found |
| `data race: X is shared by the whole program, and read here` | A thread reads a global that something in the program changes with `set!` or through its address | Read it before the thread starts, and let the `fn` capture what it was |
| `data race: X is shared by the whole program, and used here` | A thread uses a `static` | `(concurrent X)` of the `static`, if all that uses it is atomic or behind a lock |
| `data race: this gives a pointer to memory that others can use` | A function that a lane calls gives a raw pointer into something shared, and nobody knows what happens with that | Use it where it is, or say `(concurrent f)` of the function |
| `data race: what is split here is used in another way too` | An array goes to `Lanes.split!`, and its `fn` captures the same array, or it is split twice in one call | Use only the part that the `fn` gets. Of a struct, take the other field out before: `(let [ys (Name.ys &x)] ...)` |
| `cannot go to another thread` | A raw pointer, a reference that a thread would keep, or a type with a drop function of its own | Move the value itself or a copy. For your own type, `(concurrent T)` says that it can |
| `not known to be safe on several threads` | A lane or a thread calls a C function, runs `asm` or `Pointer.call`, or uses an allocator of your own. Or a thread makes a pointer of a number with `Pointer.at` | `(concurrent f)` of the function that does it, if several threads can do that at once |
| `an interrupt cannot wait` | Something that an `(interrupt f)` calls can wait for a lock, print, or make or free memory | Put what is to be done in a `Ring` or an `AtomicInt`, and do it elsewhere |
| `a function that captured a reference cannot stay here` | An `fn` goes into a `Cell`, a `List` or something else that [`holds`](concurrency.md#what-the-compiler-believes) it, and nobody knows for how long | Let the `fn` capture the value itself, or a copy: `@x` |
| `the type of this function hides that the result points into` | It gives a reference that it made with `Pointer.ref`, of something that its type does not name. So whoever calls it cannot see what must stay | Let it take an `fn`, and call that with the reference |
| `what this fn gives can hold a reference` | The `fn` that `Lock.with!` or `Shared.with` calls gives a reference to what is inside, or a value that can hold one | Give a copy: `@x` |
| `expected a name, or (word name ...) with lanes, looks, thread, shows, lends, keeps, holds, writes, entry, interrupt or anywhere` | Something else in `(concurrent ...)` | [What the compiler believes](concurrency.md#what-the-compiler-believes) lists the words |

## Names and forms

| Message | Cause | Fix |
| --- | --- | --- |
| `unbound symbol` | No variable with this name. In the code of a macro: not a parameter or a local of the macro. In what a macro made: a template and its caller [do not see each other's locals](macros.md#where-a-name-comes-from). In `private`: the module has no such name | In a template, `%x` |
| `unknown function` | No function with this name. Also for a field or variant that does not exist. `quote` or `unquote`: a `'` or `%` outside a macro | `slarp docs` with a word for what you need, such as `slarp docs map`, or `slarp look '*map*'` |
| `a name cannot start with a dot` | `.name` is defined, or used as a value. Such names are for what `slarp eval` and `slarp test` [add to a program](commands.md#test) | Another name. As the head of a form it is [a field](data-types.md#a-field-by-its-name). As a word of a [command](library.md) it is fine: `(sh ls .git)` |
| `already defined` | Two things with one name. A macro and a function count. Or the name of a form of the language, such as `mod`, `not` or `Pointer.at`: a call would never reach your definition. Or a macro with a name that is [taken](macros.md#when-it-goes-wrong) | Included files share your names. A [module](modules.md) keeps them apart |
| `cannot set!` | A parameter, reference, captured value, function or `static` | Bind a new local with `let` |
| `wrong number of arguments` | Often a body with two expressions, or `(+ 1 2 3)`. Also for a macro | `do`, or nest |
| `replace! needs a field or an element of a local` | A whole local, a parameter that is a reference, a temporary, or a function of your own in between | `set!` for a whole local. Else [write out the way to the place](ownership.md#take-something-out): `(Array.nth (Point.ys &p) 0)` |
| `an atomic is an Int, UInt64, Int32 or UInt32` | A [`Pointer.add-seq!`](memory.md#atomics) or another atomic on a `Bool`, a smaller number, a float or a struct | One of these four, with `1` for `true` |
| `asm needs its text in quotes` | Not a string after `asm` | A macro can make the string |
| `bad asm constraints` | The second string is empty, or not [one output, then inputs, then clobbers](memory.md#instructions), with commas and no spaces. `*` and `!` cannot be in it | |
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
| `private` | The name is private to another [module](modules.md#private). Also a private name in code that a `defndynamic` of a [sealed module](modules.md#sealed) gave to a macro outside it | Use a public function of the module. For code of a `defndynamic`: make that a macro |
| `private outside a module` | `(private ...)` at the top level | Put it in the `defmodule` |
| `sealed` | A `defmodule`, a definition or a type adds something to a [sealed module](modules.md#sealed), from outside its brackets | Put it in the module, or choose another name |
| `opaque outside a module` | `(opaque ...)` at the top level | Put it in the `defmodule` |
| `opaque is for a type` | The name after `opaque` is a function, a global or a macro | `private` for those. [Opaque](modules.md#opaque-types) is for a type |
| `sealed outside a module` | `(sealed)` at the top level | Put it in the `defmodule` |
| `macro would get names of a sealed module` | A macro of a sealed module calls its argument with private names of the module, and you passed a macro | [Give it a function](modules.md#sealed) |
| `form would get names of a sealed module` | A macro of a sealed module calls its argument with private names of the module, and you passed `set!` or `export`, which take a name and not a value | [Give it a function](modules.md#sealed). Only the module itself can change its private names |
| `not allowed in safe code` | A file that was read by `include-safe` uses something that [safe code](safe-code.md) cannot. Or it calls a function that [reaches the outside world](safe-code.md#what-it-can-call), directly or through others | Give it a [`Files` or `Programs`](library.md#files-and-programs-for-safe-code), `offer` a function for it, or trust the file: `include` |
| `module of trusted code` | Safe code adds something to a module of trusted code, or of the language | Put it in another module |
| `safe code cannot set! what is of trusted code` | Only trusted code changes its globals. Also when safe code gives the `set!` to a macro of trusted code | Let trusted code offer a function |
| `trusted code cannot call a macro of safe code` | The macro would write code in trusted code. Also when a trusted macro calls a macro that it got as an argument | [Use a function](safe-code.md) |
| `unknown module` | `use` of a module that no `defmodule` or type makes | A typo, or a missing `include` |
| `ambiguous, in more than one used module` | Two modules [in use](modules.md#use) have this name | Write the prefix |
| `bad argument in macro` | The code of a macro got a form that it cannot work with, such as `car` of a number, or made a number of more than 18 digits. The message names the function | Test first, with `list?` or `empty?` |
| `macro runs too long` | Macros evaluated more than 10,000,000 forms, all together. Often a `defndynamic` that calls itself twice, and each of those twice again | Bind a result with `let`, and use that twice |
| `macro expands without end` | A macro makes a call of itself, a thousand times over | Stop when nothing is left |

A message from [`macro-error`](macros.md#deciding) has the text that the macro gives it.

## Top level

| Message | Cause | Fix |
| --- | --- | --- |
| `bad top-level form`, `unknown top-level form` | Only [these](syntax.md#top-level) can be there. Or a `defmodule`, `use`, `private`, `offer` or `defmacro` without a name, or `sealed` with one | Put code in a function |
| `sig without defn` | The program has no function with this name, or there is a typo in one of the two | |
| `expected (Fn [args] ret)` | A `sig`, a `register` and a [`Pointer.call`](c.md#functions-behind-a-pointer) need a function type | |
| `def needs a literal or (static T n)` | A global cannot be computed | Set it in `main` |
| `bad static` | The size must be a number above 0, and the optional number after it a power of two up to 4294967296 | |
| `bad deftype` | See [Data types](data-types.md) | |
| `type must be defined earlier, or used through Array` | Contains itself, or a later type. Also as an argument, as in `(Maybe Node)` in `Node` | Move it up, or use an array |
| `Array needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)`<br>`capturing needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)` | No allocator | `(include "std.slarp")`, or [write one](memory.md#your-own-allocator) |
| `bad register` | The linker name is not a string, or empty | |
| `registered with another type than` | Two `register` forms give one C function two types | |
| `bad export` | The linker name is not a string, or empty | |
| `cannot export a generic function, give it a sig` | C needs one type, and nothing in the function decides it | `(sig f (Fn [Int] Int))` |
| `cannot be passed to or from C` | An array, a struct, a sum, a vector or a closure in the type of an [exported](c.md#export-a-function) function, or of a [`Pointer.call`](c.md#functions-behind-a-pointer), which does not take a reference either | A `(Ptr T)`. For an exported function also a `(Ref T)` |
| `Pointer.of needs an exported function` | C can only call a function that has a name for the linker, and that is not a closure | `(export f)`, then `(Pointer.of f)` |
| `already exported` | Two functions with one linker name | |
| `already has a linker name` | A function that is exported twice, or that comes from C | Define another function that calls it |
| `exported with another type than` | It replaces a C function that is registered with another type | Give both the same `sig` |
| `result of a C function cannot point into` | The function returns a reference, or a value that holds one, and takes a reference to a type that does not contain such a value. Slarp could not tell what the result borrows | Use a `(Ptr T)` for one of the two, see [C](c.md#call-a-c-function) |
| `linker name is reserved` | `main`, or a name that starts with `.` or `slarp.`. Or an `export` of `main`, which C can call without one | |
| `bad include` | `include` and `include-safe` need one file name in quotes | |
| `already included as trusted code` | Trusted code has the same file in an `include` and in an `include-safe`. One of the two is a mistake | Choose one |
| `include not found`, `cannot read` | The file is not next to the file that includes it, and not in `std/` or `modules/` | |
| `no tests` | [`slarp test`](commands.md#test) found nothing to run. A test is in the file itself, has a name that starts with `test-`, and gives a `Bool`. If it has parameters, it needs types that [an input can be made for](commands.md#tests-with-parameters) | |

## Text

| Message | Cause |
| --- | --- |
| `unclosed bracket`, `unclosed string` | The line is where the bracket or string starts. The closing one can be missing much further down |
| `unexpected character`, `unexpected end of input` | A bracket too many, or `&` and `@` with nothing after it. Or an expression for [`slarp eval`](commands.md#eval) without anything in it |
| `more than one expression` | Each argument of [`slarp eval`](commands.md#eval) is one form. Put the next one in separate quotes, or put both in a `do` |
| `bad number` | A malformed decimal, exponent or suffix, such as `1.`, `1e+`, `12ab` or `1.0i8` |
| `integer literal too large` | More than 18 digits without a suffix. Use `i64` or `u64` |
| `integer literal out of range for` | The integer does not fit its suffix, or an unsigned literal has a minus sign |
| `unknown character name` | Only `\space`, `\newline`, `\tab`, `\return` and single characters |
| `unknown string escape` | Only `\n`, `\r`, `\t`, `\e`, `\"` and `\\` |
| `nested too deeply` | More than 1000 brackets inside each other, also in code that a macro builds. Or a macro that evaluates more than 2000 forms inside each other. A `defndynamic` that calls itself in an `if` gets about 1000 deep, and about 660 if the call is also in another form, as in `(+ 1 (f x))` |

## Without a line

| Message | Cause |
| --- | --- |
| `input too large, a compiler table is full` with a number | The number is how much the table has room for. See [limits](front-end.md#limits) |
| `too many nodes in this program` with the limit | [A node](front-end.md#limits) is a name, a number, a string or a list. If macros made most of them, look at the macro in the message: one that calls itself with the rest of its arguments copies them each time |
| `cannot read input` | The compiler could not read stdin, or it was given a directory |
| `cannot read` with a file | The file does not exist, or you may not read it |
| `cannot write to` with a path | You may not write there, or there is no room. Slarp needs to write temporary files in `TMPDIR` or `/tmp` |
| `this would change the program, so fmt leaves it alone. That is a mistake in slarp` | What [`slarp fmt`](style.md#layout) made has other words than the source. Please report the file |
| `this file is not from slarp editor, so it stays as it is` with a path | You or somebody else wrote it. Move it, or give [`slarp editor`](style.md#editors) another folder |
| `the docs have no such page, see slarp docs` with a name | [`slarp docs`](commands.md#docs) prints the names. It reads `docs/` next to the program |
| `this page has no heading with these words, see slarp docs PAGE` with the words | `slarp docs` with only the page prints its headings |
| `there is no home folder, so give the folder of the editor` | `HOME` is not set, or `USERPROFILE` on Windows |
| `cannot start VS Code to install this. Run slarp editor vscode FOLDER, and give VS Code the file that this makes` | The command `code` is not in your `PATH`. In VS Code, `Extensions: Install from VSIX...` takes the file |
| `cannot find itself` | `slarp` starts itself for each part of the work. On Linux it needs `/proc` for that |
| `use -o, this is not a .slarp or .ir file` | The executable gets the name of the file without its extension. Without a known extension it would replace the source |
| `the targets are macos, macos-x64, macos-universal, linux, linux-x64, windows-x64, slarpos, pi4 and wasm, not` with a name | See [`slarp com --target`](commands.md#targets) |
| `there are no shared libraries for` with a target | [`--library`](c.md#make-a-shared-library) is for Linux, macOS and Windows |
| `this library exports nothing: see docs/c.md` | A library without exports has nothing to call. [Export](c.md#export-a-function) a function |
| `cannot find runtime/, that is next to this program` | `slarp` was copied without `runtime/`. [Make a symlink](start.md#put-it-in-your-path) instead |
| `this program has no main` | A program starts with `main`. Only [an image without a system](freestanding.md#an-image) and [WebAssembly](webassembly.md) do not need one |
| `this program exports nothing, so nobody can use the module` | A [WebAssembly](webassembly.md) module needs an `export` or a `main` |
| `a module already has something with this name` with `memory` | A [WebAssembly](webassembly.md) module gives its memory that name. [Export](c.md#export-a-function) the function with another one |
| `the globals do not fit in the 4 GB of WebAssembly` | Make each `static` smaller, or ask for memory when it is needed |
| `asm for WebAssembly can only be memory.grow, not` with an `asm` | An [`asm`](memory.md#instructions) is for one processor, and this one is for ARM |
| `asm outside a function is not possible in WebAssembly` | The same |
| `this is registered with another type than it has` with a name | For [WebAssembly](webassembly.md) a function has one type. Register it with the type that it was exported with, or that the library uses |
| `nothing here defines this:` with names | They are registered, or an `asm` uses them, but [no file or library has them](c.md#where-c-functions-come-from). For an executable on macOS, and one with the C library on Linux, you get a message of the system instead, when the program starts |
| `nothing here defines this, and no library of Windows has it:` with names | The same, for [Windows](c.md#on-windows). It can be a function that C only has in a header file there, such as `snprintf` |
| `is for a C long, that has 32 bits on Windows` with a function | [Register it](c.md#on-windows) with an `Int32` there, or use the other function that it names |
| `in asm,` with a reason and a line | The assembler does not take that line of an [`asm`](memory.md#instructions). A line that it does not know can be a number: `.inst 0xd503201f` |
| `asm can have these constraints:` with a list | [The constraints](memory.md#instructions) say in which registers the operands go |
| `there are no registers left for an asm` | It has too many operands, or names too many registers that it changes |
| `asm outside a function cannot go in assembler text` | It is assembler already. For `slarp asm`, put it in a separate file |
| `an address that is not aligned` | An `asm` takes `:lo12:` of a name for a load or store that is wider than the name is aligned. Put `.balign` in front of it |
| `too much of something in this program` | See [limits](front-end.md#limits) |
| `--gpu is spirv, metal, v3d or none, not` with a name | See [the kinds of shaders](commands.md#shaders) |
| `there are no shaders in` with a file | `slarp shaders` only writes the code of [shaders](gpu.md) that `main` uses |
| `which kind of shaders? Use --gpu spirv, metal or v3d` | The target has none of its own, or you said `none` |
| `on-gpu names an instruction for shaders that is for other types` with a line | The `sig` of the function differs from what [the instruction](gpu.md#without-the-modules) takes and gives. The line ends with both, a letter for each: `f` is a `Float32`, `u` a `UInt32`, `s` an `Int32`, `i` an `Int`, `b` a `Bool`, `p` a pointer and `-` something that no instruction has |
| `an instruction for shaders that is not known` with a line | [`on-gpu`](gpu.md#without-the-modules) has another name than the instructions that there are |
| `a shader cannot be made of` with a function and `a group has at most 32768 bytes of memory` | The `static`s that this shader uses are too large together |
| The same with `the address of a local or a static would go in memory`, `one address here is of a local or a static on one way, and of other memory on another`, or `it compares the address of a local or a static with something else` | In a shader, the memory of a group and the memory of a call are apart from all other memory. An address there says nothing elsewhere. Give a function the memory that it needs as an argument, and do not choose between two kinds with an `if` |
| The same with `it writes to what it was given` | The arguments themselves cannot change. A pointer in them can point at memory that does |
| The same with `a group on a V3D has at most 256 members`, `a V3D has only compute shaders here so far` or `a V3D has nothing for rays` | [What there is for a Raspberry Pi 4](gpu.md#raspberry-pi-4) |
| `this function is too large, split it in two:` with a function | See [limits](front-end.md#limits). It is often one whose macros write a lot |
| `this is IR, only Slarp can be asked about` with a file | `slarp check`, `sigs`, `look`, `eval` and `test` read the source |
| `nothing here is called` with a pattern | [`slarp look`](commands.md#look) needs the full name, or `*` for a part of it. It searches the file and the files that it includes |
| `because of this error, some types or what a function reaches can be missing here` | `slarp look` found the definition, but the program has the error above it |
| `there may be errors in more functions than these` | There were [more than ten](#more-than-one), or the compiler stopped looking |
| `not every generic function was tried to the end` | `slarp check` gives [warnings](functions.md#generic-functions) for ten functions at most. Or a function calls another one that has a warning, or needs more types than fit |
| `this crashed` with a step | A bug in Slarp: please keep the program |
| `cannot run` with a program | The program does not exist, or is not executable. On Windows [it has to end in `.exe`](library.md#on-windows) |
| `cmd: command too long`, `cmd: too many arguments` | More than 1 MB of arguments, or 10,000 of them |
| `cmd: cannot start another program`, `cmd: cannot make a pipe` | The system is out of processes, memory or open files |

These messages start with `slarp:`, or with `cmd:` if starting another program went wrong. Any other message that starts with `slarp:` and has no file and
line comes from the back end, and is a bug in Slarp: please keep the program.

## When it runs

If a check stops a program on macOS, Linux or Windows, the program says on stderr which check, and where:

```clojure
; prices.slarp
(include "std.slarp")

(defn price [prices i]
  @(Array.nth prices i))
(defn test-price [] (= (price &[3 5 8] 7) 8))
```

```sh
$ slarp test prices.slarp
prices.slarp:5: index 7 is outside an array of 3
test-price: killed by signal 5
FAILED test-price
1 of 1 failed
```

On macOS and Linux it then dies from signal 5, for which a shell gives exit code 133. On Windows the exit code is 0x80000003, which `cmd-wait` turns
into 133. This also happens if stderr is closed, or is a pipe that nobody reads any more. The other reasons are:

- `no memory for 4096 bytes`: `alloc` gave a null pointer.
- `division by 0`, and `the smallest number divided by -1 is too large`: `/` or `mod` of integers. The second is only
  for [safe code](safe-code.md). In trusted code nothing checks for it.

The line is the one with the `Array.nth`, or with the other form that stopped the program:

- In a generic function or a closure it is the line inside that function, not the line of the call. It is the same for all types and all calls. To
  find the caller, `assert` in the function what you expect.
- In code that a macro made it is the line of the call of the macro.
- In a function of the library it is a line in `std/`, such as `std/core.slarp:181`.
- There is no line if a copy with `@`, or `show`, found no memory.

If a program exports its own `write`, that function prints the message on macOS, and on Linux with the C library. If a check stops that function too, there is no message.

For these messages, an executable contains the names of its source files, as they were given to `slarp com`. The names of files in `std/` and
`runtime/` start with that folder. So the executable does not show where Slarp is on your computer, and is the same as one that somebody else makes.

A program that dies from another signal, which gives any other exit code above 128, prints no message. It followed a bad raw pointer, or had
[a stack overflow](#exit-code-139-stack-overflow-deep-recursion).

If a test does not get to its end, [`slarp test`](commands.md#test) says how it ended: `test-x: stopped with exit code 1`, as
after `panic`, or `test-x: killed by signal 5`, below the message of a check. With `cannot start a process` the system is
out of processes or memory.

### Exit code 139: stack overflow, deep recursion

`exit code 139` without a message usually means that a function called itself too often, and that the size of the stack was not enough. That is 8 MB for the
program and for each thread, and 16 MB for the program on Windows. On macOS and Linux, `ulimit -s` sets it for the program.

- A call takes 16 bytes of the stack or more, for what it still needs after the calls that it makes. A small function can go 500,000 deep. One level of brackets in a parser
  is several calls with more to keep, and can take 1000 bytes: then 8000 levels fill it.
- If the input decides how deep it goes, count the depth, and give an error at a limit that you tested. Or keep what is still to do in an array, in a loop.
- A tail call, the last thing that a function does, takes stack like any other. Write a loop.
