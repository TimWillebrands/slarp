# Raw memory and instructions

Read and write memory by its address, execute instructions that Slarp has no word for, and replace the allocator. You need this for a driver, a
kernel, or data that [C](c.md) hands you. The compiler cannot check it: with a bad pointer, your program can crash.
[Safe code](safe-code.md) cannot use any of this.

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

Nothing checks the bounds, or whether the memory is still there. You cannot read or write managed
values through a pointer, because a pointer owns nothing. The same goes for values that
[hold a reference](ownership.md#hold-a-reference), because the compiler would not know what they borrow.

With `Pointer.to`, C can read or write a struct of yours. Pass the pointer on right away: nothing keeps `x` where
it is once the reference is gone. The elements of an array are at `(Array.unsafe-raw &xs)`.

To go from C to an array, use `(Array.append-raw xs p n)`. It takes the array `xs`, copies the `n` elements at `p` behind its own, all at once, and
gives the array back. With `[]` as `xs` you get an array with only the elements from C.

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

Slarp has no literal for null, but C functions return it: `getenv` does for a variable that is not set.
In the [library](library.md#pointers), `Pointer.null?` checks for null, `Pointer.null` makes one,
and `Pointer.eq` compares two pointers. All three use `Pointer.address` and `Pointer.at`.
You cannot compare pointers with `=`, because two equal texts are rarely at the same address.

With `Pointer.at` you can look at the same memory as another type, or at a fixed address, such as that of the registers of a device.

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

### A value behind a pointer

`Pointer.get` and `Pointer.set!` are for plain data. A value with an owner, such as an array, can be behind a pointer too. The memory does not own
it: nothing drops it, and nothing stops you from taking it out twice. These forms move it in and out:

| Form | Does |
| --- | --- |
| `(Pointer.put! p i x)` | Moves `x` to element `i`. What was there is not dropped |
| `(Pointer.take p i)` | Moves element `i` out. Nothing is there from then on, although its bytes stay |
| `(Pointer.ref p)` | A `(Ref T)` to what is there. It has to stay there as long as you use the reference: the compiler cannot check that. A function cannot give such a reference if its type [hides where it points](errors.md#threads-and-lanes) |
| `(Array.part &xs from n)` | A `(Ref (Array T))` to `n` elements of an array, without a copy. The compiler checks this one: it is a borrow of `xs`, and a range outside the array stops the program |

```clojure
(include "std.slarp")

(def place (static Int 3)) ; room for one array, which is a pointer and two numbers

(defn main []
  (let [p (the (Ptr (Array Int)) (Pointer.at (Array Int) (Pointer.address place)))]
    (do (Pointer.put! p 0 [1 2 3 4])
        (println-show &(Array.length (Pointer.ref p)))
        (let [xs (Pointer.take p 0) middle (Array.part &xs 1 2)] ; xs owns it again, and is dropped here
          (do (Array.aset! middle 0 20)
              (println-show &xs)))
        0)))
```

```text
4
[1 20 3 4]
```

### Volatile

The compiler may leave out a read whose value it knows, or a write that is overwritten, and it may change their
order. Ordinary memory gives the same result either way. A register of a device does not: reading it twice
can give two answers, and every write does something.

| Form | Does |
| --- | --- |
| `(Pointer.get-volatile p i)` | A `Pointer.get` that always happens |
| `(Pointer.set-volatile! p i value)` | A `Pointer.set!` that always happens |

The compiler does not remove or merge these, and keeps them in order with each other. A number, a `Bool` or a pointer is
one access of exactly its width, so use a `(Ptr UInt32)` for a 32-bit register. A struct takes more than one access,
in no fixed order. The address has to be a multiple of the size.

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

The compiler can still move other reads and writes past them, and the processor can change the order too. A barrier, such as
`(asm "dsb sy")`, stops both.

### Atomics

What two threads or two cores do with the same number needs an atomic. No other core sees half of one, or gets
in between its read and its write. The name says in which order others see it, together with the reads and writes around it.

| Form | Does |
| --- | --- |
| `(Pointer.load-seq p)` | Reads the number |
| `(Pointer.store-seq! p x)` | Writes it, and gives `()` |
| `(Pointer.swap-seq! p x)` | Writes `x`, and gives what was there |
| `(Pointer.add-seq! p x)` | Adds `x`, and gives what was there before |
| `(Pointer.and-seq! p x)` `or-seq!` `xor-seq!` | The same with [bits](syntax.md) |
| `(Pointer.compare-swap-seq! p old new)` | Writes `new` if `old` is there, and gives what was there: `old` if it worked |
| `(Pointer.fence-seq)` | Reads and writes nothing, and only puts what is around it in order |

Instead of `seq` each can have one of these orders, if it is about something that the form does:

| Order | Promises |
| --- | --- |
| `relaxed` | Only that the number itself is right. For a counter that nobody waits for |
| `acquire` | What comes after it, happens after it. For a read that says that something is ready |
| `release` | What comes before it, happened before it. For the write that says so |
| `acq-rel` | Both, for a form that reads and writes |
| `seq` | Also that all threads see all of these in one and the same order |

A load has no `release` or `acq-rel`, a store no `acquire` or `acq-rel`, and a fence no `relaxed`.
The number is an `Int`, `UInt64`, `Int32` or `UInt32`, at an address that is a multiple of its size. A processor gives no such promise for others.

```clojure
(include "std.slarp")

(def count (static Int 1))
(def ready (static UInt32 1))

(defn main []
  (do (Pointer.add-relaxed! count 41)
      (Pointer.store-release! ready 1u32)          ; who sees this 1 with an acquire, sees the 41 too
      (when (= (Pointer.load-acquire ready) 1u32)
        (println-show &(+ (Pointer.add-relaxed! count 1) 1)))
      0))
```

```text
42
```

They work on every processor that Slarp knows. On WebAssembly, that has one thread, they are ordinary reads and writes.

These forms are for someone who makes a lock or a queue. A program can use [`AtomicInt`](concurrency.md#atomics), which owns its number, and which the compiler lets
[lanes and threads](concurrency.md) share. It does not know what a program does with an address. So a lane can only use an atomic on memory that others have too in a function or
a `static` that says that [this is fine](concurrency.md#what-the-compiler-believes): `(concurrent count)`.

## Instructions

`(asm "nop")` executes the text as instructions, and gives `()`. The text is assembler for one processor: a program
with `asm` in it only works there. Slarp has an assembler for aarch64, and one for [x86-64](#on-an-x86-64). More lines are one text, with `\n` between them.

After the text you can give operands:
first a string that says in which registers they go, and then the inputs. Every operand is an `Int`, and so is the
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
| `=&r` | The same, but never the register of an input. Use it if the text writes the result before it has read all inputs |
| `r` | An input, in any register |
| `={x0}` `{x0}` | In this register |
| `0` | An input in the register of operand 0 |
| `~{x9}` | Not an operand, but a register that the text changes. It comes after the operands |

In the text `$0` is the first operand, with the result in front if there is one, and `$1` the next.
`${0:w}` is the lower half of it, `w0` instead of `x0`. A `$` itself is `$$`.

- Name every register that the text changes, because the compiler may keep a value in it. The compiler always assumes that memory
  and the flags change, so `(asm "")` is a barrier for the compiler, but not for the processor.
- The program always executes the text, also if nobody uses the result.
- The compiler may copy a function into its callers. So use numbers as labels in the text, as in `1:` and `b 1b`.
- `cast` a smaller number to `Int` first, and give a pointer as `(Pointer.address p)`.
- Leave the stack as it was, and do not jump out of the text. A call has to name [all registers that a function
  may change](../tests/freestanding.slarp).

`asm` is unsafe. The compiler checks only the number of operands. The assembler finds mistakes in the text, but it shows the line of the text,
not the place in your program, and it does not notice registers that you forgot to name.

The assembler knows the ordinary instructions for numbers, memory and jumps, and those for the system: `mrs`, `msr`, `eret`, `wfi`, barriers, and what
cleans caches and page tables. It does not know those for floats or vectors. Write any other instruction as a number: `.inst 0x1e602828`.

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

At the top level, the text of `(asm "text")` comes before all code of the program. There is no function around it, so it saves and returns
nothing, and takes no operands. Use it for what cannot be a function: the first instruction of a kernel, a table that the processor
reads, or data in a section that you choose.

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
- Besides those, the directives are `.byte`, `.hword`, `.long`, `.quad`, `.word`, which is 4 bytes on aarch64 and 2 on an x86-64, `.ascii`, `.asciz`,
  `.skip`, `.balign`, `.p2align`, `.rept` with `.endr`, `.inst`, and `.incbin` for a file in `.rodata`.
- In `.text`, `.quad` also takes a name, and stores the address of that name. This works on aarch64, but not for macOS or a [shared
  library](c.md#make-a-shared-library), because the system can load those anywhere. `ldr x0, place` loads the 8 bytes at the label `place`.
- `.globl`, `.type` and `.size` do nothing, because every name is visible already. The assembler has no macros and no conditions: use those of Slarp.

## Your own allocator

Arrays and closures get and free their memory with two functions. Define or register
both, or include `std.slarp`, which uses `malloc` and `free`. A program without
arrays and without closures that capture does not need them.

- `alloc`, a `(Fn [Int] (Ptr Byte))`. It gives memory that is aligned to 8 bytes. If it gives a null pointer, there is no memory left,
  and the program stops.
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

These bytes are for 4, 8, 16, 32, 64 and 128 elements of 8 bytes, because an array doubles when it is full.

For what a program needs on a system without C, see [Without an operating system](freestanding.md).
