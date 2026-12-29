# Safe code

`include-safe` runs code that you do not trust in your own program, such as a plugin that somebody else wrote. That code can
compute, print, and stop the program. It cannot reach memory that it was not given, and has no authority of its own over the world outside the
program: no files, no programs, no environment. What it may use, your code gives it as a value.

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

It prints `till: ten percent off`, which is the plugin that writes through the `Till`, and then the new price, `1125`.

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

Where the `include-safe` stands does not matter. The compiler reads all trusted code first, and a name in trusted code means what
trusted code defined, if it defined that name.

## Give it something to work with

| Safe code has to | Give it |
| --- | --- |
| Read or write files | A [`Files`](library.md#files), for one directory |
| Run programs | A [`Programs`](library.md#programs), with the commands that it may run |
| Know the time, a variable of the environment or what is on stdin | The text or the number, which your code reads |
| Decide when that is read, or do one other thing | A closure |
| Use something of your own, such as the `Till` above | A value of a type that is private in a [sealed](modules.md#sealed) module |
| Call a function of yours that reaches the outside world | [An `offer`](#what-it-can-call) of that function |

The library has two values that stand for a part of the outside world: a `Files`, for one directory, and a `Programs`, for
starting programs. They come with `(include "system.slarp")`. Your code makes them, and safe code gets them as arguments.
This is a whole plugin, as somebody else might write it. In a file of its own it does not need the two includes:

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

[`examples/summary.slarp`](../examples/summary.slarp) is about the same.

Both types are private in a [sealed](modules.md#sealed) module, so safe code cannot make a value of them. `Files.open` and
`Programs.any`, which make one from nothing, are refused there. From one that it has, safe code can make another that allows less, never
one that allows more. [Library](library.md#files-and-programs-for-safe-code) lists all that they do, and exactly where they
end.

There is no such type for the clock, the environment and stdin. Safe code can only learn something from those, so read them yourself and
pass on the text or the number. If the plugin should decide when to read, give it a function. A closure is a permission too:
`(Plugin.play (fn [] (roll-dice)))`.

## What it can call

These are refused in safe code, however many calls lie in between, and also if a macro of yours writes the name:

- C functions, except `alloc` and `dealloc` behind an array.
- `asm`, `Pointer.call`, `Pointer.get-volatile` and `Pointer.set-volatile!`.
- Making a value of a type that is private in a [sealed](modules.md#sealed) module: with `init`, a variant, or a
  setter such as `set-level`, which makes one out of another.
- Whatever calls one of these, and whatever calls that. A type counts as calling its
  [drop function](ownership.md#run-code-when-a-value-is-dropped).

So nobody has to keep a list of what is dangerous. A function of yours that opens a file is refused without any work
from you, and so is a new one in the library:

```clojure
(include-safe "tests/safe/reader.slarp")
(include "std.slarp")
(defn settings [] (read-file "settings.txt"))
(defn main [] 0)
```

```text
tests/safe/reader.slarp:2: error: not allowed in safe code: settings
```

To let safe code call it, say so: `(offer settings)`, next to the function, in its module or at the top level. An offer
ends the search: a function that only calls `settings` is then fine too. Safe code itself cannot offer anything. A stranger can call an
offered function with any argument, so check for that. A C function stays refused by its own name, offered or not: call it in a
function that checks what it gets.

Printing is the exception. Safe code can do that without being given anything: `print`, `eprint`,
`print-int`, `print-uint`, `print-float` and `String.print`, and what only calls those, such as `println`. So can it stop the program, with `panic` or
`assert`. If your program defines its own function with one of these names, safe code can call that too.

## What stays up to you

- Safe code can call every function of yours that does not reach the outside world, with any argument. If it changes something in
  your program that a plugin should not touch, make it `private` in a module.
- Safe code can do everything that the values you give it allow. With a `Files` for `/` or a `Programs` for any program, safe code protects
  nothing. The same goes for a directory with something in it that you will run later.
- A function of yours that takes a pointer and a length has to check that itself.
  Or make it `private` in a module.
- Only a [sealed](modules.md#sealed) module keeps a value from being forged. Anyone can make a value of a type at the top level.
- A value that safe code holds can be copied with `@`, and then there are two. Give the type a
  [drop function](ownership.md#run-code-when-a-value-is-dropped) if there may only be one: such a type cannot be copied.
- You cannot take back what you gave: there is no way to revoke a `Files`. It ends when the last value does. If you lend it with `&`,
  safe code can only keep what it makes from it.
- Safe code can run forever, use all memory and all of the stack, call `panic`, print what looks like your output, and fill the disk in a directory
  where it can write.
- Safe code can read any file as Slarp, with `include-safe`, while it compiles. If that is a file with Slarp in it, what
  it defines is then known to the plugin.

## Which forms are refused

Safe code cannot use what is in this table. It can use all else.

| Not in safe code | Because |
| --- | --- |
| `Pointer.get`, `Pointer.set!` | They follow a pointer without looking at bounds or lifetime |
| `Pointer.at`, `Pointer.add` | They make a pointer to anywhere, and any function that takes a pointer, such as `print`, follows it |
| `Array.unsafe-raw` | That pointer stays when the array is gone |
| `Array.append-raw` | It reads as many elements from a pointer as it is told |
| `Pointer.get-volatile`, `Pointer.set-volatile!`, `asm`, also outside a function | They reach a device or the processor itself: any instruction, any register |
| `Pointer.call` | It runs whatever is at an address |
| `Pointer.of` | It gives a raw pointer |
| `Pointer.to` | That pointer stays when what it points to is gone |
| `export` | It gives a function a name for the linker, which may be one that C or your code already calls |
| `(def x (static T n))` | Its value is a raw pointer to `n` elements, and nothing remembers `n` |
| `register`, and calling a C function | The compiler takes your word for the type, and C can do anything |
| Naming a `static` of trusted code | Its value is a raw pointer too, to memory of your code |
| `alloc`, `dealloc`, `write-bytes`, `Pointer.null`, `cmd-get`, `cmd-more`, `pipe-fd` | Functions of the library that believe what they are told about memory |
| `read-file`, `run`, `env-get`, and [everything else that reaches the outside world](#what-it-can-call) | Safe code gets what it may use as a value |
| `cmd-reset` | It throws away the command that your code is putting together |
| `offer` | Only trusted code decides what safe code can call |
| Defining `main`, `alloc` or `dealloc` | They are the program's. An allocator that hands out the same memory twice breaks all of it |
| Defining `show` at the top level | It would take the place of the built-in [`show`](data-types.md#show) in your code too. In a module of its own it is fine |
| `include` | It would be trusted. `include-safe` is fine |
| `set!` of a global of trusted code | It may be the length that a check of yours relies on. Reading it is fine |
| Defining what trusted code defines, or anything in a module of trusted code or of the language, such as `Array` | It would change what your code does, or see what is private there |

These are allowed, although they may look unsafe:

| In safe code | Because |
| --- | --- |
| `Pointer.address` | A number. Nothing in safe code makes a pointer of it again |
| `Array.nth`, `Array.aset`, `Array.aset!`, `Array.push-back`, `Array.length` | They check the index, and own what they hold |
| [Vectors](vectors.md), also `load` and `store!` | These two check that all lanes are inside the array |
| `/` and `mod` | A division by 0 stops the program in all code. In safe code that of the smallest number of a signed type by -1 does so too. In trusted code nothing looks at that |
| Other arithmetic, comparing, `cast`, the `bit-` operators | Numbers only. Every result is defined |
| `let`, `if`, `match`, `while`, `fn`, `set!`, `replace!` and the rest | [Ownership](ownership.md) is checked as everywhere |
| `the` | Says a type, and does not change one |
| `defn`, `def` of a number, `sig`, `deftype`, `defmodule`, `use`, `private`, `opaque`, `sealed` | In modules of its own |
| `implement drop` | Only for a type of its own, as for everyone. That code is safe code too, and runs wherever such a value is dropped, also in your code |
| `show` | Text of what it holds. A type that is private in a [sealed](modules.md#sealed) module shows as its name only |
| `defmacro`, `defndynamic` | They run in the compiler, and only make code |

## Macros

Macros do not get around the rules. For every name, it counts who wrote it:

- A macro of trusted code works in safe code, and brings along what it needs, even a `Pointer.get`.
  That macro has to check what it was given. Only what reaches the outside world is refused there as well: put
  that in a function, and [offer](#what-it-can-call) it.
- What safe code writes stays safe code, also as an argument of such a macro, or as a piece of a name
  in `Symbol.concat`. What a `defndynamic` of trusted code returns to a macro of safe code is safe code as well.
  A `set!` that safe code wrote cannot change a global of trusted code, also not if a macro puts the
  name after it, be it a macro of safe code or of trusted code.
- Trusted code cannot call a macro of safe code, because that macro would write code in trusted code. Nor can a trusted
  macro call a macro that it was given. Use a function for that.
