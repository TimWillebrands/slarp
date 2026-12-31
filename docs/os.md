# An operating system

This is the current design of the operating system that Slarp is meant for, and it can still change. A first version is in
[`slarpos/`](../slarpos): a kernel, a shell, and the compiler, which runs on it. For how much of the design it has, and where it
differs, see [What there is](#what-there-is).
For what a program needs from the language if there is no system, see [Without an operating system](freestanding.md). The diagrams
are in [`os.drawio`](os.drawio), with a page for each. If you change one, export its image again.

The system should run several apps at once on a Raspberry Pi 4. One of them is [a fantasy console](#a-fantasy-console) in the style of the first
PlayStation. For now we mostly use an emulator of the Pi. The system does not have to run programs made for Linux.

It should also be able to [make itself](#without-llvm): you change the kernel on the Pi, compile it there and start it. Everything that runs after the
firmware of the Pi is then Slarp.

## In short

| Decision | Because |
| --- | --- |
| A small kernel, with one event loop | It stays an ordinary Slarp program, with one owner for all of its state |
| No interrupts while the kernel runs | No other code changes data that the ownership rules cannot see |
| Safe Slarp around a small trusted core | The compiler checks most of the kernel, and people only have to check a small part |
| Apps are actors that only have what they were given | There is no user who may do everything |
| Messages for control, shared rings for streams | A message is simple, and a ring does not need the kernel for each item |
| The highest rank that can run goes first | A frame is on time, whatever else runs |
| A frame is one list of what to draw, and one message | The kernel has work once a frame, and not for each triangle |
| Small drivers in the kernel, large ones as an app | A large driver breaks more often, and an app can be started again |
| A loop on each core, and one kernel that they pass on | Apps run at the same time, but the kernel still runs on one core at a time |

## The parts

![The apps init, usb driver, shell, renderer and game are above the kernel. Shell starts the last two, and game sends renderer a list once a frame. In the kernel an event loop uses the kernel tables and the small drivers, and those use the trusted core, which is all that touches the Raspberry Pi 4.](os-parts.png)

| Part | Protected by | You have to trust it |
| --- | --- | --- |
| Trusted core: `asm`, page tables, raw memory, rings | Nothing. It is in [sealed modules](modules.md#sealed) | Yes |
| The rest of the kernel, with the small drivers | The compiler, as [safe code](safe-code.md) | Not with memory. It can still stop or hang the system |
| Apps | Page tables | No |

The compiler can only check code that it compiles. So the hardware isolates the apps, whatever language they are written in.
The whole design also trusts the compiler itself. [The proof](ownership.md#is-it-true) covers arrays, references and
locals, but not data types, closures or raw pointers.

## One loop

For the kernel, running an app is an ordinary call. The call returns when something happened:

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

The three apps in this picture have the same rank.

- **An app does not have to cooperate.** The timer interrupts it wherever it is. The kernel keeps its registers, so the app does not notice.
- **The kernel is never interrupted.** An interrupt that comes while the kernel runs waits until the kernel enters an app. So no code in the
  kernel has to expect that something else changes its data.
- **No interrupt handler works on kernel data.** A global [cannot own anything](syntax.md#top-level), so a handler
  could not even reach the array of apps. The one handler that SlarpOS has says `(concurrent (interrupt arrive))`, and the compiler refuses it if it
  touches more than atomics.
- **Waiting costs nothing.** The kernel skips an app that waits for a key, a message or a moment. It sets the timer to
  the first moment that an app waits for. When all apps wait, the processor sleeps.
- **The kernel uses no floats and no vectors.** So it only has to save those registers of an app when another app goes on, and not at each syscall.
  `core.slarp` and `runtime/memory.slarp` are in the kernel too, so they use none either: they work on eight bytes at a time. `slarpos/build.slarp` checks each
  instruction of the kernel, and stops if one uses such a register.

The price is that long work in the kernel holds up everything. So long work has to be cut into steps, or done by an app.

An app has one thread. For more work at the same time you start another app, which the kernel can run on [another core](#more-cores).

## Who goes first

Each app has a rank. The app with the highest rank that can run goes first, and apps of the same rank take turns of 20 ms.

- **It goes at once.** When a message, a flag or the timer makes an app with a higher rank ready, that app does not wait for the end of a turn.
- **The app that starts another one gives it its rank**, and never one above its own.
- **An app that others call is above them.** So the renderer is above the game. Otherwise the game waits for the renderer, while an app with
  a rank between them keeps the renderer from its work.
- **A high rank is trust.** An app that never waits holds up all that are below it.

This table shows one second in a prototype. A game needs 1 ms for each frame and its renderer 4 ms, and two other apps never stop. None of them did real work: they only
counted for that long.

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
  works like that: you can make a narrower one from it, never a wider one.
- **Privilege is a set, not a ladder.** `usb` is not above or below `game`. It has other permissions.
- **The kernel is not the highest actor.** It only delivers messages and checks permissions.
- **When an app ends, the kernel tells the app that started it**, which can start it again.

An app only has a number for each permission. The permission itself is in the table of that app in the kernel, so
an app cannot make one up. When the kernel drops the app, it drops that table too, and
[the drop functions](ownership.md#run-code-when-a-value-is-dropped) release everything in it.

Something that two apps use, such as a channel, cannot have two owners in Slarp. So it is in a table of the kernel, and the
tables of the apps have its index. When the kernel reuses an index, it gives it a new generation number, so that an old permission does
not work for the new object.

## Messages

A channel connects two apps, and an app that has it may use it. There is no bus on which every app can call every other.

- **The sender waits** until the receiver takes the message. So the kernel keeps no queue that can fill up.
- **A flag** says that something happened, for a sender that cannot wait. Raising it twice is the same as raising it once.
- **A large thing is given away and not copied.** Its memory moves to the other app, and the sender cannot reach it any more. That
  is a [move](ownership.md#move), but between apps. Memory that both apps need all the time does not move: see [frames](#frames).

## Streams

One message for each item is slow if there are many small items. For those, two apps share a ring, and the kernel only wakes the side that sleeps.

![The usb driver pushes two keys into a ring in shared memory and raises a flag if the shell sleeps. The kernel wakes the shell, which takes all there is, decides who is in front, and sends the key to the game as a message.](os-streams.png)

Each side counts what it put in or took out, and writes that count where the other side can see it. So neither has to confirm anything.
What happens when the ring is full depends on the stream:

| Stream | When the ring is full |
| --- | --- |
| Disk | The sender waits |
| Network | Packets are lost |
| Mouse | Movements are added up |
| Gamepad | It needs no ring. One word says which buttons are down now |

- The compiler cannot check two apps that write in the same memory. So the ring is in the trusted core, and safe code only
  has `push` and `pop`.
- `pop` copies an item before the app uses it, because the other side could still change it in the ring.
- Neither side believes the other one. Each keeps its own count, and never reads that back from the shared memory. A count or a length of the other
  side that cannot be right gives the error `Broken`. So a mistake in one app cannot break the memory of the other one.
- Keys go through `shell`, which gives them to the app in front. Otherwise each app with that stream could
  read what you type in another.

In SlarpOS, `Memory.make` asks the kernel for 2 MB that more than one app can have, and `Memory.gift` gives it to another one. `Ring.sender` and
`Ring.receiver` make the two sides of a ring in it. [`apps/ring.slarp`](../slarpos/apps/ring.slarp) is an example.

- **The kernel only hears of it when a side sleeps.** That side first says so in the shared memory, and the other side then wakes it. A sender that waits for room
  is woken when half of the ring is free.
- **The end of an app ends the ring.** `pop` gives what is still in there, and then `Closed`.
- **The memory is free again when no app has it.** The kernel counts that, so no app can keep it from the others by mistake.

In the emulator with four cores an item takes 0.4 microseconds, and a message over a channel 150. With one core the ring is no faster, if the receiver has a higher rank and
so gets each item at once. No driver or app uses a ring yet. The keys, the network and the sound still go through calls to the kernel.

## Frames

At 60 frames a second, each frame has 16.7 ms. Two things would take too much of that: a call of the kernel for every small item, and
moving large blocks of memory. So a game writes a list of what to draw, in memory that it shares with the renderer, and sends one message:

    game       write list 1 --.  write list 2 --.  write list 1 --.
    renderer                  `- draw list 1    `- draw list 2    `- ...

- **The message says "this one is yours now".** The renderer takes the message when it is done with the previous list, so from then on the game can use that list again.
- **There are two lists, and two or three pictures, and they stay where they are.** A picture of 1920 by 1080 is 2025 pages. At the
  cost of a page in Atmosphere, moving it between apps would take about 2.7 ms at 1.5 GHz.
- **"Yours now" is only a promise.** The game can still write in the list. So the renderer copies each command, checks it, and then
  draws it. A bad game makes an ugly picture, and nothing worse.
- **Only the renderer has the screen.** If it uses the graphics chip one day, no game has to change.

An app that makes its own pixels does the same with pictures instead of lists.

One message for a frame costs nearly nothing. seL4 [needs about 850 cycles](https://sel4.systems/performance.html) for a message and its answer,
on a similar processor. Three of those for each frame are 0.01% of a core. One for each of 10,000 triangles
would be a third of a core.

## Drivers

Safe code cannot break memory. It can still stop on a bad index, or loop forever.

| | In the kernel, as safe Slarp | As an app |
| --- | --- | --- |
| It stops on an error | The whole system stops | It is started again |
| It loops forever | The whole system hangs | The others go on |
| To use it | A function call | A message |

So the large drivers, such as USB and network, are apps. The small ones are in the kernel: serial port, timer, screen, sound. They have little
code that can go wrong. The driver of the screen only asks the firmware for the memory of the screen, and an app with that permission draws in it.

### Sound

Sound goes to the screen, over the same cable as the picture. An app with `sound` in `etc/gives` hands over numbers, 48000 a second for left and for
right, and hears how many fitted:

    app        works out what comes next, a little ahead
      |  a call with numbers, and the app waits when there is no room
    kernel     makes a word for the wire of each number, in a ring of 384 ms
      |  a DMA channel reads the ring round and round, at the speed of the screen
    screen     gets sound in the pauses between the lines of the picture

- **The kernel only fills a ring.** Nothing interrupts it. While something plays it wakes up each 10 ms, checks how far the channel is, and clears the part that was
  played. So if an app is too late you hear silence, and never the same piece over and over.
- **An app decides how far it runs ahead.** `Sound.waiting` says how much sound still has to play. A game wants little of that, and music can have more.
- **One app plays at a time.** Any other app gets the answer that the sound is busy. When the player ends, the rest of its sound still plays, unless
  Ctrl-C or an error stopped the player.
- **The driver does not use the firmware for sound.** It sets the registers itself, as Linux does. The firmware has already set up the picture, and
  the driver works out from the registers how fast the pixels go: a screen needs that to find the speed of the sound.
- **The channel reads memory by itself**, so the trusted core decides where the ring is, as with [Ethernet](#over-the-network). But it never gives a part of the ring back: it
  goes on reading all of it. So there is no value for that, and only the clock keeps the kernel ahead of the channel.

[No real Pi has played this yet](#on-a-real-raspberry-pi-4).

## Over the network

A Raspberry Pi with only a network cable has to be enough to work on SlarpOS: no screen, no keyboard and no serial port. So an agent on another computer
connects to it, puts files there, compiles and runs them, and replaces the kernel.

    agent on a computer
      |  TCP, each message signed
    net        only the wire, and a channel to remote
      |  two channels for each connection
    session    everything, once the agent proved that it has the key
      `-- slarp, your programs

- **The driver is in the trusted core, and only passes frames on.** An Ethernet port reads and writes memory by itself, and no page table stops that.
  So only the core knows where that memory is. Everything above the driver, from ARP to TCP, is safe code in an app.
- **Who has the place of a frame, has a value.** `Outgoing.go` takes the value, and from then on the chip reads that place. The driver cannot write there any more, as that is
  `used after move`. For a frame that came in, dropping the value gives the place back to the chip.
- **The app that reads the network has almost no permissions.** `net` parses data from strangers. If somebody takes it over through a mistake, they
  only have a wire and a channel.
- **A session is a program with a stream in and a stream out**, like every other. The programs that it starts are a job: when the connection is gone, they all end.
- **Whoever has the key may do everything.** The key is in the image. Without a key nobody gets in: if there is no `etc/key`, the system does not use
  the network at all. Messages are signed, so nobody can change or repeat them, but they are not secret: others on the same network can read them.
- **An image is a kernel with files behind it.** So a system can write its own image, with all changes since it started. A new kernel replaces the old one and gets its
  files. As long as there is no disk, you keep your work by copying an image to another computer.

### From anywhere

On a [tailnet](../apps/tailnet/README.md) you can reach the machine from another network. The app `tailnet` does this, and it has fewer permissions
than `net`: not even the wire.

    net        the wire, a channel to remote, and one to each app that uses the network
      |  packets of UDP, and two channels for each connection that tailnet makes
    tailnet    the file that says who the machine is there, and a channel to a remote of its own
      |  two channels for each connection that comes out of the tunnel
    session    as above

- **The network stack runs twice.** `net` has one for the wire. The tunnel gives packets too, so `tailnet` has another one, without a wire. `remote`
  and `session` do not know the difference.
- **Being on the tailnet counts as being within reach**, so the machine then does not start again after two minutes. See [the way back](#the-way-back).
- **You still need the key.** The rules of the tailnet say who may connect. Whoever connects still has to prove that they have `etc/key`.
- Only an image for a card has `etc/tailnet`. Without that file the app does not start.

A session does not keep variables, as the REPL of another Lisp does, because Slarp is compiled. The state of a session is a file with definitions, and
each expression is a program that includes it. If something has to stay alive, make it a separate app.

### People and agents

`pond` is the desktop, and starts by itself. Somebody on the network can use it at the same time as the person who sits there: a session asks `init`
for the desktop, and gets one more channel.

    init       makes the channel between the two
      |-- pond       the screen and the keys, and the end where somebody knocks
      `-- session    knocks with an end of a new channel, and passes on what the agent asks

- **An app gives the desktop data, not a picture.** For example, it says that there is a switch with a certain name. The desktop draws that switch for
  a person, and describes it to an agent. So an agent can use everything that a person can use, without looking at pixels.
- **Everybody has a seat.** A seat is a cursor, a mode and a place among the windows. An agent works in its own seat, so it never moves the cursor of the person.
- **A question waits.** It does not open by itself, because the next key of the person would answer it.
- **The person is in charge on the desktop**: they see what an agent did, and can pause it. This is no protection: whoever has the key can do everything, as above.

For how to use it, see [Agents](../slarpos/README.md#agents).

### Try it

This needs an emulator with the Ethernet port of the Pi. QEMU 11.2 has it.

    ./slarpos/build.slarp
    qemu-system-aarch64 -M raspi4b -kernel build/slarpos/slarpos.img -nic user,restrict=on,hostfwd=tcp:127.0.0.1:7117-:7117

And then, in another terminal:

    ./slarpos/agent.slarp --at 127.0.0.1 info
    ./slarpos/agent.slarp --at 127.0.0.1 repl

Without a command, `agent.slarp` says what else it can do and what its exit codes mean. The first build makes a key in `~/.slarpos/key` and puts it in every image from
then on. So do not give anyone an image that you would not give the machine.

### On a real Raspberry Pi 4

**The kernel that Slarp makes now has not run on a real Pi yet**, only in the emulator. The kernel that did run on one was made with LLVM, before Slarp had
[its own back end](#without-llvm). So the first time, use a card with Linux on it, and start SlarpOS only once:

1. Run `./slarpos/build.slarp card FOLDER`, where `FOLDER` is the boot partition of that card. It writes `slarpos.img` and `tryboot.txt`, and leaves
   the files of Linux alone. Do not add `fresh`: that is for an empty card.
2. Connect the Pi to your router. On the Pi, in Linux: `sudo reboot '0 tryboot'`.
3. On your computer, within two minutes: `./slarpos/agent.slarp info`. It works if that answers. If not, the Pi should start Linux again by itself.
   If it does not, pull its plug and put it back: then it does.

For a card with only SlarpOS on it, `./slarpos/build.slarp card FOLDER fresh` writes the files for the first partition, next to the firmware of the
Pi. Connect the Pi to your router and start it. It announces its address over mDNS as `slarpos.local`, so `agent.slarp` finds it without `--at`:

    ./slarpos/agent.slarp info
    ./slarpos/agent.slarp run diag
    ./slarpos/agent.slarp run cube

`diag` shows what the kernel found when it started, such as the screen and the Ethernet port, and `diag screen` shows a test picture. To try another
kernel you do not need the card: `put` an image on the machine and `restart` it. That kernel is gone when you turn the power off.

**Sound has not been tried on a real Pi either.** `tone` plays a second of 440 Hz, on the port of the screen that the kernel draws on. If you hear
nothing, `diag` says which port and which channel the driver took, how fast it thinks that the pixels go, and whether the channel stopped. If it says
that the screen gets a picture without room for sound, put `hdmi_drive=2` in `config.txt`.

The kernel made with LLVM was tried on a Pi 4 Model B with 2 GB. Its differences from the emulator:

- **There are two ports for a screen.** The firmware makes a picture for both, and the kernel draws on the first one where a screen answers. It looks only when it starts.
  A television that was just turned on does not answer yet, so if there is none the kernel draws on both.
- **The Ethernet port gives an error when it starts cold.** The processor reports that error later, while an unrelated app runs. So the
  driver checks for such errors after each step, and writes the step in the log. An error that comes at another moment stops the kernel.

### The way back

A mistake in a kernel can make a machine unreachable while nobody is there to pull the plug. So in each of these cases the firmware restarts the
machine, with the kernel on the card:

| What goes wrong | What notices it |
| --- | --- |
| The kernel stops on an error | The kernel. It tells the whole network why, and starts the machine again |
| The kernel hangs | The watchdog, a timer in the chip that the loop has to set back |
| It runs, but nobody can reach it | `remote`: if no agent proved within a time set in the image that it has the key, and the machine is not on a tailnet either |

## A fantasy console

This app is the test for the design above. It is not an emulator of a PlayStation, but a new machine
that plays games made for it. The look comes from the limits. These are a first guess:

| | |
| --- | --- |
| Picture | 320 by 240, with 15 bits for a colour |
| Memory | 2 MB for the game, and 1 MB for pictures and textures |
| Textures | Small, with 16 or 256 colours |
| What is in front | No depth buffer. The game puts its triangles in order, from far to near |

[A PlayStation worked in the same way](https://psx-spx.consoledev.net/graphicsprocessingunitgpu/): a game made a list in memory, in order of depth, and another chip
drew it. Here the renderer takes the place of that chip.

A renderer in safe Slarp, which checks each index and uses no floats, drew such pictures in the emulator:

| Triangles | Pixels drawn | Instructions to make the list | Instructions to draw it |
| --- | --- | --- | --- |
| 496 | 48,346 | 0.2 million | 3.2 million |
| 864 | 101,415 | 0.4 million | 5.9 million |
| 3024 | 412,717 | 1.7 million | 22.2 million |

If a core did one instruction in each cycle, at 1.5 GHz and 60 frames a second, the second row would take a quarter of it and the last one nearly all. A
real Pi can do better or worse than that, also because it has to wait for memory.

The way there:

1. **[Uxn](https://wiki.xxiivv.com/site/varvara.html).** A small virtual machine with 64 KB of memory. An interpreter in safe Slarp isolates a game without help from the
   hardware, and can return to the loop after 10,000 instructions. So there can be games before there are page tables.
2. **The renderer as an app**, with the lists and pictures of [frames](#frames).
3. **The console**: games that start, stop and get keys. There is [sound](#sound) for them.
4. **A renderer for each core**, each with its own strip of the picture and the same list to read. No app needs a second thread for that.
5. **The graphics chip.** It has [page tables of its own](https://docs.kernel.org/gpu/v3d.html), and the trusted core has to set those. This needs a real Pi. Slarp
   already makes [the instructions of the chip](gpu.md#raspberry-pi-4) for a compute shader.

The firmware of the Pi gives a piece of memory that is the screen, so nothing before the last step needs a driver for the graphics chip.
Keys come over the serial port at first. The USB ports of a real Pi 4 are behind a separate chip, which needs a large driver. The emulator
can have a chip of that kind too.

## More cores

Each core has a loop of its own, and there is one lock around the kernel. A core takes the lock when something
happened, and gives it back when it enters an app. So apps run at the same time, but two cores never run the kernel at the same time. The code of the kernel stays
the same, and still nothing else changes its data.

**The kernel is a value, and that is what the lock holds.** `State.take` waits and gives a `Kernel`, and `State.give` takes it back. So a core that gave
it back does not have it any more, and `used after move` is the error for who tries. All functions of the kernel take that value or a reference to it, so
none of them can run without the lock. Only the trusted core can call `State.take`. This does not cover globals, such as the last text of
the serial port. For those there is the check for data races: the loop of a core is a `(concurrent (entry ...))`, and may only touch atomics outside of the one function
that has the kernel. [`slarpos/tests/rules-test.slarp`](../slarpos/tests/rules-test.slarp) has a program for each of these errors.

- **The first core starts the others**, with an address in the word of memory that each of them waits for. A core that does not answer within 0.1 seconds is left out,
  and the machine goes on without it. With only one core, everything works as before.
- **A core that runs an app holds its memory.** When another core ends that app, the memory is only freed after the first one came back.
- **A core with nothing to do sleeps.** Who makes an app ready wakes a sleeping core for it, or interrupts the one whose app has the lowest rank.
- **The first core gets all interrupts of devices.** The others only have their own timer, and the signal from another core.
- **An app stays on its core while it can.** Its registers for floats are saved each time it stops, so any core can go on with it.
- **A new kernel starts with one core.** The others first go back to the place where the firmware let them wait.

A renderer gains the most from more cores. The lock costs little as long as apps seldom need the kernel, which is what [frames](#frames) are for.

## What there is

[SlarpOS](../slarpos) boots in the emulator, and [its tests](../slarpos/README.md#tests) run in CI. Of this design it has:

- The loop, with nothing that interrupts the kernel, turns of 20 ms and [ranks](#who-goes-first). The kernel is safe code around a trusted core in sealed modules.
- [Four cores](#more-cores), each with that loop. A number in the file `etc/cores` limits how many the next kernel uses, as after `restart`.
- Page tables for each app, and [apps as files](#apps-are-actors). A mistake ends one app, and the kernel says which mistake.
- Permissions in a table for each app, and messages where the sender waits. The sender no longer has what it sends along with a message.
- For an app, a permission is a value of an [opaque type](modules.md#opaque-types). So the ownership rules hold for it: lend it, or give it away.
- [Sound over HDMI](#sound), which no real Pi has played yet.
- Files in memory, which the image starts with, a console with colours, and a shell with pipes, all of it safe code.
- [Rings](#streams) in memory that two apps share.
- The compiler. It compiles programs on SlarpOS, also itself.

SlarpOS differs from the design above in this:

| Here | In SlarpOS now | Because |
| --- | --- | --- |
| A game sends a list, and a renderer draws it | An app makes its own picture, and the kernel copies that to the screen | It came before shared memory. The copy is work in the kernel for each frame, so this should change |
| Flags wake the apps that wait | The kernel tries a waiting call again when something changed | Less to keep track of. It costs more with many apps that wait |
| Uxn comes before page tables | There is no Uxn | With page tables an app can be any program, and the compiler could already make those |
| It does not mention files | Files are in the kernel, in memory | The compiler and the shell needed some. With a disk they could be an app |

These numbers come from the emulator, on a fast computer. A real Pi will give others.

| | |
| --- | --- |
| From nothing to a shell | Less than 0.2 seconds |
| The image, with all sources in it, and 6 MB of scores and instruments for `muziekkamer` | 16.2 MB |
| The cube, 320 by 240 with textures | 4 ms for a frame |
| The compiler and its back end compile themselves, twice | 2 seconds for the four |

## What was tried before

These were prototypes, which are not in this repository. Each was an image of less than 10 KB, in Slarp with about 150 lines of assembler, and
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
| A test can run the kernel | The kernel ends the emulator with an exit code. The run with three apps takes 0.2 seconds |

Not tried yet, also not in SlarpOS:

- **Times on a real Raspberry Pi.** The emulator counts instructions, and not the time that they take. It also does not show most mistakes with caches and
  the order of memory, and [on a real one](#on-a-real-raspberry-pi-4) not much was tried.
- **The lists and pictures of [frames](#frames) in shared memory.**
- **More than one core on a real Pi.** The emulator does not show a mistake with the caches of a core, or with an old entry of a page table that a core still knows.
  A test with a mistake of that last kind in the kernel passed.

## What it needs from Slarp

A kernel needed these, and Slarp has them now:

- [Assembler at the top level](memory.md#outside-a-function), for the start of the kernel, the table of vectors and entering an app.
- [Alignment for a `static`](syntax.md#top-level), as a page table has to be at a multiple of 4096.
- [A target for `slarp com`](freestanding.md#an-image) that gives an image for the Pi.
- [A trap that says why](freestanding.md#when-it-stops).
- [`replace!`](ownership.md#take-something-out). The state of the kernel is one value, and an app has to come out of its table without a copy.
- [Opaque types](modules.md#opaque-types), so that a `sig` in safe code can name a permission that only the core can make.

Slarp does not have these yet. [Not there yet](freestanding.md#not-there-yet) has the smaller ones.

- **A part of `core.slarp` without a system**, so that a kernel does not register `open` and `creat`.
- **An array that can say no.** `Array.push-back` stops the program when there is no memory left. The kernel needs one that gives a `Result`.
- **A `set!` through a function.** `replace!` needs a local at the start of the place. So a function of the kernel now takes all state of the kernel and gives it back.

## Without LLVM

Slarp used LLVM first, and now has [a back end of its own](back-end.md#from-the-ir-to-a-program), for SlarpOS as well as for macOS, Linux and the image of the
kernel. It writes the whole file, so it needs no assembler or linker either. So SlarpOS can make itself without another computer.

It only has the steps of LLVM that help Slarp. We timed six programs with each step left out:

| Step | Without it a program takes |
| --- | --- |
| Replace a call by the body of the function. Slarp programs have many small functions and closures | 1.5 to 2.7 times as long |
| Locals in registers | 1.3 to 2.5 times |
| Work out values that are known, and compute nothing twice | 1.1 to 2.4 times |
| Load nothing twice: the variables of a module are in memory | 1.0 to 1.9 times |
| No heap for a closure that does not outlive its function | 1.0 to 1.9 times |
| Find the answer of a long `cond` or `match` by halves | 1.0 to 1.3 times, for an interpreter |
| Fewer jumps | 1.04 to 1.1 times |
| Load a value that does not change in a loop only once, before the loop | 1.0 to 1.05 times |

LLVM did more. Without its tail calls, vectors, unrolled loops or its order of the instructions, the same programs took at most 5% longer. So Slarp does not have
those. [Vectors](vectors.md) came later, as values that a program uses itself. The back end still does not turn a loop into vectors.

These were the times on an Apple M4 Pro when we removed LLVM:

| | LLVM | Slarp's own | |
| --- | --- | --- | --- |
| Sort numbers and words, with closures | 169 ms | 167 ms | 0.99 |
| The compiler compiles itself | 14 ms | 16 ms | 1.11 |
| The back end compiles the compiler | 56 ms | 70 ms | 1.26 |
| 600 frames of a TIC-80 cartridge | 862 ms | 1139 ms | 1.32 |
| 200 pictures of the cube, with floats | 35 ms | 51 ms | 1.46 |

In return the back end is faster than LLVM. LLVM took 1.2 seconds to make `./slarp` from the source, the back end 0.05. The interpreter depends most on how well the
processor predicts jumps, so a small change there can make a large difference.

LLVM was also a check on the back end: 2000 random programs and those of `tests/` did the same with both. Now `./nob.slarp native-test` compares what programs do with and
without the steps of the table. That does not find a mistake in the steps that are always there. Those are checked by the tests with the output of programs,
and by a list of instructions with the numbers that LLVM gave them.

## Open questions

- **Other processors.** The back end makes code for the processor of the Pi and for an x86-64, but the kernel only knows the machine of the Pi. A
  computer with an Intel or AMD processor needs its own start, page tables and drivers.
- **The format of a game.** Machine code behind page tables is the fastest. WebAssembly in an interpreter runs on any processor and isolates a game
  without page tables, but it is slower. [WASM-4](https://wasm4.org/docs/) would be a small way to try that: 160 by 160 pixels and four colours.
- **An app with a high rank that never waits.** It could get a limit for the time that it may use, but who sets that?
- **No memory left.** Now `Array.push-back` stops the program. A kernel should refuse the app that asked.
- **Fixed or dynamic memory for an app.** The console in `apps/tic80` [has all its memory from the start](../apps/tic80/README.md#another-system) and never
  allocates. Only its hosts do. That suits an app that knows its maximum, such as a game, an emulator or a driver. How much the shell and the compiler need depends on
  their input. Apps could get fixed memory by default, and ask for dynamic memory when they start. Now all apps have `malloc`.
  This question is only about apps: Slarp and the kernel keep allocating.
- **A limit on the memory of an app.** An app could get a limit when it starts, next to its permissions in `etc/gives`, and the kernel would give it
  no more. That works for fixed and for dynamic memory, and it is how a game would get [its 2 MB](#a-fantasy-console).
- **A program that cannot allocate.** With a mark for that, the compiler would reject all code that allocates. Nothing checks this now: with the first version of Lua
  in `apps/tic80`, two closures brought in `malloc`, and all tests passed.
- **Taking a permission back.** Can `shell` take the screen away from a renderer that still runs, and from every app that got it from the renderer?
- **Devices that write to memory by themselves.** For [Ethernet](#over-the-network), the trusted core decides where the device writes. The driver for
  USB would be as large as an app. Does the Pi 4 have something that limits where that device writes?
- **Who can change the programs that the system starts.** `bin` and `etc/gives` are ordinary files now. A program that you start in `/` can write in them, and an agent
  has to be able to.
- **An agent that may do less.** Everybody with the key can do everything. With a key for each agent, and a list like `etc/gives`, the kernel could enforce
  what is now only a request of the desktop.
- **MCP on the machine.** Now a program on your computer translates between MCP and SlarpOS. To do that on the machine itself, it needs HTTP, and a
  way to say who may connect.
- **Secrets on the network.** A session is signed and not encrypted. [`modules/crypto/`](../modules/README.md) has a key exchange and a cipher, but
  those are only safe if they always take the same time, and nobody measured that.
- **The proof.** Which part of the kernel is worth a model in Lean first? The tables of permissions are small, and matter most.

## The order

1. Done: what it needed from Slarp
2. Done: the loop, with serial port and screen, and a test in the emulator that CI runs
3. Done: several apps, with ranks, permissions and messages
4. Done: page tables, and apps as files
5. Done: [no LLVM](#without-llvm), on any system
6. SlarpOS makes its own kernel, and that kernel makes itself again, to the same bytes
7. Done: [a real Raspberry Pi 4](#on-a-real-raspberry-pi-4), with a screen and the network. Not yet with a kernel from Slarp's own back end
8. The SD card, and a keyboard over USB. Then you need no other computer. Done: [a desktop](#people-and-agents) with an editor, for people and agents
9. The renderer as an app, with shared memory, and the first game of the console
10. Uxn, if the console wants games that are not compiled
11. Done: [more cores](#more-cores). Not yet on a real Pi
12. Done: [rings](#streams). Next, a driver that uses one
13. [Sound over HDMI](#sound), once a real Pi has played it
14. The graphics chip. Its instructions come [from Slarp](gpu.md#raspberry-pi-4), but nothing starts them yet

The last two need a real Raspberry Pi 4. The emulator has no sound over HDMI and no graphics chip, and also
[no PWM](https://www.qemu.org/docs/master/system/arm/raspi.html), which makes the sound of the headphone jack. But the whole system is meant for a
real Pi, and trying it there earlier finds mistakes earlier.

## Where this comes from

| System | What it has in common with this design |
| --- | --- |
| [seL4](https://sel4.systems/About/seL4-whitepaper.pdf) | Interrupts are off in the kernel, a process can only use what it holds, and the first process starts with everything |
| [Atmosphere](https://mars-research.github.io/doc/2025-sosp-atmo.pdf) | The same kind of kernel in Rust, with a proof. More cores with one lock, and rings between apps |
| [Asterinas](https://arxiv.org/abs/2506.03876) | A small part may do unsafe things, all other code of the kernel is safe |
| [safeL4](https://arxiv.org/abs/2610.35999) | References of a safe language as permissions |
| [Hubris](https://hubris.oxide.computer/reference/) | An interrupt reaches a driver as a flag, and a supervisor that is not in the kernel starts it again |
| [PlayStation](https://www.copetti.org/writings/consoles/playstation/) | A list of what to draw, in order of depth, for a part that does nothing else |
