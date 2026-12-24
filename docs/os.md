# An operating system

This is the design of the operating system that Slarp is meant for. It is a plan: nothing of it is in
this repository yet. A prototype showed that the main ideas work, and [what was tried](#what-was-tried) says how far that goes.
What a program without a system under it needs from the language is in [Without an operating system](freestanding.md). The diagrams
are in [`os.drawio`](os.drawio), a page for each. After a change there, export the image again.

It should run several apps at once on a Raspberry Pi 4, and one of them should be a fantasy console. For
now that is a Pi in an emulator. It does not have to run programs made for Linux.

## In short

| Decision | Because |
| --- | --- |
| A small kernel, with one event loop | It stays an ordinary Slarp program, with one owner for all of its state |
| No interrupts while the kernel runs | Nothing changes behind the back of the ownership rules |
| Safe Slarp around a small trusted core | The checker looks after most of the kernel, and there is little to read with care |
| Apps are actors that only have what they were given | There is no user who may do everything |
| Messages for control, shared rings for streams | A message is simple, a ring needs no kernel for each item |
| Small drivers in the kernel, large ones as an app | This one is a [proposal](#drivers) |

## The parts

![The apps init, usb driver, shell and game are above the kernel. In the kernel an event loop uses the kernel tables and the small drivers, and those use the trusted core, which is all that touches the Raspberry Pi 4.](os-parts.png)

| Part | Kept in its place by | You have to trust it |
| --- | --- | --- |
| Trusted core: `asm`, page tables, raw memory, rings | Nothing. It is in [sealed modules](modules.md#sealed) | Yes |
| The rest of the kernel, with the small drivers | The compiler, as [safe code](c.md#safe-code) | Not with memory. It can still stop or hang the system |
| Apps | Page tables, once there are any | No |

The compiler can only vouch for what it compiled. So an app gets walls made by the hardware, whatever language it is in.
All of this also trusts the compiler itself. [The proof](ownership.md#is-it-true) covers arrays, references and
locals, but not data types, closures or raw pointers.

## One loop

To run an app is an ordinary call. It returns when something happened:

```clojure
(include "core.slarp")
; the allocator of the kernel
(register alloc (Fn [Int] (Ptr Byte)) "kernel_alloc")
(register dealloc (Fn [(Ptr Byte)] Unit) "kernel_free")
; in assembler: run an app until something happens
(register enter-user (Fn [(Ptr Int)] Int) "enter_user")

(deftype Event Timer (Syscall [Int]) (Fault [Int]))
(deftype App [name (Array Byte) registers (Ptr Int)])
(deftype Slot Free (Busy [App]))
(deftype Next Same Other Gone)

(defn next-event [registers]
  (let [why (enter-user registers)
        class (bit-and (bit-shift-right why 26) 63)]
    (cond (= why 0) (Event.Timer)
          (= class 0x15) (Event.Syscall (bit-and why 0xFFFF))
          (Event.Fault class))))

; look in its permissions, and do what it asks
(sig answer (Fn [(Ref App) Int] Unit))
(defn answer [app call] ())

(defn turn [app]
  (match (next-event @(App.registers app))
    (Event.Timer) (Next.Other)
    (Event.Syscall call) (do (answer app call) (Next.Same))
    (Event.Fault class) (Next.Gone)))

(sig run (Fn [(Array Slot)] Unit))
(defn run [apps]
  (let [slots apps now 0]
    (while true
      (match (match-ref (Array.nth &slots now)
               (Slot.Busy app) (turn app)
               (Slot.Free) (Next.Other))
        (Next.Same) ()
        (Next.Other) (set! now (mod (+ now 1) (Array.length &slots)))
        ; this drops the app
        (Next.Gone) (set! slots (Array.aset slots now (Slot.Free)))))))
```

![App a does a syscall and goes on, until its time is up. App b is an endless loop, and the timer ends its turn too. App c faults, and the kernel drops it with all it held. Then a goes on where it stopped.](os-turns.png)

- **An app does not have to cooperate.** The timer interrupts it wherever it is. Its registers are kept, so it does not notice.
- **The kernel is never interrupted.** An interrupt that comes while it runs waits until it enters an app. So no code in the
  kernel has to expect that something else changes its data.
- **That is also why there is no handler that works on kernel data.** A global [cannot own anything](syntax.md#top-level), so a handler
  could not even reach the array of apps.
- **Waiting costs nothing.** An app that waits for a key, a message or a moment is skipped. The timer is set to
  the first moment that somebody waits for. When all of them wait, the processor sleeps.

The price is that long work in the kernel holds up everything. So what takes long has to be cut into steps, or be an app.

An app has one thread at first. The kernel could give it more, but the checker knows nothing of threads that share data.

## Apps are actors

An app has its own state, shares nothing unless both sides agreed to it, and talks through messages.

    init           everything, when the system starts
    |-- usb        the usb chip
    `-- shell      screen, keys, files
        `-- game   screen, keys

- **An app starts another one with what it has itself, or less.** `Files` in [`std/system.slarp`](../std/system.slarp) already
  works like that: from one comes a narrower one, never a wider one.
- **Privilege is a set, not a ladder.** `usb` is not above or below `game`. It has other things.
- **The kernel is not the highest actor.** It delivers, and checks permissions. It wants nothing for itself.
- **When an app ends, the one that started it hears of it**, and can start it again.

An app only has a number for each thing that it may use. The thing itself is in the table of that app in the kernel. So
an app cannot make a permission up, and when the app is dropped, its table goes with it, and
[the drop functions](ownership.md#run-code-when-a-value-is-dropped) give back what it had.

What two apps use, such as a channel, has no two owners in Slarp. It is in a table of the kernel, and the
tables of the apps have its place there. A place that is used again gets a new generation number, so that an old permission does
not work for what is there now.

## Messages

A channel is between two apps, and to have it is the permission to use it. There is no bus on which everybody can call everybody.

- **The sender waits** until the receiver takes the message. So the kernel keeps no queue that can fill up.
- **A flag** says that something happened, for who cannot wait. Raising it twice is the same as raising it once.
- **A large thing is given away and not copied.** Its memory moves to the other app, and the sender cannot reach it any more. That
  is a [move](ownership.md#move), but between apps.

## Streams

For many small items a message each is slow. Then two apps share a ring, and the kernel only wakes up who sleeps.

![The usb driver pushes two keys into a ring in shared memory and raises a flag if the shell sleeps. The kernel wakes the shell, which takes all there is, decides who is in front, and sends the key to the game as a message.](os-streams.png)

Each side has a mark of its own in the ring, and those say what was read. Nobody confirms anything.
What happens when it is full depends on the stream:

| Stream | When the ring is full |
| --- | --- |
| Disk | The sender waits |
| Network | Packets are lost |
| Mouse | Movements are added up |
| Gamepad | It needs no ring. One word says which buttons are down now |

- Two apps that write in the same memory is something the checker cannot approve. So the ring is in the trusted core, and safe code only
  has `push` and `pop`.
- `pop` copies an item out before anybody looks at it. The other side could still change it in the ring.
- Keys go through `shell`, which gives them to the app in front. Otherwise each app with that stream could
  read what you type in another.

Messages come first. Rings can wait until a disk or a network needs them: a few thousand events a second fit in messages.

## Drivers

Safe code cannot break memory. It can still stop on a bad index, or loop forever.

| | In the kernel, as safe Slarp | As an app |
| --- | --- | --- |
| It stops on an error | The whole system stops | It is started again |
| It loops forever | The whole system hangs | The others go on |
| To use it | A function call | A message |

The proposal is to have the small ones in the kernel: serial port, timer, screen. The large ones, such as USB and
network, become apps.

## A fantasy console

The firmware of the Pi gives a piece of memory that is the screen, so this needs no driver for the graphics chip.

1. [Uxn](https://wiki.xxiivv.com/site/varvara.html) first. It is a small virtual machine with 64 KB of memory.
2. [WASM-4](https://wasm4.org/docs/) later: 160 by 160 pixels, four colours, and games of at most 64 KB. It needs an interpreter for WebAssembly.

An interpreter in safe Slarp keeps a game inside without help from the hardware. It can also count: run 10,000
instructions, and return to the loop. So games can come before page tables, and a game that hangs does not hang the system.

Keys come over the serial port at first. The USB ports of a real Pi 4 are behind a chip of their own, and that takes a large driver.

## What was tried

The prototype is an image of 7 KB: about 130 lines of Slarp and 145 of assembler. It ran in `qemu-system-aarch64 -M raspi4b`, version 11.2.

| It showed that | Seen |
| --- | --- |
| Slarp runs without a system | Arrays, closures and drop functions work, with an allocator of its own |
| The loop works | Three apps. One run had 6 timer interrupts, 5038 syscalls and a fault |
| An app cannot keep the processor | An endless loop was interrupted each 20 ms |
| An app that faults is dropped | Its drop function ran, and the other two went on |
| A screen is close | 160 by 160 pixels in four colours, in about 50 lines |
| It can be a test | The kernel ends the emulator with an exit code. All of it takes 0.2 seconds |

Not tried yet:

- A real Raspberry Pi. The emulator does not show most mistakes with caches and the order of memory.
- Page tables. The apps in the prototype could reach all memory.
- Messages, permissions, rings, and more than one core.

## What it needs from Slarp

[Not there yet](freestanding.md#not-there-yet) lists what is missing for a kernel. Most of that goes away with the first of these:

1. **Assembler at the top level.** The start of the kernel, the table of vectors and `enter_user` can then be in a Slarp file. MLIR has this
   as `llvm.module_asm`, and that works with the steps that `slarp com` takes. A section or `naked` on a `func.func` does not: it
   disappears without a message.
2. **Alignment for a `static`.** A page table has to be at a multiple of 4096.
3. **A target for `slarp com`** that gives an image for the Pi. This needs `lld`, which is not a part of `brew install llvm`.
4. **A part of `core.slarp` without a system**, so that a kernel does not register `open` and `creat`.
5. **A trap that says why.** A bad index and no memory left are now the same `brk #1`.

## Open questions

- **More cores.** Each core can have a loop of its own, with one lock around the kernel. But how does the state of the kernel, which has
  one owner, get from core to core?
- **No memory left.** Now `Array.push-back` stops the program. A kernel should refuse the app that asked.
- **Taking back.** Can `shell` take the screen away from a game that still runs, and from all that the game gave it to?
- **Devices that write to memory by themselves.** A driver as an app has page tables around it, but its device may not. What does the Pi 4 have for that?
- **Code that is in the image of the kernel and runs as an app.** It cannot use the allocator of the kernel, because
  the timer can stop it halfway. This is only a question until apps are files of their own.
- **The proof.** Which part of the kernel is worth a model in Lean first? The tables of permissions are small, and matter most.

## The order

1. The first three things that it [needs from Slarp](#what-it-needs-from-slarp)
2. The loop, with serial port and screen, and a test in the emulator that CI runs
3. Uxn, with keys over the serial port
4. Several apps, with permissions and messages
5. Page tables, and apps as files
6. USB, rings, sound, WASM-4
7. A real Raspberry Pi 4. Nothing before this needs one, but trying it earlier finds mistakes earlier

## Where this comes from

| System | What it has in common with this design |
| --- | --- |
| [seL4](https://sel4.systems/About/seL4-whitepaper.pdf) | Interrupts are off in the kernel, authority is only what you hold, a first process starts with all of it |
| [Atmosphere](https://mars-research.github.io/doc/2025-sosp-atmo.pdf) | The same kind of kernel in Rust, with a proof. More cores with one lock, and rings between apps |
| [Asterinas](https://arxiv.org/abs/2506.03876) | A small part may do unsafe things, all other code of the kernel is safe |
| [safeL4](https://arxiv.org/abs/2610.35999) | References of a safe language as permissions |
| [Hubris](https://hubris.oxide.computer/reference/) | An interrupt reaches a driver as a flag, and a supervisor that is not in the kernel starts it again |
