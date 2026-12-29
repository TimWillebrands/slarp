# SlarpOS

An operating system for the Raspberry Pi 4, all of it in Slarp: the kernel, the driver of the screen, the C functions that a program
expects, the shell, the compiler that runs on it, and the script that builds and tests it. It runs in QEMU and [on a real one](../docs/os.md#on-a-real-raspberry-pi-4).

Make `./slarp` first, as in [Start](../docs/start.md#run-your-first-program). To run SlarpOS you also need QEMU 9 or later: `brew install qemu`,
or the package `qemu-system-arm`. Run these from the root of the repository:

```sh
./slarpos/build.slarp run        # a window with the desktop, and this terminal is the serial port with the keys
./slarpos/build.slarp serial     # a shell in this terminal, without a window. Ctrl-A x stops the emulator
./slarpos/build.slarp test       # play the sessions in tests/
```

Type in the terminal, not in the window: there is no driver for USB. In the shell, try these:

```text
/> ls examples
/> cat < etc/welcome.txt | wc
/> cube                          a cube with textures. Ctrl-C stops it
/> tic80 apps/tic80/carts/wasmmark.tic
                                 a TIC-80 cartridge. The up arrow makes rabbits, Escape stops it
/> muziekkamer                   adaptive music that writes itself, with the score. Space plays, Escape stops it
/> diag                          what the kernel found when it started. diag screen shows a test picture
/> tone 440 500                  half a second of an A, over HDMI. Without numbers it is a second
/> crash null                    an app that does what it cannot do. Only that app ends
/> cat > tmp/a.slarp             what you type now goes in that file, until Ctrl-D on an empty line
(include "std.slarp")
(defn main [] (do (println-show (* 6 7)) 0))
/> slarp tmp/a.slarp             compile it here, and run it
/> slarp com slarpos/apps/slarpc.slarp -o tmp/slarpc        the compiler compiles itself
/> off
```

## The desktop

`pond` starts by itself, because `etc/first` names it. `:exit` leaves it for the shell, and `exit` there brings it back. There is no mouse and no cursor for one: all
of it goes with keys, and they are those of vim. `?` on the first page has them all.

- **The first page** has the apps, from `etc/apps`: a row for each with its key, the number of its sign, its name, what it is and the command, with tabs between them.
- **A program that draws has a window for a screen**, such as `cube` and `muziekkamer`. If it also has the word `typed` in `etc/gives`, what you type goes to it as soon as you start it.
  Escape gives the keys back to the desktop, `i` gives them to the program again, and Ctrl-C stops it. It has to show its picture again now and then: that is gone when a window moves.
- **Windows** are panes next to and below each other, in ponds. Text, a folder, what a program writes, a program that draws and an app with a view all go in one.
- **A folder is text.** Change the names, and `:w` moves the files.
- **An app shows data and no picture.** It writes rows such as `switch`, `field` and `item`, and hears what somebody did. The desktop draws them for a person and
  tells them to an agent, so each app is there for both. `lib/view.slarp` has the format, and `apps/tasks.slarp` is a short example. An app like that has the word `view`
  in `etc/gives`.

## Agents

An agent is a user of the desktop, next to the person who sits there. It has a name, a colour, its own windows and its own cursor, so it does not take the
keys from anybody. Start the machine with `run`, and then give Claude Code, or something else that speaks MCP, this server:

```sh
claude mcp add slarpos -- ./slarp slarpos/mcp.slarp localhost        # in the root of the repository
```

Without a host it looks for `slarpos.local`, a real Pi on your network. The server runs on your computer. It has the key of `~/.slarpos/key`, and speaks
[the protocol of `remote/`](../docs/os.md#over-the-network) to the machine.

| Tools | What they do |
| --- | --- |
| `desktop_look`, `desktop_picture` | See the windows as text, or the screen as a picture |
| `desktop_open`, `desktop_do`, `desktop_keys`, `desktop_use`, `desktop_close` | Open something, a command, keys of vim, and use what an app shows |
| `tell_person`, `ask_person` | Say something to who sits there, or ask and wait for the answer |
| `run`, `read_file`, `write_file`, `list_folder`, `remove`, `list_apps`, `stop_app` | Programs and files, also without a desktop |

The person sees who is there and what they did with `space m`, and can pause one or send it away. That holds for its name, also when it comes in again.

**That is an agreement and no lock.** Whoever has the key can do everything, under any name, also past the desktop. To keep somebody out, make another key.

The same without MCP, for a script or for you:

```sh
export SLARPOS_AT=localhost
./slarpos/agent.slarp desk                                # the desktop itself, in this terminal. ctrl-] stops
./slarpos/agent.slarp desk look
./slarpos/agent.slarp desk do app tasks
./slarpos/agent.slarp desk set new "water the lilies"     # in the field with the id `new`
```

`SLARPOS_AGENT` is the name that it has there. The top of `apps/pond/desk.slarp` has all that you can ask.

The design is in [`docs/os.md`](../docs/os.md). That page also says where SlarpOS differs from it, and what is not there yet.

## What is where

| Path | What | Trusted |
| --- | --- | --- |
| `kernel.slarp` | The kernel starts here. It includes the rest, and has its allocator | Yes |
| `calls.slarp` | The numbers that the kernel and the apps agree on | |
| `core/` | What touches the machine: the first instructions, the table of vectors, page tables, serial port, clock, screen, the sound of HDMI. In sealed modules | Yes |
| `kernel/` | The rest of the kernel: the loop, apps and permissions, messages, files, the console, reading a program | No. It is [safe code](../docs/safe-code.md) |
| `lib/os.slarp` | What an app can ask of the system, where a permission is a value | Only by its own app |
| `lib/view.slarp`, `lib/front.slarp` | What an app shows on the desktop, and the side of the app | No |
| `lib/path.slarp`, `lib/gives.slarp` | Paths, and starting a program with what `etc/gives` says: what the shell and the session of an agent share | No |
| `remote/`, `lib/door.slarp` | What the agent and a session on the machine say to each other, and that session and the desktop | No |
| `agent.slarp`, `mcp.slarp` | For your computer: use the machine from a terminal, or over MCP | |
| `apps/pond/` | The desktop. `state.slarp` has what it knows, `act.slarp` what keys do, `look.slarp` how it looks, and `desk.slarp` what agents ask | No |
| `graat/` | Makes [the font](graat/README.md) | |
| `apps/` | `init`, `shell` and the other programs. What draws the cube and most of the shell is safe code too | No |
| `etc/` | Files for the image. `etc/gives` says which program gets more than keys, text and a folder | |
| `tests/` | Sessions: what you type, and what has to come back | |
| `build.slarp`, `test.slarp` | Build the image, and play the sessions | |

What the C library is on another system, `malloc`, `write`, `open`, `gcvt` and so on, comes from [`runtime/slarpos.slarp`](../runtime/slarpos.slarp). Each app has its own.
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

[`apps/muziekkamer/`](apps/muziekkamer/README.md) is a larger example: all but its keys, screen and the way to the sound is safe code, and is tested without a machine.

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
- The kernel loads a program in one go, so the file of a program has at most 16 parts and 8 MB. The two of the compiler have 0.5 MB each.

## Compile on SlarpOS

`slarp` starts two apps with a channel between them. `slarpc` is the front end of the compiler, and writes the IR. `native` is
[the back end](../docs/compiler.md#from-the-ir-to-a-program): it reads that and writes a program, with the runtime of `lib/runtime.ir` next to it. Both are the code of
[`src/`](../src), the same as everywhere.

For now `native` only makes apps here. The back end can make the kernel too, and the source of that is in the image, but `native` has no way to ask for it yet.

The tests compile most of the programs of [`tests/`](../tests) on SlarpOS and compare what they say. They also let the compiler compile itself twice.

## Tests

`./slarpos/build.slarp test`, or `./nob.slarp os-test`, starts the machine for each file in `tests/`, types what is behind the prompts and compares all that comes back.
`tests/desktop.slarp` is a person and two agents on the desktop, over a network and `mcp.slarp`.
That one needs QEMU 11.2 or later. An older one has no Ethernet port for this Pi, and then the test says `NOT PLAYED` and does not fail.
With a word it only plays the files with that word in their name. The top of `test.slarp` says what else can be in such a file.

The emulator has no sound over HDMI. There the clock takes the place of the chip that would play it, and all else is the same: `@sound 440` in a session stops the
machine, reads what would go to the screen from its memory, and looks whether that is a tone of 440 Hz without a gap. `tests/sound-test.slarp` lets the driver work with
registers that are not real, and compares what it writes there with what Linux writes.

If you change what the screen shows on purpose, look at `build/slarpos/screen.ppm`, and put the number of the message in the session.

## Not there

- Tests on a real Raspberry Pi. It was tried on one by hand, with a kernel that LLVM made: the network, compiling, `cube` and `diag`. Not [sound](../docs/os.md#sound), not the watchdog, and not the restart after a kernel that stops.
  The kernel that Slarp makes now [was not tried there](../docs/os.md#on-a-real-raspberry-pi-4).
- A disk and USB. So keys only come over the serial port or the network.
- Sound of two apps at the same time, and sound of the headphone jack. One app plays, and the next one hears that it is busy.
- MCP on the machine itself. The server is a program on your computer.
- A program that draws by itself, such as `cube`, in the picture that an agent or a terminal gets. They only see its window.
- More than one core, rings, and lists of what to draw in shared memory. The kernel copies each picture that an app makes.
- A program can write in the folder where you start it, also in `bin` and `etc` if you start it in `/`.
- A way to go on without memory. If an app asks for more than there is, the app ends. If the kernel had none left, the machine would stop, so there is a
  limit on what an app can make the kernel keep.
