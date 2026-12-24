# An operating system

This is the design of the operating system that Slarp is meant for. It is the shape of the idea now, and not a law. Nothing of it is in
this repository yet. Prototypes showed that the main ideas work, and [what was tried](#what-was-tried) says how far that goes.
What a program without a system under it needs from the language is in [Without an operating system](freestanding.md). The diagrams
are in [`os.drawio`](os.drawio), a page for each. After a change there, export the image again.

It should run several apps at once on a Raspberry Pi 4. One of them is [a fantasy console](#a-fantasy-console) in the style of the first
PlayStation. For now the Pi is an emulator. It does not have to run programs made for Linux.

## In short

| Decision | Because |
| --- | --- |
| A small kernel, with one event loop | It stays an ordinary Slarp program, with one owner for all of its state |
| No interrupts while the kernel runs | Nothing changes behind the back of the ownership rules |
| Safe Slarp around a small trusted core | The checker looks after most of the kernel, and there is little to read with care |
| Apps are actors that only have what they were given | There is no user who may do everything |
| Messages for control, shared rings for streams | A message is simple, a ring needs no kernel for each item |
| The highest rank that can run goes first | A frame is on time, whatever else runs |
| A frame is one list of what to draw, and one message | The kernel has work once a frame, and not for each triangle |
| Small drivers in the kernel, large ones as an app | What is large breaks more often, and an app can be started again |
| One core first, then a loop on each | Apps run at the same time, and the kernel still never does |

## The parts

![The apps init, usb driver, shell, renderer and game are above the kernel. Shell starts the last two, and game sends renderer a list once a frame. In the kernel an event loop uses the kernel tables and the small drivers, and those use the trusted core, which is all that touches the Raspberry Pi 4.](os-parts.png)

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
(deftype App [registers (Ptr Int) rank Int ready Bool])
(deftype Slot Free (Busy [App]))

(defn next-event [registers]
  (let [why (enter-user registers)
        class (bit-and (bit-shift-right why 26) 63)]
    (cond (= why 0) (Event.Timer)
          (= class 0x15) (Event.Syscall (bit-and why 0xFFFF))
          (Event.Fault class))))

(defn rank-of [slot]
  (match-ref slot
    (Slot.Busy app) (if @(App.ready app) @(App.rank app) -1)
    (Slot.Free) -1))

; the highest rank that can run. Of the same rank it is the first one after `last`.
; App 0 has the lowest rank and lets the processor sleep, so there is always one
(defn choose [slots last]
  (let [n (Array.length slots) best 0 rank -1 i 1]
    (do (while (<= i n)
          (let [k (mod (+ last i) n) r (rank-of (Array.nth slots k))]
            (do (when (> r rank) (do (set! best k) (set! rank r)))
                (set! i (+ i 1)))))
        best)))

; look in the permissions of an app and do what it asks. That can make others ready
(sig answer (Fn [(Array Slot) Int Int] (Array Slot)))
(defn answer [slots app call] slots)
; make those ready whose moment has come, and set the timer again
(sig wake (Fn [(Array Slot)] (Array Slot)))
(defn wake [slots] slots)

(sig run (Fn [(Array Slot)] Unit))
(defn run [apps]
  (let [slots apps now 0]
    (while true
      (match (match-ref (Array.nth &slots now)
               (Slot.Busy app) (next-event @(App.registers app))
               (Slot.Free) (Event.Timer))
        (Event.Timer) (do (set! slots (wake slots))
                          (set! now (choose &slots now)))
        ; the same one goes on, unless a higher rank can run now
        (Event.Syscall call) (do (set! slots (answer slots now call))
                                 (set! now (choose &slots (- now 1))))
        ; this drops the app
        (Event.Fault class) (do (set! slots (Array.aset slots now (Slot.Free)))
                                (set! now (choose &slots now)))))))
```

![App a does a syscall and goes on, until its time is up. App b is an endless loop, and the timer ends its turn too. App c faults, and the kernel drops it with all it held. Then a goes on where it stopped.](os-turns.png)

These three have the same rank.

- **An app does not have to cooperate.** The timer interrupts it wherever it is. Its registers are kept, so it does not notice.
- **The kernel is never interrupted.** An interrupt that comes while it runs waits until it enters an app. So no code in the
  kernel has to expect that something else changes its data.
- **That is also why there is no handler that works on kernel data.** A global [cannot own anything](syntax.md#top-level), so a handler
  could not even reach the array of apps.
- **Waiting costs nothing.** An app that waits for a key, a message or a moment is skipped. The timer is set to
  the first moment that somebody waits for. When all of them wait, the processor sleeps.
- **The kernel has no floats.** So the floating-point registers of an app only have to be kept when another app goes on, and not at each syscall.

The price is that long work in the kernel holds up everything. So what takes long has to be cut into steps, or be an app.

An app has one thread at first. The kernel could give it more, but the checker knows nothing of threads that share data.

## Who goes first

Each app has a rank. The highest one that can run goes first, and apps of the same rank take turns of 20 ms.

- **It goes at once.** When a message, a flag or the timer makes a higher one ready, that does not wait for the end of a turn.
- **Who starts an app gives it its rank**, and never one above its own.
- **An app that others call is above them.** So the renderer is above the game. Otherwise the game waits for the renderer, while an app with
  a rank between them keeps the renderer from its work.
- **A high rank is trust.** An app that never waits holds up all that are below it.

This is one second in a prototype. A game needs 1 ms for each frame and its renderer 4 ms, and two other apps never stop. None of them did real work, they only
counted for that long:

| Rule | Frames | Too late | Slowest frame |
| --- | --- | --- | --- |
| Everybody takes turns of 20 ms | 12 | 12 | 84.2 ms |
| Ranks | 60 | 0 | 5.0 ms |

With only turns, the game first waits for both others, and then the renderer does so again.

## Apps are actors

An app has its own state, shares nothing unless both sides agreed to it, and talks through messages.

    init           everything, when the system starts
    |-- usb        the usb chip
    `-- shell      screen, keys, files
        |-- renderer   screen
        `-- game       keys, and a channel to the renderer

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
  is a [move](ownership.md#move), but between apps. What goes to and fro all the time does not move: see [frames](#frames).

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

## Frames

At 60 frames a second there are 16.7 ms for each. Two things would take too much of that: to ask the kernel for every small thing, and to
move large things. So a game writes a list of what to draw, in memory that it shares with the renderer, and sends one message:

    game       write list 1 --.  write list 2 --.  write list 1 --.
    renderer                  `- draw list 1    `- draw list 2    `- ...

- **The message says "this one is yours now".** The renderer takes it when it is done with the list before, so then that one is free again.
- **There are two lists, and two or three pictures, and they stay where they are.** To move a picture of 1920 by 1080 between apps is
  2025 pages. With what a page costs in Atmosphere, that would be about 2.7 ms at 1.5 GHz.
- **"Yours now" is a promise and not a wall.** The game can still write in the list. So the renderer copies each command out, checks it, and draws
  after that. A bad game makes an ugly picture, and nothing worse.
- **Only the renderer has the screen.** When it uses the graphics chip one day, no game has to change.

An app that makes its own pixels does the same with pictures instead of lists.

One message for a frame costs nearly nothing. seL4 [needs about 850 cycles](https://sel4.systems/performance.html) for a message and its answer,
on a processor that is much like this one. Three of those for each frame are 0.01% of a core. One for each of 10,000 triangles
would be a third of it.

## Drivers

Safe code cannot break memory. It can still stop on a bad index, or loop forever.

| | In the kernel, as safe Slarp | As an app |
| --- | --- | --- |
| It stops on an error | The whole system stops | It is started again |
| It loops forever | The whole system hangs | The others go on |
| To use it | A function call | A message |

So the large ones, such as USB and network, are apps. The small ones are in the kernel: serial port, timer, screen. There is little
in them that can go wrong. The one for the screen only asks for its memory, and an app with that permission draws in it.

## A fantasy console

This is the app that all of the above has to be good enough for. It is not an emulator of a PlayStation. It is a machine of its own that never existed,
and it plays games that are made for it. The look comes from the limits. These are a first guess:

| | |
| --- | --- |
| Picture | 320 by 240, with 15 bits for a colour |
| Memory | 2 MB for the game, and 1 MB for pictures and textures |
| Textures | Small, with 16 or 256 colours |
| What is in front | No depth buffer. The game puts its triangles in order, from far to near |

This fits, because [a PlayStation worked like that too](https://psx-spx.consoledev.net/graphicsprocessingunitgpu/): a game made a list in memory, in order of depth, and another chip went
through it. Here the renderer is that chip.

A renderer in safe Slarp, which checks each index and uses no floats, drew such pictures in the emulator:

| Triangles | Pixels drawn | Instructions to make the list | Instructions to draw it |
| --- | --- | --- | --- |
| 496 | 48,346 | 0.2 million | 3.2 million |
| 864 | 101,415 | 0.4 million | 5.9 million |
| 3024 | 412,717 | 1.7 million | 22.2 million |

If a core did one instruction in each cycle, at 1.5 GHz and 60 frames a second, the second row would take a quarter of it and the last one nearly all. A
real Pi can be better or worse than that, because it has to wait for memory.

The way there:

1. **[Uxn](https://wiki.xxiivv.com/site/varvara.html).** A small virtual machine with 64 KB of memory. Its interpreter in safe Slarp keeps a game inside without help from the
   hardware, and can return to the loop after 10,000 instructions. So there can be games before there are page tables.
2. **The renderer as an app**, with the lists and pictures of [frames](#frames).
3. **The console**: games that start, stop and get keys. Sound comes later.
4. **A renderer for each core**, each with its own strip of the picture and the same list to read. No app needs a second thread for that.
5. **The graphics chip.** It has [page tables of its own](https://docs.kernel.org/gpu/v3d.html), and the trusted core has to set those. This needs a real Pi.

The firmware of the Pi gives a piece of memory that is the screen, so nothing before the last step needs a driver for that chip.
Keys come over the serial port at first. The USB ports of a real Pi 4 are behind a chip of their own, and that takes a large driver. The emulator
can have a chip of that kind too.

## More cores

One core comes first. After that each core gets a loop of its own, with one lock around the kernel. A core takes the lock when something
happened, and gives it back when it enters an app. So apps run at the same time, and the kernel never does. Its code stays
as it is, and still nothing changes behind its back.

A renderer has the most to gain. The lock costs little as long as apps seldom need the kernel, and [frames](#frames) make sure of that.

## What was tried

Prototypes, that are not in this repository. Each is an image of less than 10 KB, in Slarp with about 150 lines of assembler, and
ran in `qemu-system-aarch64 -M raspi4b`, version 11.2.

| It showed that | Seen |
| --- | --- |
| Slarp runs without a system | Arrays, closures and drop functions work, with an allocator of its own |
| The loop works | Three apps. One run had 6 timer interrupts, 5038 syscalls and a fault |
| An app cannot keep the processor | An endless loop was interrupted each 20 ms |
| An app that faults is dropped | Its drop function ran, and the other two went on |
| A syscall is small | 89 instructions, there and back |
| Frames can be on time next to busy apps | [60 of 60](#who-goes-first) with ranks |
| Safe Slarp can draw in that style | Up to 3024 [triangles with textures](#a-fantasy-console) |
| It can be a test | The kernel ends the emulator with an exit code. The run with three apps takes 0.2 seconds |

Not tried yet:

- **A real Raspberry Pi.** The emulator counts instructions, and not the time that they take. It also does not show most mistakes with caches and
  the order of memory.
- **Page tables.** The apps could reach all memory.
- **Drawing in an app.** The renderer ran in the kernel. The game and renderer in the test of ranks only counted, for as long as real ones might work.
- **Messages with something in them**, permissions, rings, and more than one core.
- **Floats in apps.** Their registers were not kept.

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

- **The state of the kernel with more cores.** It has one owner. How does it get from core to core, in a way that the checker can follow?
- **What a game comes as.** Machine code behind page tables is the fastest. WebAssembly in an interpreter runs on any processor and keeps a game inside
  without page tables, but it is slower. [WASM-4](https://wasm4.org/docs/) would be a small way to try that: 160 by 160 pixels and four colours.
- **An app with a high rank that never waits.** It could get a limit for the time that it may use, but who sets that?
- **No memory left.** Now `Array.push-back` stops the program. A kernel should refuse the app that asked.
- **Taking back.** Can `shell` take the screen away from a renderer that still runs, and from all that the renderer gave it to?
- **Devices that write to memory by themselves.** A driver as an app has page tables around it, but its device may not. What does the Pi 4 have for that?
- **Code that is in the image of the kernel and runs as an app.** It cannot use the allocator of the kernel, because
  the timer can stop it halfway. This is only a question until apps are files of their own.
- **The proof.** Which part of the kernel is worth a model in Lean first? The tables of permissions are small, and matter most.

## The order

1. The first three things that it [needs from Slarp](#what-it-needs-from-slarp)
2. The loop, with serial port and screen, and a test in the emulator that CI runs
3. Uxn, with keys over the serial port
4. Several apps, with ranks, permissions and messages
5. Page tables, and apps as files
6. The renderer as an app, and the first game of the console
7. More cores
8. USB and rings
9. Sound, and the graphics chip

Only the last one needs a real Raspberry Pi 4. The emulator [has no PWM](https://www.qemu.org/docs/master/system/arm/raspi.html), which makes the sound of the headphone jack, and no graphics chip. But all of it is for
a real one, and trying that earlier finds mistakes earlier.

## Where this comes from

| System | What it has in common with this design |
| --- | --- |
| [seL4](https://sel4.systems/About/seL4-whitepaper.pdf) | Interrupts are off in the kernel, authority is only what you hold, a first process starts with all of it |
| [Atmosphere](https://mars-research.github.io/doc/2025-sosp-atmo.pdf) | The same kind of kernel in Rust, with a proof. More cores with one lock, and rings between apps |
| [Asterinas](https://arxiv.org/abs/2506.03876) | A small part may do unsafe things, all other code of the kernel is safe |
| [safeL4](https://arxiv.org/abs/2610.35999) | References of a safe language as permissions |
| [Hubris](https://hubris.oxide.computer/reference/) | An interrupt reaches a driver as a flag, and a supervisor that is not in the kernel starts it again |
| [PlayStation](https://www.copetti.org/writings/consoles/playstation/) | A list of what to draw, in order of depth, for a part that does nothing else |
