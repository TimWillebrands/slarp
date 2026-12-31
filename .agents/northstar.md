# Where Slarp is going

This is the current idea, and it can change. What the user asks goes first, and the rules in `AGENTS.md` go before this file.
If your work shows that something here is wrong, or that there is a better way, say so. When the user agrees, change this file and
`docs/os.md` together.

## The north star

An operating system in Slarp that runs several apps at once on a Raspberry Pi 4. One of the apps is a fantasy console in the style of the first PlayStation:
textured triangles, 320 by 240 pixels, and fixed limits. It is a new machine with its own games, and not an emulator of a PlayStation.

That system can make itself. You change the kernel on the Pi, compile it there and start it, without another computer. Everything that runs after the
firmware of the Pi is Slarp.

So Slarp needs no other compiler, assembler or linker, also not on macOS and Linux. The back end in `src/native/` writes programs itself. Where a system asks for a C
library, a program uses as little of it as it can: none on Linux, unless it registers a function that `runtime/linux.slarp` does not have.

For now we run it in QEMU, as `raspi4b`. Programs made for Linux do not have to work.

People and agents use it together: it is an operating system for agents first. Each has a seat on the same desktop, over the network, over MCP or at
the machine. An app gives the desktop data, not a picture, so both can use it without more work. The desktop has no mouse, only keys.

The console tests the rest of the system. It needs an app that starts another, permissions, messages, processor time that is shared well, and safe code that is fast.

## The design to get there

`docs/os.md` has the reasons, the diagrams and the numbers. In short:

- **Kernel.** Small, with one event loop and interrupts off. To run an app is an ordinary call that returns what happened: the timer, a syscall or a fault.
  So the kernel is an ordinary Slarp program, with one owner for its state.
- **Trust.** Assembler, page tables, raw memory and rings are in sealed modules. All other code of the kernel is safe Slarp. Page tables isolate the apps.
- **Apps are actors.** An app has only what the app that started it gave it, and that is never more than the starter has. When an app stops, the
  kernel gives back all it held.
- **Communication.** Messages for control, where the sender waits. Flags for "something happened". Rings in shared memory for many small items.
- **Time.** The app with the highest rank that can run goes first, at once. Apps of the same rank take turns.
- **Frames.** A game writes a list of what to draw in shared memory and sends one message for a frame. The renderer is an app, and the only one with the screen. It checks
  each command, because the game can still write in the list.
- **Drivers.** Small ones in the kernel: serial port, timer, screen. Large ones are apps: USB, network.
- **Network.** An agent on another computer works on SlarpOS over Ethernet, and can replace the kernel. That is the only way to reach the real Pi,
  which has no screen, keyboard or serial cable. With `apps/tailnet` it is on a tailnet too, so the agent can be anywhere. So every failure has to end
  in a restart, with a kernel that an agent can reach.
- **Agents.** An agent is a user of the desktop, and the person there sees what it does and can pause it. That is an agreement and not a lock: whoever
  has the key can do everything. A permission for each agent is an open question.
- **More cores.** A loop on each, and one lock around the kernel. That lock is a value that owns all data of the kernel, so the compiler refuses
  code that uses it without the lock.

## How sure is it

| | |
| --- | --- |
| Works in the emulator, in `slarpos/` | The loop on four cores, turns and ranks, faults, page tables, permissions, messages, shared memory with a ring in it, apps as files, a screen, a shell, the compiler on top of it, a desktop for a person and agents |
| Only on paper | A driver that uses such a ring, and lists for a renderer that is an app |
| Worked on a real Pi 4, tried by hand with a kernel that LLVM made | The network, compiling and running there, another kernel in place of this one, a picture on a screen |
| Not tried on a real Pi | More than one core, the kernel from Slarp's own back end, and the desktop. They run in the emulator |
| Never measured | The times in the design, on a real Pi |
| Open | `docs/os.md#open-questions` |

SlarpOS is in `slarpos/`, and `slarpos/README.md` says how to run, test and change it. `docs/os.md#what-there-is` lists where it differs from the
design. The main difference is that an app draws its own picture and the kernel copies it. What comes next is in `docs/os.md#the-order`: SlarpOS makes
its own kernel.
