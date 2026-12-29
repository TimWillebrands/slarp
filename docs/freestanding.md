# Without an operating system

A kernel, a boot loader or the program of a device has nothing under it: nobody calls `main`, and
there is no libc. Slarp has no runtime, so such a program has to supply only a few things itself. This
page lists them, and shows how to write such a program in Slarp.

Slarp makes an ordinary program unless you say otherwise. What is here also works in an ordinary program,
for example for a driver, or for a function that a C library calls.

## The three things

| You need to | Write | More |
| --- | --- | --- |
| Read and write a register of a device | `(Pointer.get-volatile p i)` `(Pointer.set-volatile! p i value)` | [Volatile](c.md#volatile) |
| Be called by something that is not Slarp | `(export tick "timer_tick")` | [Export](c.md#export-a-function) |
| Execute an instruction that Slarp has no word for | `(asm "wfi")` | [Instructions](c.md#instructions) |

Memory at a fixed address is a [pointer](c.md#raw-memory): `(Pointer.at UInt32 0x09000000)`.

## A whole one

This is a kernel for a Raspberry Pi 4. It prints on the serial port, and stops. It includes only
`core.slarp`, and defines everything that it needs from a system itself.

```clojure
(include "core.slarp")

; The first instructions: a stack, zeroes where every static is, and off to Slarp.
(asm "
    .section .text.boot
    .globl _start
_start:
    mov  sp, #0x80000
    adrp x1, __bss_start
    adrp x2, __bss_end
1:  cmp  x1, x2
    b.hs 2f
    str  xzr, [x1], #8
    b    1b
2:  bl   kernel_main
")

; No heap yet: a null pointer is out of memory, and that stops the program.
(sig alloc (Fn [Int] (Ptr Byte)))
(defn alloc [size] (Pointer.null))
(sig dealloc (Fn [(Ptr Byte)] Unit))
(defn dealloc [p] ())

(defn uart [offset] (Pointer.at UInt32 (+ 0xFE201000 offset)))   ; the PL011 of a Pi 4

; What print calls: write, with the type that core.slarp registers.
(sig uart-write (Fn [Int (Ptr Byte) Int] Int))
(defn uart-write [fd text len]
  (let [i 0]
    (do (while (< i len)
          (do (while (/= (bit-and (Pointer.get-volatile (uart 0x18) 0) 32u32) 0u32)
                (asm "yield"))                                   ; full: wait
              (Pointer.set-volatile! (uart 0) 0 (cast UInt32 (Pointer.get text i)))
              (set! i (+ i 1))))
        len)))
(export uart-write "write")

(sig halt (Fn [Int] Unit))
(defn halt [code] (while true (asm "wfi")))
(export halt "exit")                                             ; what panic and assert end in

(sig length (Fn [(Ptr Byte)] Int))
(defn length [s]
  (let [n 0]
    (do (while (/= (Pointer.get s n) 0u8) (set! n (+ n 1)))
        n)))
(export length "strlen")

(sig kernel-main (Fn [] Unit))
(defn kernel-main []
  (do (print "hello from level ")
      (print-int (bit-and (bit-shift-right (asm "mrs $0, CurrentEL" "=r") 2) 3))
      (println "")
      (panic "nothing to do")))
(export kernel-main "kernel_main")
```

- The instructions at the top are [outside any function](c.md#outside-a-function), because a function needs a stack and there is none yet.
- `print` calls `write`, which here is a function of the program itself. `core.slarp` registers it, and
  the program exports it [with the same type](c.md#export-a-function).
- `exit` may not return: after a failed `assert` the program would go on.
- There is no `main`, and nothing asks for one.

## An image

To try one you need QEMU 9 or later: `brew install qemu`, or the package `qemu-system-arm`. Save the kernel above as `hello.slarp`, then make an image of it and
start that:

```sh
slarp com hello.slarp -o hello.img --target pi4
qemu-system-aarch64 -M raspi4b -kernel hello.img -display none -serial stdio
# hello from level 2
# panic: nothing to do
```

The machine keeps running after the last line, because `halt` waits forever. Stop QEMU with Ctrl-C.

On a real Pi the image is `kernel8.img` on the first partition of the card, next to the files of the firmware. Put `kernel_address=0x80000` in `config.txt`
there: the image is linked for that address, and the firmware [may choose another](https://www.raspberrypi.com/documentation/computers/legacy_config_txt.html).

- The image starts at `0x80000`, where QEMU puts it too. The processor jumps to its first byte. That is the section `.text.boot`, if there is one.
- The image holds the code, the constants and the values that each `def` starts with. Each of these three starts at a multiple of 4096, so page tables can
  tell them apart.
- After that comes `.bss`, with every `static`. It is not in the image, so that memory can hold anything at the start: clear it from
  `__bss_start` to `__bss_end`. After `__image_end` the memory is yours.
- An address that is not aligned is an error until the MMU is on. For numbers and pointers the compiler makes none, but with `Pointer.at` you can. A vector [needs more](#floats-and-vectors).
- The registers for floats can be off when the machine starts. [Turn them on](#floats-and-vectors) before the first float or vector.

[`slarpos/`](../slarpos) has a larger kernel. Programs for that system are made with `--target slarpos`.

### Floats and vectors

Floats and [vectors](vectors.md) share their registers, and the code uses those for nothing else. QEMU starts the kernel above with them on. A real machine
does not promise that, so do it yourself. `CurrentEL`, which the example prints, says which line you need:

| Level | Turn them on |
| --- | --- |
| 2 | `(asm "msr cptr_el2, $0\n\tisb" "r" 0x33ff)` |
| 1 | `(asm "msr cpacr_el1, $0\n\tisb" "r" 0x300000)` |

Until the MMU is on, a vector has to be at a multiple of 16. At any other address the processor stops with an alignment fault. So use only vectors in a
`(static Float32x4 n 16)` before that. One in a struct [starts at a multiple of 8](data-types.md#layout), one in an array is where your `alloc` put it, and `load` and `store!`
take any index.

`core.slarp` works from the start: it has no vectors, and only `print-float` has a float. It compares and searches strings eight bytes at a time, always at a multiple of 8.

## Another machine

An image is always for address `0x80000` and for a 64-bit ARM processor. For a machine with another address, change `0x80000` in the function `bare` of
[`src/native/elf.slarp`](../src/native/elf.slarp). Or put a few instructions in front that copy the image to that address.

There is no such image for [an x86-64](os.md#open-questions) yet.

## What it wants from outside

`slarp com --target pi4` names what is missing. The table has what that is. The program
includes `core.slarp` and has its own [allocator](c.md#your-own-allocator). `tests/outside.slarp` checks most of it.

| What the program does | Symbols |
| --- | --- |
| Arithmetic, vectors, structs, sums, `match`, closures, volatile access, `asm` | none |
| `main` | none. It is a function that C startup code calls, and here nobody does |
| `Array.nth` and the check of its bounds | none. A bad index executes [`brk #0x5501`](#when-it-stops) |
| An array that grows, and so most of what makes a `String` | `memcpy` |
| A copy of an array, as `@xs` makes | `memcpy` |
| A struct or sum of more than 64 numbers and pointers, counting those inside it | `memcpy` |
| `panic`, `assert` | `write`, `exit` |
| `print-int`, `print-uint` | `write` |
| `print`, `println`, `eprint` | `write` |
| `print-float` | `write`, `gcvt` |
| `read-file` | `open`, `read`, `close`, `memcpy` |
| `read-fd` | `read`, `memcpy` |
| `write-file` | `creat`, `write`, `close` |
| A loop of your own that clears, copies, moves or measures bytes | none |

So a kernel supplies these, depending on what it uses:

- `alloc` and `dealloc`, as functions of the program. `core.slarp` has functions on arrays, so the
  compiler asks for these two even if nothing calls those functions. In that case the two in the example are enough.
- `memcpy`, if arrays grow, or arrays or large values are copied.
- `write` and `exit`, for `print`, `panic` and `assert`.
- A handler for the exception that `brk` makes, to say [why it stopped](#when-it-stops).

### When it stops

Slarp stops a program with an instruction. On macOS, Linux and Windows it first says [why and on which line](errors.md#when-it-runs). An image
for `pi4`, a program for SlarpOS and what `slarp asm` gives have no message in them, as nobody may be there to read it. On an x86-64 the
instruction is always `int3`. On aarch64 each reason has its own: `brk` with a number, which is then in the lowest 16 bits of `esr_el1`, or `esr_el2`:

| Instruction | Because of |
| --- | --- |
| `brk #0x5501` | An index outside an array |
| `brk #0x5502` | No memory: `alloc` gave a null pointer |
| `brk #0x5503` | A division by 0, or in [safe code](safe-code.md) of the smallest number by -1 |
| `brk #0x5504` | A place that the program should never reach, according to the compiler |

`elr_el1` has the address of the instruction. [SlarpOS](../slarpos) turns these into messages.

### memcpy

It is an ordinary function in Slarp. A loop is never turned into a call, so it cannot end up calling itself:

```clojure
(sig copy (Fn [(Ptr Byte) (Ptr Byte) Int] (Ptr Byte)))
(defn copy [to from len]
  (let [i 0]
    (do (while (< i len) (do (Pointer.set! to i (Pointer.get from i)) (set! i (+ i 1))))
        to)))
(export copy "memcpy")
```

[`runtime/memory.slarp`](../runtime/memory.slarp) has a faster one that copies words, and an allocator. The kernel of SlarpOS uses both.

## Interrupts

An interrupt handler is not called as a C function is: it may not change any register. So the
handler that the vector table points to is a few lines of assembler that save the registers, call
your exported function, put the registers back and end in `eret`. The handler and the rest of the program share data through
a `def`, or through memory that both know.

- Read what an interrupt changes with `Pointer.get-volatile`. The compiler may keep a `def`
  in a register in a loop that waits for it, so use a `static`, and read that as volatile.
- Volatile is about the compiler, not about the processor, which may do things in another
  order too. Where that matters, put a barrier in between: `(asm "dsb sy")`.
- Reading, adding and writing is three steps, and an interrupt can come in between. Turn interrupts off around them with
  `(asm "msr daifset, #2")` and on again with `(asm "msr daifclr, #2")`.

## Not there yet

- **A section for a function or a global.** You cannot choose the section for these. You can only choose one for
  what you write [outside a function](c.md#outside-a-function).
- **An interrupt calling convention.** That is why a handler needs the assembler above.
- **The address of a symbol such as `__bss_start`.** `register` is only for functions. For the address of `__bss_start`, use
  `(asm "adrp $0, __bss_start\n\tadd $0, $0, :lo12:__bss_start" "=r")`.
- **Atomic instructions.** With one core, turn interrupts off instead. With more, write the whole loop of
  `ldaxr` and `stlxr` in one `asm`.
- **A library without a system.** `core.slarp` registers `open` and `creat`. That costs nothing if you do not use them, but they have
  no place in a kernel.

The example was only run in QEMU. The tests run [SlarpOS](../slarpos) there, and that also [ran on a real Raspberry Pi 4](os.md#on-a-real-raspberry-pi-4).
