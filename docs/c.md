# C and raw memory

Slarp has no runtime. A program reaches the outside world through C functions that you
`register`. Here the compiler has to take your word for it: with a wrong type or a bad
pointer, your program can crash.

## Call a C function

```clojure
(register puts (Fn [(Ptr Byte)] Int32))
(register absolute (Fn [Int] Int) "labs")   ; other name in Slarp

(defn main []
  (do (puts "hello from C")
      (- (absolute -3) 3)))
```

```text
hello from C
```

| Slarp | C |
| --- | --- |
| `Int`, `Int64` | `long`, `int64_t` |
| `UInt64` | `size_t`, `uint64_t` |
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
  another [`write`](freestanding.md#a-whole-one). In a program with a libc, the libc may use it as well.
- The compiler believes what C passes. A `(Ref T)` has to point to a `T` that stays
  as long as the call, and nobody else may change it meanwhile.

You cannot link a `.slarp` file with C yet. [Make an object file](freestanding.md#another-machine) for
that. In a script, the only callers that are not Slarp are [assembler](#instructions) and the libraries of the system,
if they look the function up by name.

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
how the program was started: for a script it is its path, or a name that `lli` gave it.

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
| `(Pointer.at T n)` | A `(Ptr T)` to address `n`, whatever is there |
| `(def buf (static Byte 64))` | 64 zeroed bytes that are always there |

Nothing is checked: not the bounds, not whether the memory is still there. Managed
values cannot go through a pointer, because it owns nothing. Neither can values that
[hold a reference](ownership.md#hold-a-reference), because nobody would know what they borrow.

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

LLVM may leave out a read whose value it knows, or a write that is overwritten, and it may change their
order. For ordinary memory that makes no difference. For a register of a device it does: reading it twice
can give two answers, and every write does something.

| Form | Does |
| --- | --- |
| `(Pointer.get-volatile p i)` | A `Pointer.get` that always happens |
| `(Pointer.set-volatile! p i value)` | A `Pointer.set!` that always happens |

LLVM does not remove or merge these, and keeps them in order with each other. A number, a `Bool` or a pointer is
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
with `asm` in it only compiles there. The examples are for aarch64. More lines are one text, with `\n` between them.

After the text can come the operands, as [LLVM has them](https://llvm.org/docs/LangRef.html#inline-asm-constraint-string):
one string that says in which registers they go, and then the inputs. Every operand is an `Int`, and so is the
result.

```clojure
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

- Name every register that the text changes, because LLVM may have something in it. LLVM always assumes that memory
  and the flags change, so `(asm "")` is a barrier for LLVM alone.
- It is always executed, also if nobody uses the result.
- LLVM may copy a function into its callers. So number the labels in the text, as in `1:` and `b 1b`.
- `cast` a smaller number to `Int` first, and give a pointer as `(Pointer.address p)`.
- Leave the stack as it was, and do not jump out of the text. A call has to name [all registers that a function
  may change](../tests/freestanding.slarp).

`asm` is unsafe. The compiler checks the number of operands. LLVM finds mistakes in the text, but it names a line of the text and
not of your program, and it does not look for registers that you forgot to name.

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
- Such a program does not run as a script, only after `slarp com`: `lli` does not know the names in the text.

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

On a system without C, LLVM may still turn a loop into a call to `memset` or `strlen`. What else such a program
needs is in [Without an operating system](freestanding.md).

## Safe code

`(include-safe "plugin.slarp")` reads a file that you do not trust, together with everything that
file includes. Such code cannot use the unsafe forms on this page, and has no authority of its own over the
world outside the program: no files, no programs, no environment. It can compute, print on stdout and stderr, and
do what is allowed by the values that you give it:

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

[`examples/plugin.slarp`](../examples/plugin.slarp) gets a `Till`, and can only write through it.
[`examples/plugins.slarp`](../examples/plugins.slarp) is the whole program. The file that includes
decides what is safe code, never the file itself:

```clojure
(include-safe "tests/safe/raw.slarp")
```

```text
tests/safe/raw.slarp:2: error: not allowed in safe code: Pointer.get
```

What is not in this table is allowed. So anything unsafe that is added to the language has to be added here.

| Not in safe code | Because |
| --- | --- |
| `Pointer.get`, `Pointer.set!` | They follow a pointer without looking at bounds or lifetime |
| `Pointer.at`, `Pointer.add` | They make a pointer to anywhere, and any function that takes a pointer, such as `print`, follows it |
| `Array.unsafe-raw` | That pointer stays when the array is gone |
| `Pointer.get-volatile`, `Pointer.set-volatile!`, `asm`, also outside a function | They reach a device or the processor itself: any instruction, any register |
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

| In safe code | Because |
| --- | --- |
| `Pointer.address` | A number. Nothing in safe code makes a pointer of it again |
| `Array.nth`, `Array.aset`, `Array.aset!`, `Array.push-back`, `Array.length` | They check the index, and own what they hold |
| `/` and `mod` | In safe code they stop the program when they divide by 0, or the smallest number of a signed type by -1. Without that, LLVM could do anything at all, such as skip a check that comes later |
| Other arithmetic, comparing, `cast`, the `bit-` operators | Numbers only. Every result is defined |
| `let`, `if`, `match`, `while`, `fn`, `set!`, `replace!` and the rest | [Ownership](ownership.md) is checked as everywhere |
| `the` | Says a type, and does not change one |
| `defn`, `def` of a number, `sig`, `deftype`, `defmodule`, `use`, `private`, `opaque`, `sealed` | In modules of its own |
| `implement drop` | Only for a type of its own, as for everyone. That code is safe code too, and runs wherever such a value is dropped, also in your code |
| `show` | Text of what it holds. A type that is private in a [sealed](modules.md#sealed) module shows as its name only |
| `defmacro`, `defndynamic` | They run in the compiler, and only make code |

Macros do not get around this. For every name, it counts who wrote it:

- A macro of trusted code works in safe code, and brings along what it needs, even a `Pointer.get`.
  That macro has to check what it was given. Only what reaches the outside world is refused there as well: put
  that in a function, and [offer](#what-it-can-call) it.
- What safe code writes stays safe code, also as an argument of such a macro, or as a piece of a name
  in `Symbol.concat`. What a `defndynamic` of trusted code returns to a macro of safe code is safe code as well.
  A `set!` that safe code wrote cannot change a global of trusted code, also not if a macro puts the
  name after it, be it a macro of safe code or of trusted code.
- Trusted code cannot call a macro of safe code, because that macro would write code in trusted code. Nor can a trusted
  macro call a macro that it was given. Use a function for that.

### Give it something to work with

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

### What it can call

These are refused in safe code, however many calls lie in between, and also if a macro of yours writes the name:

- C functions, except `alloc` and `dealloc` behind an array.
- `asm`, `Pointer.get-volatile` and `Pointer.set-volatile!`.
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

Where the `include-safe` stands does not matter. The compiler reads all trusted code first, and a name in trusted code means what
trusted code defined, if it defined that name.

What stays up to you:

- Safe code can call every function of yours that does not reach the outside world, with any argument. If it changes something in
  your program that a plugin should not touch, make it `private` in a module.
- Safe code can do everything that the values you give it allow. With a `Files` for `/` or a `Programs` for any program, safe code protects
  nothing. The same goes for a directory with something in it that you will run later.
- A function of yours that takes a pointer and a length, or that divides by what it gets, has to check that itself.
  Or make it `private` in a module.
- Only a [sealed](modules.md#sealed) module keeps a value from being forged. Anyone can make a value of a type at the top level.
- A value that safe code holds can be copied with `@`, and then there are two. Give the type a
  [drop function](ownership.md#run-code-when-a-value-is-dropped) if there may only be one: such a type cannot be copied.
- You cannot take back what you gave: there is no way to revoke a `Files`. It ends when the last value does. If you lend it with `&`,
  safe code can only keep what it makes from it.
- Safe code can run forever, use all memory and all of the stack, call `panic`, print what looks like your output, and fill the disk in a directory
  where it can write.
- It can read any file as Slarp, with `include-safe`, while it compiles. If that is a file with Slarp in it, what
  it defines is then known to the plugin.
