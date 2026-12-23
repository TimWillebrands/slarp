# Without an operating system

A kernel, a boot loader or the program of a device has nothing under it: nobody calls `main`, and
there is no libc. Slarp has no runtime, so what is missing is a short list. This page is that list,
and how to say in Slarp what such a program does.

Slarp makes an ordinary program unless you say otherwise. What is here also works in one: a driver in
a program, or a function that a C library calls.

## The three things

| You need to | Write | More |
| --- | --- | --- |
| Read and write a register of a device | `(Pointer.get-volatile p i)` `(Pointer.set-volatile! p i value)` | [Volatile](c.md#volatile) |
| Be called by something that is not Slarp | `(export tick "timer_tick")` | [Export](c.md#export-a-function) |
| Execute an instruction that Slarp has no word for | `(asm "wfi")` | [Instructions](c.md#instructions) |

Memory at a fixed address is a [pointer](c.md#raw-memory): `(Pointer.at UInt32 0x09000000)`.

## A whole one

This prints on the serial port of the `virt` machine of QEMU, and stops. It includes only
`core.slarp`, and has everything in it that this asks of a system.

```clojure
(include "core.slarp")

; No heap yet: a null pointer is out of memory, and that stops the program.
(sig alloc (Fn [Int] (Ptr Byte)))
(defn alloc [size] (Pointer.null))
(sig dealloc (Fn [(Ptr Byte)] Unit))
(defn dealloc [p] ())

(def uart 0x09000000)                      ; the PL011 of QEMU's virt machine

(defn uart-register [offset] (Pointer.at UInt32 (+ uart offset)))

; What print calls: write, with the type that core.slarp registers.
(sig uart-write (Fn [Int (Ptr Byte) Int] Int))
(defn uart-write [fd text len]
  (let [i 0]
    (do (while (< i len)
          (do (while (/= (bit-and (Pointer.get-volatile (uart-register 0x18) 0) 32u32) 0u32)
                (asm "yield"))             ; full: wait
              (Pointer.set-volatile! (uart-register 0) 0 (cast UInt32 (Pointer.get text i)))
              (set! i (+ i 1))))
        len)))
(export uart-write "write")

(sig halt (Fn [Int] Unit))
(defn halt [code] (while true (asm "wfi")))
(export halt "exit")                       ; what panic and assert end in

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
      (panic "nothing to do")))
(export kernel-main "kernel_main")
```

- `print` calls `write`, which here is a function of the program itself. It is
  registered in `core.slarp` and exported here, [with the same type](c.md#export-a-function).
- `exit` may not return: after a failed `assert` the program would go on.
- There is no `main`, and nothing asks for one.

## Make an object file

`slarp com` makes a program for the system it runs on. For a machine without one, take
[the same steps](compiler.md) yourself:

```sh
slarp mlir kernel.slarp |
  mlir-opt --convert-scf-to-cf --convert-cf-to-llvm --convert-arith-to-llvm \
      --convert-func-to-llvm --reconcile-unrealized-casts |
  mlir-translate --mlir-to-llvmir |
  clang --target=aarch64-none-elf -O2 -mstrict-align -mgeneral-regs-only \
      -Wno-override-module -x ir -c - -o kernel.o
nm -u kernel.o     # what it still wants from outside: nothing
```

- `-mstrict-align`: until the MMU is on, an address that is not aligned is an error.
- `-mgeneral-regs-only`: LLVM uses the floating-point registers to copy a few words, and those are
  off when the machine starts. Leave it out once you have turned them on. A program with floats
  needs them.
- `-O2`: without optimisation the file wants all that `core.slarp` registers, used or not.

What comes before `kernel_main` is up to you, in an assembler file and a linker script: a stack in `sp`, zeroes
in `.bss`, where every `static` is, and a branch to `kernel_main`.

## What it wants from outside

This is what `nm -u` says of a file for `aarch64-none-elf`, made with `-O2` and LLVM 23, for a program that
includes `core.slarp` and has its own [allocator](c.md#your-own-allocator). `tests/outside.slarp` checks most of it.

| What the program does | Symbols |
| --- | --- |
| Arithmetic, structs, sums, `match`, closures, volatile access, `asm` | none |
| `main` | none. It is a function that C startup code calls, and here nobody does |
| `Array.nth` and the check of its bounds | none. A bad index executes `brk #1` |
| An array that grows, and so most of what makes a `String` | `memcpy` |
| `panic`, `assert` | `write`, `exit` |
| `print-int`, `print-uint` | `write` |
| `print`, `println`, `eprint` | `write`, `strlen` |
| `print-float` | `write`, `strlen`, `gcvt` |
| `read-file` | `open`, `read`, `close`, `memcpy` |
| `read-fd` | `read`, `memcpy` |
| `write-file` | `creat`, `write`, `close` |
| A loop of your own that clears, copies, moves or measures bytes | `memset`, `memcpy`, `memmove`, `strlen` |

So a kernel supplies, by what it uses:

- `alloc` and `dealloc`, as functions of the program. `core.slarp` has functions on arrays, so the
  compiler asks for them even if nothing calls those. The two in the example will do then. A null pointer from `alloc`
  also executes `brk #1`.
- `memcpy`, `memset`, `memmove` and `strlen`, that LLVM may call from any code. Give all four.
- `write` and `exit`, for `print`, `panic` and `assert`.
- A handler for the exception that `brk #1` makes. That is how Slarp stops a program, without a message.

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

LLVM turns a loop that clears memory into a call of `memset`, but it knows not to do that in `memset`.
Put the loop in a helper and it does: then `memset` calls the helper, which calls `memset`, and
nothing useful is left of either. So `(export length "strlen")` with `cstr-length` from the
library in it does not work. To have no such calls at all, give clang `-mllvm -disable-loop-idiom-all`.
Growing an array still wants `memcpy` then.

## Interrupts

The processor does not call an interrupt handler as C does: it may change no register at all. So the
handler that the vector table points to is a few lines of assembler, that save the registers, call
your exported function, put them back and end in `eret`. What the two share is a `def`, or memory you both know.

- Read what an interrupt changes with `Pointer.get-volatile`. LLVM may keep a `def`
  in a register in a loop that waits for it: use a `static`, and read that as volatile.
- Volatile is about LLVM, not about the processor, which may do things in another
  order too. Where that matters put a barrier between them, `(asm "dsb sy")`.
- Reading, adding and writing is three steps, and an interrupt can come in between. Turn them off around it with
  `(asm "msr daifset, #2")` and on with `(asm "msr daifclr, #2")`.

## Not there yet

What you now need an assembler file, a linker script or the commands above for:

- **A section.** You cannot say that a function or a global has to be in `.text.boot` or `.vectors`. So the
  entry point, which has to be first, cannot be written in Slarp.
- **A function without a prologue.** The code of a function starts by making room on the stack. There may be no
  stack yet at the entry point, nor may a vector change a register, so neither can be a Slarp function.
- **An interrupt calling convention.** Hence the assembler above.
- **A command for it.** `slarp com` has no way to say another target, or to stop at an object file.
- **A symbol of the linker script.** `register` is only for functions. For the address of `__bss_start`, use
  `(asm "adrp $0, __bss_start\n\tadd $0, $0, :lo12:__bss_start" "=r")`.
- **Atomic instructions.** With one core, turn interrupts off. With more, write the whole loop of
  `ldaxr` and `stlxr` in one `asm`.
- **A message with a trap.** An index out of bounds and running out of memory say nothing, only the address in the exception
  register tells which.

The example was compiled and its object file has no undefined symbols, but it was not booted: there
is no test on a machine or in an emulator yet.
