# SlarpOS

An operating system for the Raspberry Pi 4, all of it in Slarp: the kernel, the driver of the screen, the C functions that a program
expects, the shell, the compiler that runs on it, and the script that builds and tests it. It runs in QEMU and [on a real one](../docs/os.md#on-a-real-raspberry-pi-4).

Make `./slarp` first, as in [Start](../docs/start.md#run-your-first-program). You also need `ld.lld` and QEMU 9 or later: `brew install lld qemu`,
or the packages `lld-23` and `qemu-system-arm`. Run these from the root of the repository:

```sh
./slarpos/build.slarp run        # a window with the screen, and this terminal is the serial port with the keys
./slarpos/build.slarp serial     # without a window. Ctrl-A x stops the emulator
./slarpos/build.slarp test       # play the sessions in tests/
```

Type in the terminal, not in the window: there is no driver for USB.

```text
/> ls examples
/> cat < etc/welcome.txt | wc
/> cube                          a cube with textures. Ctrl-C stops it
/> tic80 apps/tic80/carts/wasmmark.tic
                                 a TIC-80 cartridge. The up arrow makes rabbits, Escape stops it
/> diag                          what the kernel found when it started. diag screen shows a test picture
/> crash null                    an app that does what it cannot do. Only that app ends
/> cat > tmp/a.slarp             what you type now goes in that file, until Ctrl-D on an empty line
(include "std.slarp")
(defn main [] (do (println-show (* 6 7)) 0))
/> slarp tmp/a.slarp             compile it here, and run it
/> slarp com slarpos/apps/slarpc.slarp -o tmp/slarpc        the compiler compiles itself
/> off
```

The design is in [`docs/os.md`](../docs/os.md). That page also says where SlarpOS differs from it, and what is not there yet.

## What is where

| Path | What | Trusted |
| --- | --- | --- |
| `kernel.slarp` | The kernel starts here. It includes the rest, and has its allocator | Yes |
| `calls.slarp` | The numbers that the kernel and the apps agree on | |
| `core/` | What touches the machine: the first instructions, the table of vectors, page tables, serial port, clock, screen. In sealed modules | Yes |
| `kernel/` | The rest of the kernel: the loop, apps and permissions, messages, files, the console, reading a program | No. It is [safe code](../docs/safe-code.md) |
| `runtime.slarp` | What the C library is on another system: `malloc`, `write`, `open`, `gcvt` and so on, for each app | Only by its own app |
| `lib/os.slarp` | What an app can ask of the system, where a permission is a value | Only by its own app |
| `lib/path.slarp`, `lib/gives.slarp` | Paths, and starting a program with what `etc/gives` says: what the shell and the session of an agent share | No |
| `lib/start.slarp` | The runtime alone, for programs that are made on SlarpOS | |
| `native/` | Makes a program from MLIR, without LLVM. Because of this, Slarp can compile on SlarpOS | |
| `remote/` | What the agent and a session on the machine say to each other | No |
| `apps/` | `init`, `shell` and the other programs. What draws the cube and most of the shell is safe code too | No |
| `etc/` | Files for the image. `etc/gives` says which program gets more than keys, text and a folder | |
| `tests/` | Sessions: what you type, and what has to come back | |
| `build.slarp`, `test.slarp` | Build the image, and play the sessions | |

TCP, what is below it, and the ciphers are in [`modules/`](../modules/README.md): they know nothing of SlarpOS.

## An app

Any Slarp program is an app. `examples/fizzbuzz.slarp` runs on SlarpOS as it is. For more, include `lib/os.slarp`:

```clojure
(include "std.slarp")
(include "../lib/os.slarp")
(use OS)

(defn main []
  (let [here (Folder.mine)]
    (match (try [_ (Folder.write &here "note.txt" &(String.from-cstr "from an app\n"))
                 text (Folder.read &here "note.txt")]
             (Result.Ok text))
      (Result.Ok text) (do (String.print &text) 0)
      (Result.Err why) (do (println (because &why)) 1))))
```

- **An app has only what it was given.** The app that starts it says what that is. There are no users and no root. `Folder.mine` is the folder that
  you were in when you started the app, and `..` goes nowhere: for the kernel there is nothing above it.
- **A permission is a value with an owner.** `Folder`, `Screen`, `End` of a channel and the others are [opaque types](../docs/modules.md#opaque-types) in a sealed
  module, and each has a drop function that gives it back to the kernel. So you lend a permission with `&` and give it away with a move, and the checker guards both.
- **Safe code can hold permissions**, and do what they allow. `apps/shell/run.slarp` starts all your programs, and is safe code.
- **What the hardware does not allow ends the app.** The kernel says why, because each [reason to stop](../docs/freestanding.md#when-it-stops) has its own
  instruction.

To have the machine on your Tailscale network when it starts, see [`apps/tailnet/`](../apps/tailnet/README.md).

To add a program to the image, put it in `apps/`. If it needs more than keys, text and a folder, give that in `etc/gives`. Try it with
`./slarp check slarpos/apps/x.slarp` first.

## The kernel

The kernel is one loop. It runs the app with the highest rank that can go on, and looks at why that came back: the timer, a call, a key or a mistake. Nothing interrupts the
kernel, and one value owns all that it knows.

- Each app has page tables of its own. An app gets memory when it touches it, up to what there is.
- A call that has to wait stays with its app, and is tried again when something changed.
- A message goes over when both sides are there. The sender no longer has what it sent along.
- Files are in memory. They come out of the image at the start, and what you change is gone when the machine stops.
  There is room for 46 MB, in at most 4096 files and folders. The kernel stores them in pieces of 4 KB, so it can tell an app that writes too much that
  there is no room, and go on.
- The kernel loads a program in one go, so the file of a program has at most 16 parts and 8 MB. That of the compiler has 0.3 MB.

## Compile on SlarpOS

`slarp` starts two apps with a channel between them. `slarpc` is the compiler of `src/`, the same code as everywhere. It writes
MLIR. `native` reads that and writes a program, with the runtime of `lib/start` next to it. The compiler makes only about 60 kinds of instructions, so it does
not have to know all of MLIR.

`native` has the plan of [QBE](https://c9x.me/compile/): a graph for one function at a time, and only the steps that [matter for Slarp](../docs/os.md#without-llvm).
Each is a file in `native/`, and starts with what it does:

| Step | Files |
| --- | --- |
| Read a function: a graph of blocks, in which each value is made in one place | `text`, `types`, `constants`, `names`, `symbols`, `reader`, `graph` |
| Make it smaller, a few rounds long | `shape`, `slots`, `simplify`, `tidy`, `loads`, `heap`, `inline`, `sweep`, `loops` |
| Keep it, for the functions that call it | `library` |
| Choose instructions and registers | `chain`, `select`, `registers` |
| Write them: a program for SlarpOS, or text for the assembler of another system | `emit`, `code`, `program`, `listing` |

`program` says in which order. The same back end also makes programs for macOS and Linux:

```sh
./slarp com slarpos/apps/native.slarp -o native
./slarp mlir slarpos/native/wide.slarp | ./native --macos > wide.s   # for `show` of a float
./slarp mlir examples/primes.slarp | ./native --macos > primes.s && cc primes.s wide.s -o primes
```

`./nob.slarp native-test` compares its programs with those of LLVM, and `./nob.slarp speed` how fast they are: they take 1 to 1.5 times as long.
It does not know `asm`, so the kernel itself still needs LLVM.
The tests compile most of the programs of [`tests/`](../tests) on SlarpOS and compare what they say. They also let the compiler compile itself twice.

## Tests

`./slarpos/build.slarp test`, or `./nob.slarp os-test`, starts the machine for each file in `tests/`, types what is behind the prompts and compares all that comes back.
With a word it only plays the files with that word in their name. The top of `test.slarp` says what else can be in such a file.

If you change what the screen shows on purpose, look at `build/slarpos/screen.ppm`, and put the number of the message in the session.

## Not there

- Tests on a real Raspberry Pi. It was tried on one by hand: the network, compiling, `cube` and `diag`. Not the watchdog, and not the restart after a kernel that stops.
- A disk, USB, network and sound.
- More than one core, rings, and lists of what to draw in shared memory. The kernel copies each picture that an app makes.
- A program can write in the folder where you start it, also in `bin` and `etc` if you start it in `/`.
- A way to go on without memory. If an app asks for more than there is, the app ends. If the kernel had none left, the machine would stop, so there is a
  limit on what an app can make the kernel keep.
