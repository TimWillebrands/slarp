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

You need `ld.lld`, which is not a part of LLVM everywhere, and QEMU 9 or later: `brew install lld qemu`, or the packages `lld-23` and
`qemu-system-arm`. Save the kernel above as `hello.slarp`, then make an image of it and start that:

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
- It is compiled for the processor of the Pi, with two options. `-mstrict-align` is there because an address that is not aligned is
  an error until the MMU is on. `-mgeneral-regs-only` is there because LLVM would otherwise use the floating-point registers to copy a few words, and
  those are off when the machine starts. So a kernel cannot use floats.

[`slarpos/`](../slarpos) has a larger kernel. Programs for that system are made with `--target slarpos`.

## Another machine

For any other, take [the same steps](compiler.md) yourself:

```sh
slarp mlir kernel.slarp |
  mlir-opt --convert-scf-to-cf --convert-cf-to-llvm --convert-arith-to-llvm \
      --convert-func-to-llvm --reconcile-unrealized-casts |
  mlir-translate --mlir-to-llvmir |
  clang --target=aarch64-none-elf -O2 -mstrict-align -mgeneral-regs-only \
      -Wno-override-module -x ir -c - -o kernel.o
nm -u kernel.o     # what it still wants from outside: nothing
```

- Leave `-mgeneral-regs-only` out once you have turned those registers on. A program with floats needs them.
- Keep `-O2`: without optimisation the file needs everything that `core.slarp` registers, used or not.
- A linker script says where everything goes. Give it to `ld.lld -T`.

## What it wants from outside

The table has what `nm -u` prints for a file for `aarch64-none-elf`, made with `-O2` and LLVM 23. The program
includes `core.slarp` and has its own [allocator](c.md#your-own-allocator). `tests/outside.slarp` checks most of it.

| What the program does | Symbols |
| --- | --- |
| Arithmetic, structs, sums, `match`, closures, volatile access, `asm` | none |
| `main` | none. It is a function that C startup code calls, and here nobody does |
| `Array.nth` and the check of its bounds | none. A bad index executes [`brk #0x5501`](#when-it-stops) |
| An array that grows, and so most of what makes a `String` | `memcpy` |
| `panic`, `assert` | `write`, `exit` |
| `print-int`, `print-uint` | `write` |
| `print`, `println`, `eprint` | `write`, `strlen` |
| `print-float` | `write`, `strlen`, `gcvt` |
| `read-file` | `open`, `read`, `close`, `memcpy` |
| `read-fd` | `read`, `memcpy` |
| `write-file` | `creat`, `write`, `close` |
| A loop of your own that clears, copies, moves or measures bytes | `memset`, `memcpy`, `memmove`, `strlen` |

So a kernel supplies these, depending on what it uses:

- `alloc` and `dealloc`, as functions of the program. `core.slarp` has functions on arrays, so the
  compiler asks for these two even if nothing calls those functions. In that case the two in the example are enough.
- `memcpy`, `memset`, `memmove` and `strlen`, which LLVM may call from any code. Give all four.
- `write` and `exit`, for `print`, `panic` and `assert`.
- A handler for the exception that `brk` makes, to say [why it stopped](#when-it-stops).

### When it stops

Slarp stops a program with an instruction, and without a message. Each reason has its own instruction. On aarch64 that is
`brk` with a number, which is then in the lowest 16 bits of `esr_el1`, or `esr_el2`:

| Instruction | Because of |
| --- | --- |
| `brk #0x5501` | An index outside an array |
| `brk #0x5502` | No memory: `alloc` gave a null pointer |
| `brk #0x5503` | A division by 0, or of the smallest number by -1, in [safe code](safe-code.md) |
| `brk #0x5504` | A place that the program should never reach, according to the compiler |
| `brk #1` | Something that LLVM takes to be impossible, such as following a pointer that is always null. LLVM left out the code after it |

`elr_el1` has the address of the instruction. [SlarpOS](../slarpos) turns these into messages.

### memset and the others

You can write these in Slarp, if you put the loop in the exported function itself:

```clojure
(sig fill (Fn [(Ptr Byte) Int32 Int] (Ptr Byte)))
(defn fill [to value len]
  (let [i 0 b (cast Byte value)]
    (do (while (< i len) (do (Pointer.set! to i b) (set! i (+ i 1))))
        to)))
(export fill "memset")
```

LLVM turns a loop that clears memory into a call of `memset`, but not inside `memset` itself.
If you put the loop in a helper, LLVM does it there: then `memset` calls the helper, which calls `memset`, and
nothing useful is left of either. So `(export length "strlen")` does not work if `length` calls `cstr-length` from the
library. To have no such calls at all, give clang `-mllvm -disable-loop-idiom-all`.
An array that grows still needs `memcpy` then.

## Interrupts

An interrupt handler is not called as a C function is: it may not change any register. So the
handler that the vector table points to is a few lines of assembler that save the registers, call
your exported function, put the registers back and end in `eret`. The handler and the rest of the program share data through
a `def`, or through memory that both know.

- Read what an interrupt changes with `Pointer.get-volatile`. LLVM may keep a `def`
  in a register in a loop that waits for it, so use a `static`, and read that as volatile.
- Volatile is about LLVM, not about the processor, which may do things in another
  order too. Where that matters, put a barrier in between: `(asm "dsb sy")`.
- Reading, adding and writing is three steps, and an interrupt can come in between. Turn interrupts off around them with
  `(asm "msr daifset, #2")` and on again with `(asm "msr daifclr, #2")`.

## Not there yet

- **A section for a function or a global.** You cannot choose the section for these. You can only choose one for
  what you write [outside a function](c.md#outside-a-function).
- **An interrupt calling convention.** That is why a handler needs the assembler above.
- **A symbol of the linker script.** `register` is only for functions. For the address of `__bss_start`, use
  `(asm "adrp $0, __bss_start\n\tadd $0, $0, :lo12:__bss_start" "=r")`.
- **Atomic instructions.** With one core, turn interrupts off instead. With more, write the whole loop of
  `ldaxr` and `stlxr` in one `asm`.
- **A library without a system.** `core.slarp` registers `open` and `creat`. That costs nothing if you do not use them, but they have
  no place in a kernel.

The example was only run in QEMU. The tests run [SlarpOS](../slarpos) there, and that also [ran on a real Raspberry Pi 4](os.md#on-a-real-raspberry-pi-4).
