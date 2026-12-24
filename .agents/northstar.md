# Where Slarp is going

This is the shape of the idea now. It is not a law. What the user asks goes first, and the rules in `AGENTS.md` hold whatever is here.
If your work shows that something here is wrong, or that there is a better way, say so. When the user agrees, change this file and
`docs/os.md` together.

## The north star

An operating system in Slarp that runs several apps at once on a Raspberry Pi 4. One of the apps is a fantasy console in the style of the first PlayStation:
textured triangles, 320 by 240 pixels, and fixed limits. It is a machine of its own with its own games, and not an emulator of a PlayStation.

That system can make itself. You change the kernel on the Pi, compile it there and start it, without another computer. After the firmware of the Pi
there is nothing but Slarp.

So LLVM goes in the end, also for programs on macOS and Linux. `slarpos/native/` is the start of what comes instead: a back end in Slarp that writes programs
itself. Until that can do everything LLVM stays, and is the second opinion on what it makes.

For now all of it runs in QEMU, as `raspi4b`. Programs made for Linux do not have to work.

The console is the test of the rest. It needs an app that starts another, permissions, messages, time that is shared well, and safe code that is fast.

## The design to get there

`docs/os.md` has the reasons, the pictures and the numbers. In short:

- **Kernel.** Small, with one event loop and interrupts off. To run an app is an ordinary call that returns what happened: the timer, a syscall or a fault.
  So the kernel is an ordinary Slarp program, with one owner for its state.
- **Trust.** Assembler, page tables, raw memory and rings are in sealed modules. All other code of the kernel is safe Slarp. Apps are kept in by page tables.
- **Apps are actors.** An app has only what the one that started it gave it, and never more than that one has. The kernel gives back all it held when it stops.
- **Talking.** Messages for control, where the sender waits. Flags for "something happened". Rings in shared memory for many small items.
- **Time.** The highest rank that can run goes first, at once. The same rank takes turns.
- **Frames.** A game writes a list of what to draw in shared memory and sends one message for a frame. The renderer is an app, and the only one with the screen. It checks
  each command, because the game can still write in the list.
- **Drivers.** Small ones in the kernel: serial port, timer, screen. Large ones are apps: USB, network.
- **More cores.** One first. Later a loop on each, with one lock around the kernel.

## How sure is it

| | |
| --- | --- |
| Works in the emulator, in `slarpos/` | The loop, turns and ranks, faults, page tables, permissions, messages, apps as files, a screen, a shell, the compiler on top of it |
| Only on paper | Shared memory: rings, and lists for a renderer that is an app. More cores |
| Never seen | A real Raspberry Pi. No number in the design is a time on one |
| Open | `docs/os.md#open-questions` |

SlarpOS is in `slarpos/`, and `slarpos/README.md` says how to run, test and change it. `docs/os.md#what-there-is` has where it is not like the
design: above all, an app draws its own picture and the kernel copies it. What comes next is in `docs/os.md#the-order`: SlarpOS makes
its own kernel, and then LLVM goes.
