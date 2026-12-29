# C and raw memory

Slarp has no runtime. A program reaches the outside world through C functions that you
`register`. Here the compiler has to take your word for it: with a wrong type or a bad
pointer, your program can crash.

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
| `Int`, `Int64` | `int64_t`, `long long`, and `long` everywhere but on Windows: there it is an `Int32`, and [Slarp says so](#on-windows) |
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
value. Structs and sums do not: C has its own rules for passing those by value, which Slarp
does not follow, so give C a `(Ptr T)` instead. The compiler refuses one with a
[drop function](ownership.md#run-code-when-a-value-is-dropped): C would not drop it.

Pass an array as `(Array.unsafe-raw &xs)` and `(Array.length &xs)`. The pointer is valid
until `xs` is changed or freed. It does not end in a 0 byte, so it is not a C string.

A C function can also take and return references. Slarp then assumes what it assumes of
every call: the result [borrows](ownership.md#borrow) from each argument that has
something of its type in it. But C could return a pointer to any byte of an argument, and the
compiler would not know. So if the result is a reference, the compiler refuses an argument that refers
to a type without such a value in it:

```clojure
(register byte-in (Fn [(Ref Int) Int Int] (Ref Byte)) "memchr")
```

```text
x.slarp:1: error: result of a C function cannot point into: (Ref Int)
```

Take or return a `(Ptr Byte)` instead. A raw pointer borrows nothing, so keeping the
memory alive is then up to you.

The linker only sees `main`, what you register and what you [export](#export-a-function). So you can call your own function
`write` or `malloc` without a clash with C.

## Export a function

`export` is the reverse of `register`: it lets something that is not Slarp call the function. That can
be C, assembler, or a program that loads yours.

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
- It has one type. If it would be [generic](functions.md#generic-functions), give it a `sig`.
- You may export a function under the name of a C function that is registered, if both have the same type. Then the program has its
  own version, and what calls the registered one gets that. This is how you give the library
  another [`write`](freestanding.md#a-whole-one). Only your program calls that one: the C library keeps its own.
- The compiler believes what C passes. A `(Ref T)` has to point to a `T` that stays
  as long as the call, and nobody else may change it meanwhile.

### Make a shared library

`--library` makes a file that another program loads, with everything in it that the program exports. A game engine, a plugin host,
Python or C can call those functions then:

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

Any system can make all of them: it takes no other compiler, linker or SDK.

- There is no `main`. If the program has one, nobody calls it. A library that exports nothing is an error.
- The globals are there once for each process that loads the library. Nothing locks them, so let one thread at a time in, or keep what a
  caller needs behind a pointer that it passes.
- `panic`, and an index outside an array, stop the whole program that loaded the library.
- What the library needs from C comes from the C library of the system, which the program that loads it has already. So `malloc` is
  the same one, and C can `free` what you made with it. On Windows that is only so if the program uses `ucrtbase.dll` too. That is
  the C library that Windows has itself since version 10.
- A `.dylib` has its own signature, which is enough for a Mac to load it. To give it to others, sign it again with `codesign` and your own certificate.

### Use it from C

To put the functions in the program itself, let Slarp print assembler, and give that to the C compiler:

```sh
slarp asm timer.slarp > timer.s
cc main.c timer.s -o main
```

The C program has `main` then, and it brings the C library along. `slarp asm` prints for the system that it runs on, and for GNU `as` or Clang. It does not take
[text outside a function](#outside-a-function), because that is assembler already: put that in a file of its own.

## Functions behind a pointer

Some C functions want to call you back, such as `qsort`. They take the address of a function. And some give you the address of a function that you can
call: a game engine does that, and so does `dlsym`.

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

- `Pointer.call` passes numbers, `Bool` and pointers, and the result can also be `Unit`. It takes no references: nobody would know what the result borrows.
- Nothing checks that there is a function at `p`, or that it has this type.
- A closure has no address for C, because C cannot pass what it captured. Most C functions that call you back also pass on a pointer of your own.
  Keep your data behind that.

## Where C functions come from

There is no linker. Slarp looks for each function that you register, and only puts in the program what it uses.

| System | Where a function is |
| --- | --- |
| macOS | In the C library of the system, `libSystem`. macOS has no other way to reach the system, and every program there uses it |
| Linux | In [`runtime/linux.slarp`](../runtime/linux.slarp), or [`linux-x64.slarp`](../runtime/linux-x64.slarp), which is written in Slarp and calls the kernel itself. It has what `std/` needs and little more. The program is then one file, and needs no library |
| Linux, with a function that is not in there | In the C library of the system, `libc.so.6` or `libm.so.6`. The whole program uses that library then, also for `malloc` and `write` |
| Linux, for a [shared library](#make-a-shared-library) | Always in the C library of the system |
| Windows | In its C library, `ucrtbase.dll`. [`runtime/windows-calls.slarp`](../runtime/windows-calls.slarp) has what goes by another name there, such as `write`. Or in one of twelve [other libraries](#on-windows) |
| [SlarpOS](os.md) | In [`runtime/slarpos.slarp`](../runtime/slarpos.slarp) |
| [WebAssembly](webassembly.md) | In [`runtime/wasm.slarp`](../runtime/wasm.slarp), or else it is an import: who loads the module gives it |
| [No system](freestanding.md) | Nowhere: the program defines all of it |

You can define a function yourself and `export` it under the name that you register. Then nothing has to be found. If a function is in none
of these places, Slarp says so where it can. On macOS and for the C library of Linux, only the system knows, and it says so when the program starts.

### On Windows

A program for Windows has to say in which library each function is. [`runtime/windows.names`](../runtime/windows.names) knows that for more than 9000 of them, so
you register them as any other:

```sh
$ cat beep.slarp
(register beep (Fn [UInt32 UInt32] Int32) "Beep")               ; kernel32.dll
(register swap-bytes (Fn [UInt16] UInt16) "ntohs")              ; ws2_32.dll
(defn main [] (do (beep 440u32 200u32) (cast Int (swap-bytes 256u16))))
$ slarp com beep.slarp --target windows-x64
```

- The libraries are `ucrtbase`, `kernel32`, `user32`, `gdi32`, `ws2_32`, `advapi32`, `shell32`, `ole32`, `winmm`, `bcrypt`, `opengl32`, `comdlg32` and `ntdll`.
  If two have the same name, the first of these counts. For any other library, use `dlopen` and `dlsym`, and call
  what you get [by its address](#functions-behind-a-pointer). They are `LoadLibraryA` and `GetProcAddress` there, with `dlerror` and `dlclose` to go with them.
- The C library there does not have what its header files make themselves. The best known are `printf`, `snprintf` and the like.
- A C `long` has 32 bits. With an `Int` for it, the upper half would be whatever was left there. So `(register c-abs (Fn [Int] Int) "labs")` is an error
  for Windows, and so is every other function of the C library with a `long`. If the program should also work elsewhere, use one that does not have it, such as `llabs`.
- Text is UTF-8, also in the arguments, in the names of files, and in functions that end in `A`, such as `CreateFileA`. That is so since Windows 10 of 2019. Those that end in `W` want
  UTF-16.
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

Give `main` the parameters that C has. The first argument is at 1. What is at 0 depends on
how the program was started: for a script it is its path.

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

## Raw memory

| Form | Does |
| --- | --- |
| `(Pointer.get p i)` | Reads element `i` |
| `(Pointer.set! p i value)` | Writes it |
| `(Pointer.add p i)` | Points `i` elements further |
| `(Pointer.address p)` | The address it holds, as an `Int` |
| `(Pointer.to &x)` | A `(Ptr T)` to what a `(Ref T)` refers to |
| `(Pointer.at T n)` | A `(Ptr T)` to address `n`, whatever is there |
| `(def buf (static Byte 64))` | 64 zeroed bytes that are always there |

Nothing is checked: not the bounds, not whether the memory is still there. Managed
values cannot go through a pointer, because it owns nothing. Neither can values that
[hold a reference](ownership.md#hold-a-reference), because nobody would know what they borrow.

With `Pointer.to`, C can read a struct of yours, or write in it. Pass the pointer on right away: nothing keeps `x` where
it is once the reference is gone. The elements of an array are at `(Array.unsafe-raw &xs)`.

The other way around, `(Array.append-raw xs p n)` takes an array and gives it back with copies of the `n` elements at `p` behind it, in one step. With `[]` as `xs`
you get an array of what C gave you.

```clojure
(include "std.slarp")
(register c-frexp (Fn [Float64 (Ptr Int32)] Float64) "frexp")

(defn main []
  (let [power 0i32 part (c-frexp 48.0 (Pointer.to &power))]
    (do (println-show &part) (println-show &power) 0)))
```

```text
0.75
6
```

Slarp itself has no null. C does: `getenv` returns it for a variable that is not set.
The [library](library.md#pointers) asks with `Pointer.null?`, makes one with `Pointer.null`
and compares two pointers with `Pointer.eq`. All three are `Pointer.address` and `Pointer.at`
underneath. Pointers do not compare with `=`: two texts that read the same are rarely at the same address.

With an address you can look at the same memory as another type, or at memory that nobody
gave you: the registers of a device, which have a fixed address.

```clojure
(include "std.slarp")
(register c-getenv (Fn [(Ptr Byte)] (Ptr Byte)) "getenv")

(def cells (static UInt16 2))

(defn main []
  (let [bytes (Pointer.at Byte (Pointer.address cells))]   ; the same memory, byte by byte
    (do (Pointer.set! cells 1 (cast UInt16 0x1234))
        (print-int (cast Int (Pointer.get bytes 2))) (print " ")  ; 0x34: the low byte is first
        (print-int (- (Pointer.address (Pointer.add cells 1)) (Pointer.address cells)))
        (println (if (Pointer.null? (c-getenv "NOT_SET_ANYWHERE")) " and no such variable" ""))
        0)))
```

```text
52 2 and no such variable
```

### Volatile

The compiler may leave out a read whose value it knows, or a write that is overwritten, and it may change their
order. For ordinary memory that makes no difference. For a register of a device it does: reading it twice
can give two answers, and every write does something.

| Form | Does |
| --- | --- |
| `(Pointer.get-volatile p i)` | A `Pointer.get` that always happens |
| `(Pointer.set-volatile! p i value)` | A `Pointer.set!` that always happens |

The compiler does not remove or merge these, and keeps them in order with each other. A number, a `Bool` or a pointer is
one access of exactly its width, so use a `(Ptr UInt32)` for a 32-bit register. A struct is more than one,
in no order you can count on. The address has to be a multiple of the size.

```clojure
(include "std.slarp")

(def device (static UInt32 2))             ; for a real one, (Pointer.at UInt32 0x09000000)

(defn main []
  (do (Pointer.set-volatile! device 1 1u32)
      (Pointer.set-volatile! device 1 2u32) ; both are written
      (print-int (cast Int (Pointer.get-volatile device 1)))
      (println "")
      0))
```

```text
2
```

Other reads and writes can still move past them, and the processor has an order of its own. A barrier, such as
`(asm "dsb sy")`, stops both.

## Instructions

`(asm "nop")` executes the text as instructions, and gives `()`. The text is assembler for one processor: a program
with `asm` in it only works there. Slarp has an assembler for aarch64, and one for [x86-64](#on-an-x86-64). More lines are one text, with `\n` between them.

After the text can come the operands:
one string that says in which registers they go, and then the inputs. Every operand is an `Int`, and so is the
result.

```clojure
; on aarch64
(include "std.slarp")

(defn clock [] (asm "isb\n\tmrs $0, cntvct_el0" "=r"))  ; one output

(defn main []
  (let [start (clock)]
    (do (asm "dmb ish")                                ; no operands
        (print-int (asm "add $0, $1, $2, lsl #4" "=r,r,r" 2 5)) ; and two inputs
        (println (if (>= (clock) start) " later" " earlier"))
        0)))
```

```text
82 later
```

| In the string, with commas and no spaces | Means |
| --- | --- |
| `=r` | The result, in any register. Only one, and first. Without it `asm` gives `()` |
| `=&r` | The same, but never the register of an input. For text that writes the result before it has read all inputs |
| `r` | An input, in any register |
| `={x0}` `{x0}` | In this register |
| `0` | An input in the register of operand 0 |
| `~{x9}` | Not an operand: it says that the text changes this register. It comes after the others |

In the text `$0` is the first operand, with the result in front if there is one, and `$1` the next.
`${0:w}` is the lower half of it, `w0` instead of `x0`. A `$` itself is `$$`.

- Name every register that the text changes, because the compiler may have something in it. It always assumes that memory
  and the flags change, so `(asm "")` is a barrier for the compiler alone.
- It is always executed, also if nobody uses the result.
- The compiler may copy a function into its callers. So number the labels in the text, as in `1:` and `b 1b`.
- `cast` a smaller number to `Int` first, and give a pointer as `(Pointer.address p)`.
- Leave the stack as it was, and do not jump out of the text. A call has to name [all registers that a function
  may change](../tests/freestanding.slarp).

`asm` is unsafe. The compiler checks the number of operands. The assembler finds mistakes in the text, but it shows the line of the text and
not where that is in your program, and it does not look for registers that you forgot to name.

The assembler knows the ordinary instructions for numbers, memory and jumps, and those for the system: `mrs`, `msr`, `eret`, `wfi`, barriers, and what
cleans caches and page tables. It knows none for floats or vectors. Give any other as a number: `.inst 0x1e602828`.

### On an x86-64

The text is written as in the manuals of Intel and AMD: what changes comes first, and an address is between `[` and `]`.

```clojure
; on x86-64
(include "std.slarp")

(defn clock [] (asm "lfence\n\trdtsc\n\tshl rdx, 32\n\tor rax, rdx" "={rax},~{rdx}"))

(defn main []
  (let [start (clock)]
    (do (asm "mfence")
        (print-int (asm "mov $0, $2\n\tshl $0, 4\n\tadd $0, $1" "=&r,r,r" 2 5))
        (println (if (>= (clock) start) " later" " earlier"))
        0)))
```

```text
82 later
```

- The registers in the string are `{rax}`, `{rcx}` and so on to `{r15}`, and `~{xmm0}` for one that changes. `${0:k}` is the lower half of
  operand 0, `${0:w}` the lowest 16 bits, and `${0:b}` the lowest 8.
- `rsp` is a multiple of 16 where the text starts, so it can call a function. On Windows, a function that you call wants 32 bytes of its own on the stack
  below that.
- The assembler knows the ordinary instructions for numbers, memory and jumps, and `syscall`, `cpuid`, `rdtsc` and the fences. Write any other as
  bytes: `.byte 0x0F, 0x01, 0xD0`.
- An address needs its size if no register tells: `mov dword ptr [rdi], 5`. A name is at `[rip + name]`.

### Outside a function

At the top level, the text of `(asm "text")` comes before all code of the program. There is no function around it, so nothing is
saved or returned, and there are no operands. Use it for what cannot be a function: the first instruction of a kernel, a table that the processor
reads, or data in a section of your choice.

```clojure
(asm "
    .section .text.boot
    .globl _start
_start:
    adrp x0, stack_top
    add  x0, x0, :lo12:stack_top
    mov  sp, x0
    b    kernel_main

    .bss
    .balign 16
    .skip 65536
stack_top:
")

(sig kernel-main (Fn [] Unit))
(defn kernel-main [] (while true (asm "wfi")))
(export kernel-main "kernel_main")
```

- `export` and `register` connect it to Slarp: the text can call what you export, and you can `register` what it defines with `.globl`.
- You can have more than one, also in a module. They keep the order of the program.
- The sections are `.text`, `.rodata`, `.data` and `.bss`, and `.text.boot`, which comes first in the program.
- Besides those, the directives are `.byte`, `.hword`, `.long`, `.quad`, `.word`, which is 4 bytes on aarch64 and 2 on an x86-64, `.ascii`, `.asciz`, `.skip`, `.balign`, `.p2align`, `.rept` with `.endr`,
  `.inst`, and `.incbin` for a file in `.rodata`.
- In `.text`, `.quad` also takes a name, for the address of that. That is for aarch64, and not for macOS or for a [shared library](#make-a-shared-library), because those can start
  anywhere. `ldr x0, place` loads the 8 bytes at the label `place`.
- `.globl`, `.type` and `.size` change nothing: every name can be found. There are no macros and no conditions, because Slarp has those.

## Your own allocator

Arrays and closures get memory from two functions with these types. Define or register
them, or include `std.slarp`, which uses `malloc` and `free`. A program that needs neither
arrays nor capturing closures does not need them.

- `alloc`, a `(Fn [Int] (Ptr Byte))`. Aligned to 8 bytes. A null pointer means out of memory,
  which stops the program.
- `dealloc`, a `(Fn [(Ptr Byte)] Unit)`. It only gets pointers that `alloc` gave, each of them once.

This one hands out memory and never takes it back:

```clojure
(include "core.slarp")                     ; the library without malloc

(def heap (static Byte 65536))
(def used 0)

(defn alloc [size]
  (let [block (Pointer.add heap used)]
    (do (assert (<= (+ used size) 65528) "out of memory")
        (set! used (* 8 (/ (+ (+ used size) 7) 8)))
        block)))

(sig dealloc (Fn [(Ptr Byte)] Unit))
(defn dealloc [p] ())

(defn main []
  (do (Array.range 0 100)
      (print-int used) (println " bytes used")
      0))
```

```text
2016 bytes used
```

That is 4, 8, 16, 32, 64 and 128 elements of 8 bytes: an array doubles when it is full.

What a program needs on a system without C is in [Without an operating system](freestanding.md).

## Code that you do not trust

A file that you read with `include-safe` cannot use the unsafe forms on this page. [Safe code](safe-code.md) says what it can do, and how
to give it something to work with.
