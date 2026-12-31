# SlarpOS

An operating system for the Raspberry Pi 4, all of it in Slarp: the kernel, the driver of the screen, the C functions that a program
expects, the shell, the compiler that runs on it, and the script that builds and tests it. It runs in QEMU and [on a real Pi](../docs/os.md#on-a-real-raspberry-pi-4).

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

`pond` starts by itself, because `etc/first` names it. `:exit` closes it and opens the shell, and `exit` in the shell brings it back. There is no mouse: you do
everything with the keys of vim. `?` on the first page lists them.

- **The first page** shows the apps of `etc/apps`. That file has a row for each app: its key, the number of its icon, its name, a description and the
  command, with tabs between them.
- **A program that draws gets a window as its screen**, such as `cube` and `muziekkamer`. If it also has the word `typed` in `etc/gives`, your keys go
  to it as soon as you start it. Escape gives the keys back to the desktop, `i` gives them to the program again, and Ctrl-C stops it. The program has
  to show its picture again now and then, because the picture is gone when a window moves.
- **Windows** are panes next to and below each other, in ponds. A window can show text, a folder, the output of a program, a program that draws or an app with a view.
- **A folder is text.** Change the names, and `:w` moves the files.
- **An app with a view gives data, not a picture.** It writes rows such as `switch`, `field` and `item`, and gets back what somebody did with them.
  The desktop draws the rows for a person and describes them to an agent, so both can use the app. `lib/view.slarp` has the format, and
  `apps/tasks.slarp` is a short example. An app like that has the word `view` in `etc/gives`.

## Agents

An agent is a user of the desktop, next to the person who sits there. It has a name, a colour, its own windows and its own cursor, so it does not take the
keys from anybody. Start the machine with `run`, and then add this server to Claude Code or another MCP client:

```sh
claude mcp add slarpos -- ./slarp slarpos/mcp.slarp localhost        # in the root of the repository
```

Without a host it looks for `slarpos.local`, a real Pi on your network. The server runs on your computer. It uses the key in `~/.slarpos/key`, and
talks to the machine with [the protocol of `remote/`](../docs/os.md#over-the-network).

| Tools | What they do |
| --- | --- |
| `desktop_look`, `desktop_picture` | See the windows as text, or the screen as a picture |
| `desktop_open`, `desktop_do`, `desktop_keys`, `desktop_use`, `desktop_close` | Open a file or folder, give a command, type keys of vim, use what an app shows, and close a window |
| `tell_person`, `ask_person` | Tell the person at the machine something, or ask something and wait for the answer |
| `run`, `read_file`, `write_file`, `list_folder`, `remove`, `list_apps`, `stop_app` | Programs and files, also without a desktop |

With `space m` the person sees which agents are there and what they did, and can pause an agent or send it away. That applies to the name of the
agent, also when it connects again.

**This is an agreement and not a lock.** Whoever has the key can do everything, under any name, also without the desktop. To keep somebody out, make another key.

You can do the same without MCP, from a terminal or a script:

```sh
export SLARPOS_AT=localhost
./slarpos/agent.slarp desk                                # the desktop itself, in this terminal. ctrl-] stops
./slarpos/agent.slarp desk look
./slarpos/agent.slarp desk do app tasks
./slarpos/agent.slarp desk set new "water the lilies"     # in the field with the id `new`
```

`SLARPOS_AGENT` sets the name of the agent. The top of `apps/pond/desk.slarp` lists all requests.

The design is in [`docs/os.md`](../docs/os.md). That page also says where SlarpOS differs from the design, and what is missing.

## What is where

| Path | What | Trusted |
| --- | --- | --- |
| `kernel.slarp` | The kernel starts here. It includes the rest, and has its allocator | Yes |
| `calls.slarp` | The numbers that the kernel and the apps agree on | |
| `core/` | The code that uses the hardware: the first instructions, the table of vectors, page tables, serial port, clock, screen, the sound of HDMI. In sealed modules | Yes |
| `kernel/` | The rest of the kernel: the loop, apps and permissions, messages, files, the console, reading a program | No. It is [safe code](../docs/safe-code.md) |
| `lib/os.slarp` | The requests that an app can make to the system, with permissions as values | Only by its own app |
| `lib/ring.slarp` | A ring in memory that two apps share, below `Ring` in `lib/os.slarp`. In a sealed module | Only by its own app |
| `lib/view.slarp`, `lib/front.slarp` | The format of a view on the desktop, and the functions with which an app shows one | No |
| `lib/path.slarp`, `lib/gives.slarp` | Paths, and starting a program with the permissions in `etc/gives`. The shell and the session of an agent both use these | No |
| `remote/`, `lib/door.slarp` | The protocol between the agent and a session on the machine, and the one between that session and the desktop | No |
| `agent.slarp`, `mcp.slarp` | For your computer: use the machine from a terminal, or over MCP | |
| `apps/pond/` | The desktop. `state.slarp` has its data, `act.slarp` handles keys, `look.slarp` draws, and `desk.slarp` handles requests of agents | No |
| `graat/` | Makes [the font](graat/README.md) | |
| `apps/` | `init`, `shell` and the other programs. The code that draws the cube and most of the shell are safe code too | No |
| `etc/` | Files for the image. `etc/gives` says which program gets more than keys, text and a folder | |
| `tests/` | Sessions: the input, and the output that has to follow | |
| `build.slarp`, `test.slarp` | Build the image, and play the sessions | |

On another system, functions such as `malloc`, `write`, `open` and `gcvt` come from the C library. Here they come from
[`runtime/slarpos.slarp`](../runtime/slarpos.slarp), and each app has its own copy. TCP, the protocols below it and the ciphers are in
[`modules/`](../modules/README.md). They do not depend on SlarpOS.

## An app

Any Slarp program is an app. `examples/fizzbuzz.slarp` runs on SlarpOS unchanged. To use folders, the screen and other parts of the system, include `lib/os.slarp`:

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

- **An app only has the permissions that it was given** by the app that starts it. There are no users and no root. `Folder.mine` is the folder that
  you were in when you started the app, and `..` does not lead out of it: for the kernel there is nothing above it.
- **A permission is a value with an owner.** `Folder`, `Screen`, `End` of a channel and the others are [opaque types](../docs/modules.md#opaque-types) in a sealed
  module, and each has a drop function that gives it back to the kernel. So you lend a permission with `&` and give it away with a move, and the compiler checks both.
- **Safe code can hold permissions**, and use them. `apps/shell/run.slarp` starts all your programs, and is safe code.
- **If an app does something that the hardware does not allow, the app ends.** The kernel prints the reason, because each
  [reason to stop](../docs/freestanding.md#when-it-stops) has its own instruction.

[`apps/muziekkamer/`](apps/muziekkamer/README.md) is a larger example. Everything except its keys, screen and sound output is safe code, and the tests
run that part without a machine.

For many small items, two apps can share memory with [a ring](../docs/os.md#streams) in it. `apps/ring.slarp` is a small example.

To connect the machine to your Tailscale network when it starts, see [`apps/tailnet/`](../apps/tailnet/README.md).

To add a program to the image, put it in `apps/`. If it needs more than keys, text and a folder, give that in `etc/gives`. Try it with
`./slarp check slarpos/apps/x.slarp` first.

## The kernel

The kernel is a loop on each core. It runs the app with the highest rank that can go on, and then handles the reason why that app stopped running: the timer, a
call, a key or a mistake. Nothing interrupts the kernel, and one value owns all its data. [Only one core has that value at a time](../docs/os.md#more-cores).

- The machine uses all four cores, or as many as `etc/cores` says: `echo 1 > etc/cores` and `restart`. A core that does not start is left out. `trycores`
  shows whether apps run at the same time, and keep their registers when they move to another core.
- Each app has its own page tables. An app gets memory when it first uses it, until the machine has none left.
- If a call has to wait, the kernel keeps it with its app, and tries it again when something changed.
- The kernel passes on a message when both sides are ready. If there is a permission in it, the receiver gets that and the sender no longer has it.
- Two apps can share memory, 2 MB at a time. `tryrings` tries a ring in it with another side that does everything wrong, and `tryrings time`
  compares a ring with a channel.
- Files are in memory. They come from the image at the start, and your changes are gone when the machine stops.
  There is room for 46 MB, in at most 4096 files and folders. The kernel stores them in pieces of 4 KB. So if an app writes too much, the kernel can answer that
  there is no room, and go on.
- The kernel loads a program in one go, so the file of a program has at most 16 parts and 8 MB. The two programs of the compiler are 0.5 MB each.

## Compile on SlarpOS

`slarp` starts two apps with a channel between them. `slarpc` is the front end of the compiler, and writes the IR. `native` is
[the back end](../docs/back-end.md#from-the-ir-to-a-program): it reads the IR and writes a program, with the runtime of `lib/runtime.ir` added. Both are the code of
[`src/`](../src), the same as everywhere.

For now `native` only makes apps on SlarpOS. The back end can make the kernel too, and the source of the kernel is in the image, but `native` has no option for that yet.

The tests compile most of the programs of [`tests/`](../tests) on SlarpOS and compare their output. They also let the compiler compile itself twice.

## Tests

`./slarpos/build.slarp test`, or `./nob.slarp os-test`, starts the machine for each file in `tests/`, types the text after the prompts and compares all output.
`tests/desktop.slarp` is a person and two agents on the desktop, over a network and `mcp.slarp`.
That one needs QEMU 11.2 or later. An older one has no Ethernet port for this Pi, and then the test says `NOT PLAYED` and does not fail.
Add a word to play only the files with that word in their name. The top of `test.slarp` describes the format of these files.

The emulator has no sound over HDMI, so there the clock takes the place of the chip that would play it. The rest is the same. `@sound 440` in a session stops the
machine, reads the sound for the screen from its memory, and checks that it is a tone of 440 Hz without a gap. `tests/sound-test.slarp` runs the driver with
simulated registers, and compares what it writes there with what Linux writes. `tests/ring-test.slarp` has a ring between two threads of your computer. `tests/rules-test.slarp` has programs that the compiler has to refuse, such as one that
uses the kernel after giving it back.

If you change the picture on the screen on purpose, look at `build/slarpos/screen.ppm`, and put the number from the message in the session.

## What is missing

- Tests on a real Raspberry Pi. We tried SlarpOS on one by hand, with a kernel that LLVM made: the network, compiling, `cube` and `diag`. We did not
  try [sound](../docs/os.md#sound), more than one core, the watchdog, or the restart after a kernel that stops. The kernel that Slarp makes now
  [has not run there yet](../docs/os.md#on-a-real-raspberry-pi-4).
- A disk and USB. So keys only come over the serial port or the network.
- Sound of two apps at the same time, and sound of the headphone jack. One app plays, and the next one gets the answer that the sound is busy.
- MCP on the machine itself. The server is a program on your computer.
- The contents of a program that draws by itself, such as `cube`, in the picture that an agent or a terminal gets. They only see its window.
- A driver that uses a ring, and lists of what to draw in shared memory. The kernel copies each picture that an app makes.
- Protection of `bin` and `etc`. A program can write in the folder where you start it, so also in those if you start it in `/`.
- A way to go on when the memory is full. If an app asks for more than there is, the app ends. If the kernel had none left, the machine would stop, so there is a
  limit on the memory that an app can make the kernel use.
