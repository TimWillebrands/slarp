# Back end

The back end, in [`src/native/`](../src/native), makes a program of the IR. It adds the code of [`runtime/`](../runtime) to each program.
Read this before you change the machine code, or add a processor or a system. For how to build and check a change, see [Compiler](compiler.md).

## From the IR to a program

The IR has about 60 kinds of instructions, not counting [those for vectors](#vectors). The back end reads only the exact lines that `src/compiler/`
writes. If you generate something new, teach it to `Native.Reader`. The design follows [QBE](https://c9x.me/compile/): a graph for one function at a
time, and only the steps that [matter for Slarp](os.md#without-llvm). Each file in the table is in `src/native/`, has a module `Native.X`, and starts
with a comment about what it does:

| Step | Files |
| --- | --- |
| Read a function: a graph of blocks, in which each value is made in one place | `text`, `types`, `constants`, `names`, `symbols`, `reader`, `graph` |
| Make it smaller, in a few rounds | `shape`, `slots`, `simplify`, `tidy`, `loads`, `heap`, `inline`, `sweep`, `loops` |
| Keep it, for the functions that call it | `library` |
| Work on [vectors](#vectors) | `lanes`, and for the instructions of each processor `lanes-arm`, `lanes-x64` and `lanes-wasm` |
| Choose instructions and registers | `chain`, `select`, `registers` |
| Write them as numbers | `emit`, `code`. For an x86-64 `emit-x64`, with `x64` for how each instruction is written |
| Take the text of `asm`, also as numbers | `assembler`, with `assembler-x64` for the instructions of an x86-64 |
| Write the text for an [atomic](memory.md#atomics), that comes in as an `asm` with a name such as `atomic.add.seq.8` | `atomic` |
| Give everything an address, and make the file | `parts`, `image`, `elf` for Linux, SlarpOS and the Pi, `macho` and `sha` for macOS, `pe` for Windows, `file` |
| Or write it as text | `listing` |
| Or write it as [WebAssembly](webassembly.md), right after `chain`: there are no registers to choose | `wasm` for a function, `module` for what is around them |

`program` runs the steps in order. A program has two units: yours and the runtime. Names that start with `.` or `slarp.` belong to one
unit. If both units define any other name, yours counts.

## Two processors

Both processors share all steps up to the last one, which writes the instructions. `select` and `registers` ask `Image.is-x64` where the processors differ: which numbers
fit in an instruction, which registers there are, and which of those a call changes. The differences are:

- The back end numbers registers from 0 to 63, with floats from 32 up. On an x86-64 the first 16 are the numbers that the processor uses, so 0 is `rax`.
- An instruction of `select` has two operands and a result. On an x86-64 the result takes the place of one operand, so `emit-x64` first moves that
  one there, and `registers` tries to give both the same register.
- Positions in code are counted in instructions of 4 bytes on ARM, and in bytes on an x86-64. `Image.step` says which.
- Every address in the code of an x86-64 is relative to the instruction. So is every address in a library and in a program for macOS. The data of a
  program contains no addresses, so the system can load it anywhere without changing it.
- Windows passes arguments in other registers than Linux and macOS do: see `next-on-x64` in `registers`.
- On ARM a jump that tests one bit reaches no further than 32 KB. In a large function, `jump-when` in `emit` uses it to skip over a jump that reaches
  further. An x86-64 has no such limit.

`./nob.slarp speed` compares the back end with the one that the bootstrap was made with. Run it before and after a change, and keep a new step only if it helps each time.

## Vectors

`Vectors` in `src/compiler/` has a table of all functions of [vectors](vectors.md), with their types as letters. Inference, `gen`, `look` and the
hints of an error read it, so to add a function you add a row. A call becomes a line such as `%7 = lanes.lt.f32x4 %5, %6`, on values of type `v128`.

The back end has one operation for all of them, `Op.lanes`. A number says which one it is: the operation, the shape of the lanes, and the rest, such
as the number of a lane. `Native.Lanes` reads the line and turns it into operations that the processor has. For example, it knows how an x86-64
multiplies bytes without an instruction for it, and which instruction does a shuffle. Constants are in one table, without duplicates, and become the
symbol `.vectors`. After that `lanes-arm`, `lanes-x64` and `lanes-wasm` only have to write one instruction for each operation.

Vectors use the registers for floats, so such a register can hold 16 bytes. This has two results. The back end saves a vector on the stack as a whole,
at an address that is a multiple of 16. And on ARM no register keeps a vector over a call, because a function only preserves the lower half of `v8` to
`v15`.

`tests/vectors.slarp` compares each operation, on many numbers and in all lanes, with the same operation done lane by lane. Run it for each processor after a change.

## Shaders

`(Shader.compute f 64 1 1)` becomes the address of a symbol such as `.shader.0`, and the IR says with a line `shader` which function it is, its stage, the size of a group, and what goes in and out. A
line `gpu` says which functions a shader has an instruction for, and with a letter for each number what these take and give. `Native.Shader` makes the code when the program itself is done, and puts it in the
constants. For a program without shaders it does nothing.

For a shader, the back end reads its function again and puts every function that it calls inside it, because not every graphics processor has calls. After that it is one graph, and these
files in `src/native/gpu/` take over:

| Step | Files |
| --- | --- |
| Which functions are instructions, and what a device needs for them | `builtins` |
| Turn the blocks with jumps into `if`, `loop` and `break` | `structure` |
| Find out for each address which memory it is in: of the call, of the group, the arguments, or what everybody shares. A `static` with `(on-gpu x "own")` is of the call | `spaces` |
| Choose which values need a variable | `values` |
| Write it | `metal` as text, `spirv` as words, `v3d` as instructions |
| For `v3d`: registers, spills, two instructions in one word, and the places behind a jump | `machine`, with `qpu` for how an instruction is written |

`tidy` turns a small `if` into a choice between two values, and does more of that in a shader than in a program. A graphics processor does many calls
at once, and where they part it does both ways after each other. Also, its driver only unrolls a loop with few ways through it. So up to 10 operations, also with floats,
come before the choice, and an `and` or `or` of comparisons has no branch. There is one exception, that measurements found: a comparison of floats in a loop inside a
loop stays behind its branch. Shaders that search a tree for what a ray hits are like that, and there an early way out saves more.

At the symbol are 8 numbers of 8 bytes, then 64 letters, and then the code: what it is (1 SPIR-V, 2 Metal, 3 V3D, 0 nothing), its size, the three sizes of a group, the size of the
arguments, the stage, and what it needs from a device. The letters are `f` or `i` for each number that goes from a vertex shader to a fragment shader.
[`modules/gpu.slarp`](../modules/gpu.slarp) reads them.

`./nob.slarp gpu-test` compares shaders with the same functions on the processor, also random ones. Run it after a change here, on a Mac and on Linux.

## A check that stops the program

`emit-trap` in `Gen.Instructions` writes two instructions: a call of `.trap<why>` with two numbers and the line, and the trap itself. `Native.Reader`
merges them into one operation, `Op.stop` with a list. So the function around it does not treat it as a call and saves nothing for it, and the code
for it comes after the rest of the function. A check that succeeds costs no more than it would without a message. `Image.says-why` tells whether a
target has such messages. If not, the reader leaves the call out. On an x86-64 `EmitX64.call-to-stop` first prepares the stack for a call, because the
function may not have done that.

A table from the address of each trap to its line would be smaller. But then every program has to install a signal handler when it starts, and that
handler has to find the numbers in the registers, which are laid out differently on each system.

## The runtime

`runtime/` connects a program to its system. Slarp compiles it with each program, and only puts in what the program uses.

| File | Has |
| --- | --- |
| `linux` | The C functions that `std/` and the compiler use, written with calls of the Linux kernel |
| `libc` | Only how a program starts with the C library of Linux. It replaces `linux` for a program that [needs more of C](c.md#where-c-functions-come-from) |
| `linux-x64`, `libc-x64` | The same two for an x86-64, where the kernel has other numbers for its calls. The code that they share with `linux` is in `linux-calls` |
| `macos` | How a script starts. The rest is in the C library of macOS |
| `macos-x64` | Only the name of the system, and `stopped` |
| `windows-x64` | How a program starts on Windows |
| `windows-calls` | Functions with another name on Windows than elsewhere, such as `write` and `dlopen` |
| `windows-start`, `windows-files` | How a program starts another one there, and how it opens one name in a directory without following a link |
| `windows.names` | No code: which functions the libraries of Windows have. See [below](#windows) |
| `start` | How a program starts another one on macOS and Linux |
| `library-linux`, `library-linux-x64`, `library-macos` | For a [shared library](c.md#make-a-shared-library), and for the output of `slarp asm`: nothing but `wide`, `stopped` and threads, as the C library is there already |
| `slarpos` | The same C functions as `linux`, written with calls of SlarpOS |
| `wasm` | An allocator that lets the memory grow. The host supplies the rest |
| `pi4` | Nothing but `wide`, and `no-threads` |
| `threads` | What the threads of every system share: the name of each one, and which one may end the program |
| `linux-threads`, `unix-threads`, `windows-threads` | Starting a thread: with a call of the kernel, with the C library of Linux and macOS, and on Windows. The first also has the lock of the heap |
| `futex`, `macos-threads` | Waiting and waking on Linux and on macOS, and how many processors there are |
| `no-threads` | The same functions for WebAssembly, SlarpOS and a program without a system. Every `os_thread` fails there |
| `stopped` | For macOS, Linux and Windows: the message when a check stops the program |
| `kernel`, `kernel-x64` | How a program calls the kernel of Linux, on each processor, with the numbers of the calls |
| `linux-files`, `macos-files`, `windows-folders` | `os_list` and `os_about` |
| `entries` | What those of Linux and macOS share: adding names to a list |
| `libc-calls` | For `libc` and `libc-x64`: `atexit`. In C the linker puts that function in the program itself, as `libc.so.6` has it only as `__cxa_atexit` |
| `unix-calls` | The calls that `stopped` and `start` need, for programs that use the C library of macOS or Linux |
| `c`, `memory`, `wide` | What the others share: C functions that need no system, an allocator, and the large numbers that `show` of a float counts in |

If you use a new C function in `std/`, add it to `linux-calls` and `slarpos` too. If it is not in `linux-calls`, every program that uses it needs the
C library of Linux. If Windows has it under another name, add it to `windows-calls`.

Where the systems differ, the runtime of each has a function with the same name, that starts with `os_`. So `std/` and the compiler do not have to ask
on which system they run:

| Function | Does |
| --- | --- |
| `os_name` | The name of the system, as after `--target` |
| `os_self` | The path of this program |
| `os_start` | Starts another program with the given words, files and time limit. Use `waitpid` to see how it ended |
| `os_again` | Starts another process of this program, for a test or the warnings of `check`: see [Diagnostics](diagnostics.md#eval-and-test) |
| `os_run` | Replaces this process by the program in an open file, for a script |
| `os_list` | The names in a folder, each with a 0 behind it, in memory of a given size. How many bytes that takes, or -1 |
| `os_about` | Of a path: what it is (0 nothing, 1 a file, 2 a folder, 3 a link, 4 something else), its size, when it was written and its mode |
| `os_processors` | How many processors the program may use |
| `os_thread` | Starts a thread. It gets a record of 8 numbers that has to stay in place: a function, its one argument and [its name](../runtime/threads.slarp). 0 if it runs, else -1 |
| `os_join` | Waits for the thread of a record, and gives its stack back |
| `os_wait`, `os_wake` | Sleep while a `UInt32` in memory still has this value, and wake one thread or all that do. It can also wake up for no reason |
| `os_called` | Gives the thread another name, that a check says when it stops the program. The answer is the name before that |

The heap of `linux` takes its lock only once the program has started a thread. `exit` and a check that fails go through `Threads.alone`: the first
thread ends the program, and any other one that comes there sleeps until it is gone.

## Windows

A program for Windows has to name the library of each function. `Native.PE` finds it in `runtime/windows.names`, which lists the libraries, each with
its functions. `Native.PE.libraries` makes a list of functions for each library that the program uses. If a function is in no library, Slarp stops
with an error. The names come from the lists of [mingw-w64](https://www.mingw-w64.org). To add a function, put it below its library. If more than one
library has it, the first counts.

A line such as `labs 01 llabs` says where a function of the C library has a `long`: 0 is the result and 1 the first argument. The name at the end is a
function with 64 bits there. `check-longs` compares the line with the types that the program registers.

The program also has a manifest, which says that its text is UTF-8. Then all functions of Windows that end in `A` take UTF-8, and Slarp does not have
to convert text to UTF-16. A call on Windows needs 32 bytes more stack than elsewhere, so a program gets a stack of 16 MB, not 8.

Windows has no `fork`. So on every system, `slarp` runs the front end and the back end by starting itself again, as `slarp --compile` and `slarp --link`. These
two are only for `slarp` itself. On macOS each of the two costs about 1 ms.
