# C

A Slarp program reaches the outside world through C functions that you
`register`. The compiler cannot check what you say about them: with a wrong type or a bad
pointer, your program can crash. To read and write through a pointer yourself, see [Raw memory and instructions](memory.md).

## Call a C function

```clojure
(register puts (Fn [(Ptr Byte)] Int32))
(register absolute (Fn [Int] Int) "llabs")  ; other name in Slarp

(defn main []
  (do (puts "hello from C")
      (- (absolute -3) 3)))
```

```text
hello from C
```

| Slarp | C |
| --- | --- |
| `Int`, `Int64` | `int64_t`, `long long`, and `long` everywhere but on Windows: there it is an `Int32`, and an `Int` for it is [an error](#on-windows) |
| `UInt64` | `uint64_t`, `size_t` |
| `Int32`, `UInt32` | `int`, `unsigned int` |
| `Int16`, `UInt16` | `int16_t`, `uint16_t` |
| `Int8`, `Byte` or `UInt8` | `int8_t`, `unsigned char` |
| `Float32`, `Float64` | `float`, `double` |
| `Bool` | `bool` |
| `(Ptr Byte)` | `char *`, `void *` |
| `(Ptr T)` | `T *` |
| `Unit` as result | `void` |

Integers narrower than 32 bits and `Bool` arrive as C expects them, also through a function
value. Structs and sums do not: C has its own rules for passing those by value, and Slarp
does not follow them. Give C a `(Ptr T)` instead. The compiler refuses a struct or sum with a
[drop function](ownership.md#run-code-when-a-value-is-dropped), because C would not drop it.

Pass an array as `(Array.unsafe-raw &xs)` and `(Array.length &xs)`. The pointer is valid
until `xs` is changed or freed. It does not end in a 0 byte, so it is not a C string.

A C function can also take and return references. As with
every call, Slarp assumes that the result [borrows](ownership.md#borrow) from each argument that contains
something of its type. But C could return a pointer to any byte of an argument, and the
compiler would not know. So if the result is a reference, the compiler refuses an argument that refers
to a type that does not contain the type of the result:

```clojure
(register byte-in (Fn [(Ref Int) Int Int] (Ref Byte)) "memchr")
```

```text
x.slarp:1: error: result of a C function cannot point into: (Ref Int)
```

Take or return a `(Ptr Byte)` instead. A raw pointer borrows nothing, so you have to keep the
memory alive yourself.

The linker only sees `main`, what you register and what you [export](#export-a-function). So you can call your own function
`write` or `malloc` without a clash with C.

## Export a function

`export` is the reverse of `register`: it lets C, assembler, or a program that loads yours call a Slarp function.

```clojure
(def ticks 0)

(sig tick (Fn [Int32] Unit))
(defn tick [n] (set! ticks (+ ticks (cast Int n))))
(export tick "timer_tick")                 ; void timer_tick(int)

(defmodule Timer
  (defn elapsed [] ticks)
  (export elapsed))                        ; long elapsed(void)
```

Without a string, the linker name is the name in Slarp, [without the module](modules.md#c-functions).
Slarp code still calls the function by its Slarp name. A function has one linker name, so you can export
it once.

- An exported function takes and returns what is in the table above, or a `(Ref T)`, which is a `const T *` for C. It cannot
  take or return an array, a struct, a sum or a closure: use a `(Ptr T)`. Small results are extended as C expects them.
- It has one type. If the compiler infers a [generic](functions.md#generic-functions) one, add a `sig`.
- You may export a function under the name of a registered C function, if both have the same type. Calls of the registered
  function then go to yours. This is how you give the library
  another [`write`](freestanding.md#a-whole-one). It only works for your program: the C library keeps calling its own.
- The compiler does not check what C passes. A `(Ref T)` has to point to a `T` that lives
  as long as the call, and nobody else may change it meanwhile.

### Make a shared library

`--library` makes a file that another program loads, such as a game engine, a plugin host, Python or a program in C. That program can call every
function that you export:

```sh
slarp com timer.slarp --library                                  # timer.so here, on Linux
slarp com timer.slarp --library --target windows-x64             # timer.dll
slarp com timer.slarp --library --target macos-universal -o build/timer.dylib
```

| Target | Makes | For |
| --- | --- | --- |
| `linux-x64`, `linux` | `.so` | Linux on an x86-64 and on a 64-bit ARM processor |
| `windows-x64` | `.dll` | Windows on an x86-64 |
| `macos`, `macos-x64` | `.dylib` | A Mac with Apple silicon, and one with an Intel processor |
| `macos-universal` | `.dylib` | Both kinds of Mac, in one file |

You can make each of them on any system, without another compiler, linker or SDK.

- A library needs no `main`. If the program has one, nobody calls it. A library that exports nothing is an error.
- Each process that loads the library has one copy of the globals. Nothing locks them, so let one thread at a time in. Or say
  [`(concurrent (entry f))`](concurrency.md#what-the-compiler-believes) of each function that any thread can call. Then the compiler refuses `f` if it uses a global that it changes, writes to
  what it got a reference to, or does anything else that two threads cannot do at once.
- `panic`, and an index outside an array, stop the whole program that loaded the library.
- The library uses the C library of the system, which the program that loads it has loaded already. So both use the same `malloc`,
  and C can `free` what you made with it. On Windows this is only true if the program uses `ucrtbase.dll` too,
  the C library that is part of Windows since version 10.
- Slarp signs a `.dylib`, which is enough for a Mac to load it. To give it to others, sign it again with `codesign` and your own certificate.

### Load a part when you need it

A part of a program can be a library that loads the first time that you call it. The compiler compiles it by itself, so a program can be
larger than what fits in the tables of the compiler. It also starts without a part that this computer does not have or cannot run.
[`modules/exec.slarp`](../modules/exec.slarp) does this on macOS, Linux and Windows. Write one list of the functions, as a macro in a file of its own:

```sh
$ cat counter-list.slarp
(defmacro counter-list [how] `(%how Counter "counter" (add [Int] Int) (total [] Int)))
$ cat counter.slarp
(include "std.slarp") (include "exec.slarp") (include "counter-list.slarp")
(defmodule Counter (def n 0) (defn add [k] (do (set! n (+ n k)) n)) (defn total [] n))
(counter-list Exec.provide)
$ cat main.slarp
(include "std.slarp") (include "exec.slarp") (include "counter-list.slarp")
(counter-list Exec.lazy)
(defn main [] (do (Counter.add 5) (print-int (Counter.total)) (println "") 0))
$ slarp com counter.slarp --library && slarp main.slarp
5
```

- `Exec.provide` exports the functions, and `Exec.lazy` defines functions with the same names that call those. `"counter"` is the name of the library
  without its ending.
- `(Exec.from! "lib/")` says in which folder the libraries are. Without it, that is the folder that the program works in.
- `(Counter.can-load)` loads the library now, and is `false` if that fails. A call of another function stops the program then.
- The types in the list are those of [the table above](#call-a-c-function), without references as a result. Slarp checks them against the functions in the library.
- The program refuses a library that was made from another list. It does not notice when a struct has changed that a pointer or reference points to: compile
  both again.
- The library has [its own globals](#make-a-shared-library), also of a module that both include.

### Use it from C

To link your functions into a C program, let Slarp print them as assembler, and give that to the C compiler:

```sh
slarp asm timer.slarp > timer.s
cc main.c timer.s -o main
```

The C program has the `main`, and brings the C library. `slarp asm` prints for the system that it runs on, in the syntax of GNU `as` and Clang. It does not take
[text outside a function](memory.md#outside-a-function), because that is assembler already: put it in a separate `.s` file.

## Functions behind a pointer

Some C functions call you back, such as `qsort`: they take the address of a function. Others give you the address of a function to
call, such as `dlsym`, or a game engine.

| Form | Does |
| --- | --- |
| `(Pointer.of f)` | The address at which C can call `f`, as a `(Ptr Byte)`. You have to [export](#export-a-function) `f` |
| `(Pointer.call (Fn [Int] Int) p 5)` | Calls the C function at address `p`, which has this type, with 5 |

```clojure
(include "std.slarp")
(register qsort (Fn [(Ptr Int) Int Int (Ptr Byte)] Unit))

(sig largest-first (Fn [(Ptr Int) (Ptr Int)] Int32))
(defn largest-first [a b] (cast Int32 (- (Pointer.get b 0) (Pointer.get a 0))))
(export largest-first)

(defn main []
  (let [xs [30 10 20] p (Pointer.of largest-first)]
    (do (qsort (Array.unsafe-raw &xs) 3 8 p)
        (println-show &xs)
        (let [first (Array.unsafe-raw &xs)]
          (println-show (Pointer.call (Fn [(Ptr Int) (Ptr Int)] Int32) p first (Pointer.add first 1))))
        0)))
```

```text
[30 20 10]
-10
```

- `Pointer.call` passes numbers, `Bool` and pointers, and the result can also be `Unit`. It takes no references, because the compiler could not know
  what the result borrows.
- Nothing checks that there is a function at `p`, or that it has this type.
- A closure has no address for C, because C cannot pass what it captured. Most C functions that call you back also take a pointer that they pass on to your function.
  Keep your data behind that pointer.

## Where C functions come from

Slarp has no linker. It looks up each function that you register, and only puts in the program what the program uses.

| System | Where a function is |
| --- | --- |
| macOS | In the C library of the system, `libSystem`. Every program on macOS uses it, as there is no other way to reach the system |
| Linux | In [`runtime/linux.slarp`](../runtime/linux.slarp), or [`linux-x64.slarp`](../runtime/linux-x64.slarp), which is written in Slarp and calls the kernel directly. It has what `std/` needs and little more. The program is one file, and needs no library |
| Linux, if the program registers a function that is not in that file | In the C library of the system, `libc.so.6` or `libm.so.6`. The whole program then uses that library, also for `malloc` and `write` |
| Linux, for a [shared library](#make-a-shared-library) | Always in the C library of the system |
| Windows | In its C library, `ucrtbase.dll`, or in one of twelve [other libraries](#on-windows). [`runtime/windows-calls.slarp`](../runtime/windows-calls.slarp) has the functions with another name there, such as `write` |
| [SlarpOS](os.md) | In [`runtime/slarpos.slarp`](../runtime/slarpos.slarp) |
| [WebAssembly](webassembly.md) | In [`runtime/wasm.slarp`](../runtime/wasm.slarp), or else it is an import, which the program that loads the module supplies |
| [No system](freestanding.md) | Nowhere: the program defines every function itself |

You can also define a function yourself and `export` it under the name that you register. If a function is in none
of these places, Slarp says so where it can. On macOS, and with the C library of Linux, only the system knows, and you get its message when the program starts.

### On Windows

A program for Windows has to name the library of each function. [`runtime/windows.names`](../runtime/windows.names) lists more than 9000 functions with their library, so
you register them like any other:

```sh
$ cat beep.slarp
(register beep (Fn [UInt32 UInt32] Int32) "Beep")               ; kernel32.dll
(register swap-bytes (Fn [UInt16] UInt16) "ntohs")              ; ws2_32.dll
(defn main [] (do (beep 440u32 200u32) (cast Int (swap-bytes 256u16))))
$ slarp com beep.slarp --target windows-x64
```

- The libraries are `ucrtbase`, `kernel32`, `user32`, `gdi32`, `ws2_32`, `advapi32`, `shell32`, `ole32`, `winmm`, `bcrypt`, `opengl32`, `comdlg32` and `ntdll`.
  If two libraries have a function with the same name, the first in this list counts. For any other library, use `dlopen` and `dlsym`, and call
  the function [by its address](#functions-behind-a-pointer). On Windows these two use `LoadLibraryA` and `GetProcAddress`. `dlerror` and `dlclose` work there too.
- `ucrtbase.dll` does not have the functions that C defines in its header files on Windows, such as `printf` and `snprintf`.
- A C `long` has 32 bits. If you registered it as an `Int`, the upper half would be undefined. So `(register c-abs (Fn [Int] Int) "labs")` is an error
  for Windows, and so is an `Int` for the `long` of any other function in the C library. For a program that should also work elsewhere, pick a
  function without a `long`, such as `llabs`.
- Text is UTF-8, also in the arguments, in the names of files, and in functions that end in `A`, such as `CreateFileA`. This needs Windows 10 of 2019
  or later. Functions that end in `W` want UTF-16.
- `fork` does not exist. [Running programs](library.md#running-programs) does not need it.
- A path can have `/` or `\` in it.

## C int

Register a C `int` as `Int32`. Convert it with `cast` when you need an `Int`.

```clojure
(include "std.slarp")
(register absolute (Fn [Int32] Int32) "abs")

(defn main []
  (do (print-int (cast Int (absolute -42i32))) (println "") 0))
```

```text
42
```

For `argc` and older registrations that receive a C `int` as `Int`, use
`Int.from-c-int` to discard the undefined upper half and extend the sign.

## Command line arguments

[`(Script.begin argc argv)`](scripts.md#begin-with-argc-and-argv) gives the arguments as Strings. Without it, give `main` the same parameters as in C. The first argument is at index 1. Index 0 depends on
how the program was started: for a script it is the path of the script.

```clojure
(include "std.slarp")

(sig main (Fn [Int (Ptr (Ptr Byte))] Int))
(defn main [argc argv]
  (let [count (Int.from-c-int argc) i 1]
    (do (while (< i count)
          (do (println (Pointer.get argv i)) (set! i (+ i 1))))
        (print-int (- count 1)) (println " arguments")
        0)))
```

```text
0 arguments
```

## Code that you do not trust

A file that you read with `include-safe` cannot use the unsafe forms on this page. [Safe code](safe-code.md) says what it can do, and how
to give it something to work with.
