# Safe code

With `include-safe` you can run code that you do not trust in your own program, such as a plugin that somebody else wrote. That code can
compute, print, and stop the program. It cannot reach memory that it was not given, and it cannot use anything outside the
program by itself: no files, no programs, no environment. If it may use one of those, your code passes it a value for that.

Safe code can still run forever, use all memory, and print what looks like your output. Read [What stays up to you](#what-stays-up-to-you)
before you run code that you do not trust.

## Include a plugin

`(include-safe "plugin.slarp")` reads that file as safe code, together with everything that file includes. The rest of the program is
*trusted code*. Here the plugin gets a `Till`, and can only write through it:

```clojure
(include "std.slarp")
(include-safe "examples/plugin.slarp")

(defmodule Till
  (sealed)
  (private Till)
  (deftype Till [prefix (Array Byte)])
  (defn open [name] (Till.init (String.from-cstr name)))
  (defn note [till text] (do (String.print (Till.prefix till)) (println text))))

(defn main []
  (let [till (Till.open "till: ")]
    (do (print-int (Plugin.price &till 1250)) (println "") 0)))
```

The plugin prints `till: ten percent off` through the `Till`, and then the program prints the new price, `1125`.

[`examples/plugin.slarp`](../examples/plugin.slarp) is the plugin. [`examples/plugins.slarp`](../examples/plugins.slarp) is a longer version of this
program.

If a file does something that safe code cannot, the program does not compile. The file that includes decides what is safe code, never
the file itself:

```clojure
(include-safe "tests/safe/raw.slarp")
```

```text
tests/safe/raw.slarp:2: error: not allowed in safe code: Pointer.get
```

You can put the `include-safe` anywhere in the file. The compiler reads all trusted code first. If trusted code defines a name, that name in trusted code always means
that definition.

## Give it something to work with

| Safe code has to | Give it |
| --- | --- |
| Read or write files | A [`Files`](library.md#files), for one directory |
| Run programs | A [`Programs`](library.md#programs), with the commands that it may run |
| Know the time, a variable of the environment or the text on stdin | The text or the number, which your code reads |
| Decide when to read that, or do one other thing | A closure |
| Use something of your own, such as the `Till` above | A value of a type that is private in a [sealed](modules.md#sealed) module |
| Call a function of yours that reaches the outside world | [An `offer`](#what-it-can-call) of that function |
| Use all processors | `(include "threads.slarp")` in your program. Safe code can then use all of [Threads and lanes](concurrency.md), and cannot have a data race either |

The library has two values that stand for a part of the outside world: a `Files`, for one directory, and a `Programs`, for
starting programs. They come with `(include "system.slarp")`. Your code makes them, and safe code gets them as arguments.
This is a whole plugin, as somebody else might write it. In a separate file it does not need the two includes:

```clojure
(include "std.slarp") (include "system.slarp")

(defmodule Summary
  (defn save [files]
    (try [text (Files.read files "today.txt")
          _    (Files.write files "summary.txt" &(String.slice &text 0 4))]
      (Result.Ok (Array.length &text)))))
```

And this is a program that runs one, [`examples/summary-plugin.slarp`](../examples/summary-plugin.slarp):

```clojure
(include "std.slarp")
(include "system.slarp")
(include-safe "examples/summary-plugin.slarp")

(defn main []
  (match (try [notes (Files.open "examples/notes")     ; only this directory
               looking (Files.read-only &notes)]       ; and only to read
           (do (println-show &(Plugin.look &looking))  ; (Result.Ok "Carp is on the menu today.")
               (Plugin.summarise &looking)))           ; reads that too, and then wants to write
    (Result.Ok n) n
    (Result.Err why) (do (println-show &why) 0)))      ; (System.Problem.ReadOnly "summary.txt")
```

[`examples/summary.slarp`](../examples/summary.slarp) is a similar program.

Both types are private in a [sealed](modules.md#sealed) module, so safe code cannot make a value of them. The compiler refuses `Files.open` and
`Programs.any` in safe code, because these make a new value from nothing. From a value that it has, safe code can make another that allows less, never
one that allows more. [Library](library.md#files-and-programs-for-safe-code) lists all their operations and their exact
limits.

There is no such type for the clock, the environment and stdin, because safe code can only read from those. Read them yourself and
pass on the text or the number. If the plugin should decide when to read, give it a function. A closure is a permission too:
`(Plugin.play (fn [] (roll-dice)))`.

## What it can call

The compiler refuses these in safe code, directly or through any number of calls, and also if a macro of yours writes the name:

- C functions, except `alloc` and `dealloc` behind an array.
- `asm`, `Pointer.call`, `Pointer.get-volatile` and `Pointer.set-volatile!`.
- `Shader.compute`, `Shader.vertex` and `Shader.fragment`, which give the code of a [shader](gpu.md).
- Making a value of a type that is private in a [sealed](modules.md#sealed) module: with `init`, a variant, or a
  setter such as `set-level`, which makes one out of another.
- Every function that calls one of these, and every function that calls that one. A type counts as calling its
  [drop function](ownership.md#run-code-when-a-value-is-dropped).

The function of [an operator](data-types.md#operators) has no name where it is called. So if the program has safe code, and that function does one of these,
its `implement` is an error, unless you offer the function.

So nobody has to keep a list of dangerous functions. The compiler refuses a function of yours that opens a file without any work
from you, and a new one in the library too:

```clojure
(include-safe "tests/safe/reader.slarp")
(include "std.slarp")
(defn settings [] (read-file "settings.txt"))
(defn main [] 0)
```

```text
tests/safe/reader.slarp:2: error: not allowed in safe code: settings
```

To let safe code call it, write `(offer settings)`, next to the function, in its module or at the top level. The compiler does not look inside an
offered function, so a function that only calls `settings` is then allowed too. Safe code itself cannot offer anything. Code that you do not trust can
call an offered function with any argument, so check the arguments. A C function stays refused, also if you offer it: call it in a
function that checks what it gets, and offer that one.

Printing is the exception. Safe code can always call `print`, `eprint`,
`print-int`, `print-uint`, `print-float`, `String.print` and `String.eprint`, and functions that only call those, such as `println`. It can also stop the program, with `panic` or
`assert`. If your program defines its own function with one of these names, safe code can call that too.

## What stays up to you

- Safe code can call every function of yours that does not reach the outside world, with any argument. If it changes something in
  your program that a plugin should not touch, make it `private` in a module.
- Safe code can do everything that the values you give it allow. If you give it a `Files` for `/` or a `Programs` for any program, `include-safe` protects
  nothing. The same goes for a `Files` for a directory with something in it that you will run later.
- If a function of yours takes a pointer and a length, it has to check these itself.
  Or make the function `private` in a module.
- Only a [sealed](modules.md#sealed) module prevents that other code makes a value of your type. Anyone can make a value of a type at the top level.
- Safe code can copy a value that it holds with `@`. If there may only be one, give the type a
  [drop function](ownership.md#run-code-when-a-value-is-dropped): such a type cannot be copied.
- You cannot take back a value that you gave: there is no way to revoke a `Files`. The access ends when the last value is dropped. If you lend a `Files` with `&`,
  safe code can only keep the values that it makes from it.
- Safe code can run forever, use all memory and all of the stack, call `panic`, print what looks like your output, and fill the disk in a directory
  where it can write.
- While the program compiles, safe code can read any file as Slarp with `include-safe`. If the file has Slarp in it, the plugin can use the definitions
  in it.

## Which forms are refused

Safe code cannot use the forms in this table. It can use all others.

| Not in safe code | Because |
| --- | --- |
| `Pointer.get`, `Pointer.set!` | They follow a pointer without looking at bounds or lifetime |
| `Pointer.at`, `Pointer.add` | They make a pointer to anywhere, and any function that takes a pointer, such as `print`, follows it |
| `Array.unsafe-raw` | That pointer stays when the array is gone |
| `Array.append-raw` | It reads as many elements from a pointer as it is told |
| `Pointer.get-volatile`, `Pointer.set-volatile!`, `asm`, also outside a function | They reach a device or the processor itself: any instruction, any register |
| The [atomics](memory.md#atomics), such as `Pointer.add-seq!` | They follow a pointer too |
| `Pointer.call` | It runs whatever is at an address |
| `Shader.compute`, `Shader.vertex`, `Shader.fragment`, `on-gpu` | On the graphics processor nothing checks an address |
| `Pointer.of` | It gives a raw pointer |
| `Pointer.to` | That pointer stays when the value it points to is gone |
| `export` | It gives a function a name for the linker, which may be one that C or your code already calls |
| `(def x (static T n))` | Its value is a raw pointer to `n` elements, and nothing remembers `n` |
| `register`, and calling a C function | The compiler cannot check the type, and C can do anything |
| Naming a `static` of trusted code | Its value is a raw pointer too, to memory of your code |
| `alloc`, `dealloc`, `Raw.new`, `Raw.free`, `write-bytes`, `Pointer.null`, `cmd-get`, `cmd-more`, `pipe-fd` | Functions of the library that do not check what the caller says about memory |
| `read-file`, `run`, `env-get`, and [everything else that reaches the outside world](#what-it-can-call) | Safe code gets what it may use as a value |
| `cmd-reset` | It throws away the command that your code is putting together |
| `Pointer.ref`, `Pointer.take`, `Pointer.put!` | They follow a pointer, and a value could get two owners |
| `offer` | Only trusted code decides what safe code can call |
| `concurrent` | The compiler believes it. Safe code could say that something is fine on several threads when it is not |
| Defining `main`, `alloc` or `dealloc` | They belong to the program. An allocator that hands out the same memory twice breaks every guarantee |
| Defining `show` at the top level | It would replace the built-in [`show`](data-types.md#show) in your code too. In a module of its own it is fine |
| `include` | The file would become trusted code. `include-safe` is fine |
| `set!` of a global of trusted code | It may be the length that a check of yours relies on. Reading it is fine |
| Defining what trusted code defines, or anything in a module of trusted code or of the language, such as `Array` | It would change what your code does, or see what is private there |

These are allowed, although they may look unsafe:

| In safe code | Because |
| --- | --- |
| `Pointer.address` | A number. Nothing in safe code makes a pointer of it again |
| `Array.nth`, `Array.aset`, `Array.aset!`, `Array.push-back`, `Array.length`, `Array.part` | They check the index, and own what they hold or borrow it |
| [Vectors](vectors.md), also `load` and `store!` | These two check that all lanes are inside the array |
| `/` and `mod` | A division by 0 stops the program in all code. In safe code, dividing the smallest number of a signed type by -1 stops it too. In trusted code nothing checks for that |
| Other arithmetic, comparing, `cast`, the `bit-` operators | Numbers only. Every result is defined |
| `let`, `if`, `match`, `while`, `fn`, `set!`, `replace!` and the rest | [Ownership](ownership.md) is checked as everywhere |
| `the` | Says a type, and does not change one |
| `defn`, `def` of a number, `sig`, `deftype`, `defmodule`, `use`, `private`, `opaque`, `sealed` | In modules of its own |
| `implement drop` | Only for its own types, as for everyone. The drop function is safe code too, and runs wherever such a value is dropped, also in your code |
| `implement` of an operator, `(.x v)` | An operator only for its own types, as for everyone. `(+ a b)` calls a function then, which has to be one that [safe code can call](#what-it-can-call). `(.x v)` reads no field of a type that is private or opaque in another module |
| `show` | It gives the text of a value that safe code holds. A type that is private in a [sealed](modules.md#sealed) module shows as its name only |
| `defmacro`, `defndynamic` | They run in the compiler, and only make code |

## Macros

Safe code cannot use macros to get around the rules. For every name, the compiler knows who wrote it:

- Safe code can call a macro of trusted code. The template of that macro may use everything that trusted code can, even a `Pointer.get`,
  so the macro has to check its arguments. The exception is a function that reaches the outside world, which is refused there as well. Put
  that in a function, and [offer](#what-it-can-call) it.
- Code that safe code writes stays safe code, also as an argument of such a macro, or as a piece of a name
  in `Symbol.concat`. Code that a `defndynamic` of trusted code returns to a macro of safe code is safe code as well.
  A `set!` that safe code wrote cannot change a global of trusted code. That is also so if a macro puts the
  name after it, whether it is a macro of safe code or of trusted code.
- Trusted code cannot call a macro of safe code, because that macro would write code in trusted code. A trusted
  macro cannot call a macro that it gets as an argument either. Use a function for that.
