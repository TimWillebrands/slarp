# Threads and lanes

A program can use all processors of the machine, and it cannot have a data race: two threads that use the same memory at the same
time while one of them writes there. The compiler refuses such a program. It says what is shared, and where it is written:

```clojure
(include "std.slarp") (include "threads.slarp")

(defn main []
  (let [total [0] t &total]
    (do (Lanes.each 1000 (fn [i] (Array.aset! t 0 (+ i @(Array.nth t 0)))))
        (println-show t)
        0)))
```

```text
x.slarp:5: error: data race: t is shared, and written here
```

Everything on this page is in `(include "threads.slarp")`. A program without it has one thread, and pays nothing for any of this.

| You have | Use |
| --- | --- |
| One job with many equal parts: rows of a picture, things in a game | [Lanes](#lanes) |
| Work that goes on by itself | [A thread](#threads) |
| Values that one thread makes and another uses | [A channel, or a ring](#channels-and-rings) |
| State that several threads change | [A lock](#locks), or [an atomic](#atomics) for one number |
| State that many read and one replaces | [A snapshot](#read-by-many-replaced-by-one) |

If you are here to make a loop quicker, first see whether [vectors, lanes or a shader](#vectors-lanes-or-a-shader) fits it.

## Lanes

A lane is a thread that helps with one job. The function that starts the lanes returns when all of them are done, so what the
`fn` captures stays where it is, and nothing has to be copied or counted.

```clojure
(include "std.slarp") (include "threads.slarp")

(defn main []
  (let [heights [3 1 4 1 5 9 2 6]
        doubled (Lanes.map &heights (fn [h] (* 2 @h)))
        total   (Lanes.sum (Array.length &heights) 2           ; parts of 2 numbers
                           (let [hs &heights]
                             (fn [from to] (let [sum 0] (do (for [i from to] (set! sum (+ sum @(Array.nth hs i)))) sum))))
                           (fn [a b] (+ a b)))]
    (do (Lanes.split! &heights 3 (fn [part i] (Array.aset! part 0 (* 100 i)))) ; each lane has parts of its own
        (println-show &doubled)
        (println-show &total)
        (println-show &heights)
        0)))
```

```text
[6 2 8 2 10 18 4 12]
31
[0 1 4 100 5 9 200 6]
```

| Function | What the lanes do |
| --- | --- |
| `(Lanes.each n f)` | `(f i)` for each `i` from 0 up to `n` |
| `(Lanes.ranges n size f)` | `(f from to)` for each part of `size` numbers |
| `(Lanes.make n f)` | `(f i)` for each `i` from 0 up to `n`, and an array of what that gives |
| `(Lanes.map &xs f)` | `(f x)` for each element, and an array of what that gives |
| `(Lanes.split! &xs size f)` | `(f part i)` for each part of `size` elements. `f` can change that part |
| `(Lanes.split2! &xs &ys size f)` | The same with a part of each of two arrays of the same length |
| `(Lanes.sum n size f add)` | `(f from to)` gives the total of a part, and `add` makes one total of two |

- The last part can be smaller. A part of 64 elements or more keeps two lanes from writing next to each other, which is slow.
- A lane that is done takes the next part. So parts can differ in how long they take.
- An `fn` [takes what it uses](functions.md#functions-are-values), here as anywhere. To have it back afterwards, give it a reference: `(let [xs &xs] (fn [i] ...))`.
- What the `fn` captures is only read, until all lanes are done. It can change what it made itself, and the part that it got.
- `split!` gives no two lanes the same element, and the array cannot be used in another way in the same call.
- `sum` adds the totals in the order of the parts, whatever order they were ready in. **So the answer is the same for any number of
  lanes, also with floats**, and also with one. It only depends on `size`.
- Lanes can start lanes. Those are more threads, so prefer to split the outer job in smaller parts.

There is a lane for every processor. A version of each function with `-on` in its name, such as `(Lanes.each-on 4 n f)`, gets the
number of lanes first. With 1 it starts no threads. `(Lanes.all)` is how many processors there are.

Every call starts its threads and ends them: there is no pool of threads that waits for work. With 8 lanes that took about 0.1 ms on a Mac with
Apple silicon. So give lanes a job that takes longer than that, such as one part of a frame.

## Vectors, lanes or a shader

| | [Vectors](vectors.md) | [Lanes](#lanes) | [A shader](gpu.md) |
| --- | --- | --- | --- |
| Runs on | One processor, with 16 bytes of numbers in each step | All processors | The graphics processor |
| Fits | A simple loop over an array of numbers | Parts that do not need the answer of another part | Thousands of calls that do the same, with only numbers |
| You write | The loop again, with vectors | An `fn` for one part | A `defkernel`, that can call the function that you have |
| It cannot | Do something else for each number, except with a mask | Write to what another lane can see | Use arrays, text, closures or `Float64` |
| Checks | That `load` and `store!` are inside the array | The same, and that there is no data race | Neither. A wrong pointer or two calls that write to one place are up to you |
| Costs | Nothing | About 0.1 ms to start | About 0.1 ms to start, and a copy there and back |

Try lanes first. They take the least work, are checked, and give the same answers on every system, also one without threads. A lane can use vectors too. Go on to a shader if
the job is large and that is still too slow.

This is what they gave for jobs in [`modules/`](../modules/README.md), and for the function on [the front page](../README.md#the-whole-machine) with a million numbers. All
in milliseconds, on an M4 Pro with 14 processors, of which 4 are slow. The shaders include the copies:

| Job | One processor | Lanes | Shader |
| --- | --- | --- | --- |
| Steps from a million numbers to 1 | 265 | 20 | 2.1 |
| Scale a photo of 6 megapixels to half its width | 141 | 17 | 4.8 |
| Blur it | 302 | 38 | 8.2 |
| Make it grey | 8.7 | 1.9 | 2.9 |
| Mix it with another one | 27 | 5.6 | It needs `Float64` |
| A minute of sound from 44,100 to 48,000 Hz | 30 | 3.1 | It needs `Float64` |
| Write half a megapixel as a PNG | 490 | 56 | Not made |
| Filter a minute of sound | 112 | 112 | It needs `Float64` |

- **The filter gains nothing**: each number needs the one before it. No number of processors helps with that.
- **Grey is slower as a shader**, as the copies take longer than the work. [Do such a step](gpu.md#large-pictures) between two others that are there already.
- **Leave a pause between two measurements.** After about 0.1 seconds of work on all processors, that Mac took twice as long for the same blur. A program that never pauses gets that
  speed.

To use lanes and a shader in one program:

- Only the first thread of the program can use a device. In a lane or another thread, the compiler refuses `Gpu.open`, `Gpu.start!` and the others that need one. Vectors such as
  `Vec3` and functions such as `Gpu.sqrt` work everywhere.
- `Gpu.finish!` waits for the shader, so lanes and shaders take turns.
- A lane cannot write to the memory of a device, since that is a raw pointer. Make an array with `Lanes.make` and copy it. Or use [`frames.slarp`](#game-state):
  `Frame.fill!` gives lanes a part of that memory as an array.
- If there is no graphics processor, a shader runs on one processor, and lanes are quicker. `(Gpu.is-cpu device)` says so.

## What can go to another thread

| The `fn` captures | A lane | A thread |
| --- | --- | --- |
| A number, a Bool, or a struct of those | Its own copy | Its own copy |
| An array, a `String` or another value with an owner | Can read it | It is moved. The old name is gone |
| A reference, `&x` | Can read what it points to | Refused: `x` can be gone, or change |
| Another closure | Can call it, if what that one captured can go | Moved, if what that one captured can go |
| A `Channel`, `Ring`, `Lock`, `Shared`, `Snapshot`, `AtomicInt` or `AtomicBool` | Can use it | Moved. `share` first gives one for each thread |
| A raw pointer, `(Ptr T)` | Refused | Refused |
| A type of your own with a raw pointer or a drop function | Refused, [unless you say that it can](#what-the-compiler-believes) | The same |

A literal such as `"abc"` is a raw pointer too. Capture `(str "abc")` instead.

The rule is only about what goes from one thread to another. In one thread, references work as they always do: two of them can
point to the same array, and both can change it.

The compiler follows calls. A function that a lane calls can write to what it gets when that came from the lane itself, and not
when it came from outside:

```clojure
(include "std.slarp") (include "threads.slarp")
(defn clear! [xs] (Array.aset! xs 0 0))

(defn main []
  (let [xs [1 2 3]]
    (do (Lanes.each 3 (fn [i] (clear! &xs)))
        0)))
```

```text
x.slarp:2: error: data race: xs is shared, and written here
```

`slarp check` adds which call leads there, and what `fn` captured it.

### Globals

A global is one place for the whole program. A lane cannot `set!` it, and it can read it, as nobody else writes meanwhile. A thread
lives on, so it can only read a global that no `set!` in the program changes. A `static` is a raw pointer: only code that
[says so](#what-the-compiler-believes) can use it from a thread.

### C functions

The compiler cannot see what a C function does, so lanes and threads cannot call one. If the documentation of the library says that several
threads can call it at once, say so next to the `register`:

```clojure
(include "std.slarp") (include "threads.slarp")
(register c-abs (Fn [Int32] Int32) "abs")
(concurrent c-abs)

(defn main []
  (do (println-show &(Lanes.map &[-1i32 2i32 -3i32] (fn [x] (c-abs @x))))
      0))
```

```text
[1 2 3]
```

Printing, reading a file descriptor and `alloc` have that already. Lines of two threads can come out in any order, and `println` writes
the text and the end of the line apart. Print from one thread if that matters.

## Threads

`(Thread.spawn (fn [] ...))` starts a thread, and `(Thread.join thread)` waits for it and gives what the `fn` gave. What the `fn`
captures is moved into it, so nobody else has it anymore. `Thread.join-all` does that for an array of threads.

```clojure
(include "std.slarp") (include "threads.slarp")

(defn longest [words] (Array.reduce words 0 (fn [n word] (Int.max n (Array.length word)))))

(defn main []
  (let [words  [(str "ox") (str "gazelle") (str "goat")]
        thread (Thread.spawn (fn [] (longest &words)))] ; words is gone here
    (do (println "meanwhile")
        (println-show &(Thread.join thread))
        0)))
```

```text
meanwhile
7
```

- The `fn` has to give a value. Give a number if there is nothing to tell.
- If the system has no thread left, `Thread.spawn` stops the program. Lanes go on with fewer of them.
- A `Thread` that is dropped is waited for. So no thread is left behind when a function returns.
- A `panic` or a failed check in a thread stops the whole program. A failed check says where it was: `index 3 is outside an array of 3, in thread 1`, or
  `in lane 2`. So nobody waits for a thread that is not there anymore, and no lock stays closed.
- There is no way to stop a thread from outside. Close its channel, or set an `AtomicBool` that it looks at.

## Channels and rings

A channel is a queue of a fixed size. One thread sends and another receives, and what is sent is moved. Each thread has a `Channel`
of its own, that `Channel.share` makes, and all of those are the same channel.

```clojure
(include "std.slarp") (include "threads.slarp")

(defn main []
  (let [lines  (Channel.new 4)
        out    (Channel.share &lines)
        writer (Thread.spawn (fn [] (do (for [i 0 3] (Channel.send! &out (str "line " i))) 3)))
        going  true]
    (do (while going
          (match (Channel.receive! &lines)
            (Maybe.Just line) (do (String.print &line) (println ""))
            (Maybe.Nothing)   (set! going false))) ; the writer is done, and out is dropped
        (println-show &(Thread.join writer))
        0)))
```

```text
line 0
line 1
line 2
3
```

| Function | What it does | If it cannot |
| --- | --- | --- |
| `(Channel.send! &c x)` | Sends `x`, and gives `true` | Waits while the channel is full. `false` if it is closed |
| `(Channel.offer! &c x)` | Sends `x`, and gives `(Maybe.Nothing)` | Does not wait: gives `x` back if it is full or closed |
| `(Channel.send-over! &c x)` | Sends `x`, and gives an array of what had to go out to make room: nothing, or the oldest one. It can be more if other threads send at the same time | Does not wait. `x` itself is in that array if it is closed |
| `(Channel.receive! &c)` | The oldest one, as `(Maybe.Just x)` | Waits. `(Maybe.Nothing)` if it is closed and all came out, or if no other thread has it |
| `(Channel.poll! &c)` | The same | Does not wait: `(Maybe.Nothing)` |
| `(Channel.close! &c)` | Nobody can send from now on. What is in there can still be received | |

So you choose what happens when it is full: wait, get the value back, or let the oldest one go. If only one thread still has a channel, that thread never waits,
as nobody else would ever send or receive. But if two threads that only receive are left, they wait for each other: a channel does not know who sends. So
call `Channel.close!` after the last value if several threads receive. Every value for which `send!` gave `true` before that still comes out, once.

A `Ring` is the queue without the waiting. `(Ring.push! &r x)` is `false` when it is full, and `(Ring.pop! &r)` gives a `Maybe`. After
`Ring.new` it does not ask for memory, takes no lock and makes no system call. So it fits a thread that makes sound, and
[an interrupt](#interrupts).

`new` rounds the number of places up to a power of two, and at least 2.

## Locks

A lock has a value inside, and there is no other way to reach that. So nobody can forget to take the lock:

```clojure
(include "std.slarp") (include "threads.slarp")

(defn main []
  (let [names (Lock.new (the (Array Int) [])) shared &names]
    (do (Lanes.each 10 (fn [i] (Lock.change! shared (fn [xs] (Array.push-back xs (* i i))))))
        (println-show &(Lock.with! shared (fn [xs] (Array.length xs))))
        0)))
```

```text
10
```

| Function | What it does |
| --- | --- |
| `(Lock.with! &l f)` | Gives what `(f x)` gives. `x` is a reference to the value, and `f` can change it |
| `(Lock.change! &l f)` | The value becomes `(f value)` |
| `(Lock.swap! &l x)` | The value becomes `x`, and this gives the old one |
| `(Lock.with2! &a &b f)` | `(f x y)` with both. Two threads that need the same two locks do not wait for each other forever, whatever order they name them in |
| `(Lock.share &l)` | The same lock, for another thread |

The reference cannot leave the `fn`: that is an error, [`what this fn gives can hold a reference`](errors.md#threads-and-lanes). If an `fn` takes the
lock that it is already in, it waits forever. The compiler does not find that, nor two threads that wait for each other. Keep what happens
inside a lock short, and wait for nothing there.

## Read by many, replaced by one

`(Shared.new x)` is a value that nobody changes anymore. `Shared.share` gives one for another thread without copying `x`, and
`(Shared.with &s f)` reads it. The last one that is dropped drops `x`.

A `Snapshot` holds one that can be replaced: settings, a level, a table. `(Snapshot.with &s f)` reads the one that is there now, and
nobody waits while `f` runs. `(Snapshot.replace! &s x)` puts a new one in its place. Who was reading the old one keeps it until it is done.

```clojure
(include "std.slarp") (include "threads.slarp")

(defn main []
  (let [level (Snapshot.new (str "cave")) before (Snapshot.now &level)]
    (do (Snapshot.replace! &level (str "forest"))
        (println-show &(Snapshot.with &level (fn [name] (str name))))
        (println-show &(Shared.with &before (fn [name] (str name))))
        0)))
```

```text
"forest"
"cave"
```

## Atomics

An `AtomicInt` is a number that all threads can change, each time in one step. An `AtomicBool` is the same for true and false. The name
of a function ends in the *memory order*: what another thread can count on once it sees the new number.

| Order | Promise | For |
| --- | --- | --- |
| `relaxed` | Only the number itself | A count of what happened, that you read at the end |
| `acquire` | On a load: everything that the other thread did before its `release` is visible | Read "it is ready", and then what is ready |
| `release` | On a store: whoever loads this with `acquire` sees everything before it | Write something, and then "it is ready" |
| `acq-rel` | Both, for a function that loads and stores | Hand over, both ways |
| `seq` | Both, and all threads see all of these in one order | If in doubt |

`load-`, `store-…!`, `add-…!`, `swap-…!` and `compare-swap-…!` exist for the orders that mean something for them. Those that change the number give
what it was. `(AtomicInt.compare-swap-seq! &n old new)` only stores `new` if the number is `old`, and that is so if it gives `old`.

A wrong order is no data race, and the compiler does not see it. It can be right on an Intel processor and wrong on an ARM one. Use a lock or a channel
unless you measured that it matters. [Raw memory](memory.md#atomics) has the same functions for an address.

## Interrupts

An interrupt comes in the middle of anything, also while a lock is taken. So a function that runs in one can only use atomics and
rings, and cannot allocate, free or wait. `(concurrent (interrupt f))` says that `f` is one, and the compiler checks everything that it calls:

```clojure
(include "std.slarp") (include "threads.slarp")
(concurrent (interrupt key))
(sig key (Fn [Int] Unit))
(defn key [code] (println "a key"))
(defn main [] 0)
```

```text
x.slarp:4: error: an interrupt cannot wait: c-write
```

[Without an operating system](freestanding.md#interrupts) shows how to have one.

## What the compiler believes

`(concurrent name ...)` says that a function, a type or a `static` is fine on several threads at once. The compiler believes it. It is only for trusted code:
[safe code](safe-code.md) cannot write it. Give a name by itself, or with a word around it:

| In `(concurrent ...)` | The compiler believes, or checks |
| --- | --- |
| `f` | Any thread can call this function, or C function. It does not look inside |
| `T` | A value of this type can go to another thread, and be used by several. Its type parameters are still checked |
| `counts` | Any thread can use this `static`, and write there with an [atomic](memory.md#atomics). Another write is an error. Read it with an atomic too: the compiler does not look at that |
| `(writes f)` | As `f`, and it writes to what its first pointer points to. So a lane can only give it memory of its own |
| `(looks f)` | It starts lanes, and gives its `fn` references that can only be read |
| `(lanes f)` | It starts lanes, and gives its `fn` a part that is for that lane |
| `(thread f)` | It starts a thread that lives on. What the `fn` captures moves there |
| `(keeps f)` | It keeps what it gets for another thread, as `Channel.send!` does |
| `(holds f)` | It puts away what it gets, for this thread, as `List.push!` does. So an `fn` that captured a reference cannot go there, also in a program without threads |
| `(shows f)` | It gives its `fn` a reference that several threads can have: only to read, and it cannot leave |
| `(lends f)` | It gives its `fn` a reference for now, as `Lock.with!` does. That cannot leave, also in a program without threads |
| `(anywhere f)` | As `f`, and also in an interrupt: it never waits and never allocates |
| `(entry f)` | **Checked.** Something outside the program calls `f`, on any thread: a callback of C, or an exported function. What it gets a reference to can only be read, as whoever calls it can give the same to another thread. A raw pointer counts as its own: that is up to who calls it |
| `(interrupt f)` | **Checked.** The same for an interrupt |

Say `entry` for each function that a library gives to C or [exports](c.md), if the other side calls it from a thread of its own. Without that word,
such a function is for one thread at a time, and only the host can take care of that.

This is what makes [`std/threads.slarp`](../std/threads.slarp) small enough to read: the compiler believes about 20 lines there, and
checks everything that is built on it.

Trusted code that uses raw pointers in a lane is checked as well. It can write through a pointer to memory of its own, and not to memory that others can have.
A `Pointer.at` of a number is not followed, since nobody knows what is there. So a thread, an `entry` and an `interrupt` cannot do that, unless the function around it says that it is `concurrent`.
In lanes it remains up to you.

## Game state

A program that changes itself while it runs keeps its state with the host, and many things use that state at once. Four [modules](../modules/README.md)
are made for that, and use the same rules:

| File in `modules/` | What for |
| --- | --- |
| `cell.slarp` | A `Cell` for state that a host holds as a pointer, and a `List` that grows while other code knows it. Both stop with a message if you use them while someone else is halfway |
| `pool.slarp` | Things that come and go. An id of something that is gone finds nothing, also when its place is used again |
| `columns.slarp` | `(defcolumns Bodies [x Float32 y Float32])`: an array for each field, that `Bodies.split!` gives to lanes in parts |
| `frames.slarp` | Memory that the GPU reads: a part for each frame. Nobody can write to a frame that the GPU can still read |

## Where it works

| System | Threads |
| --- | --- |
| macOS and Linux | Yes, on both processors. A program for Linux does not need the C library for it. One that uses that library anyway, for [another function](c.md#where-c-functions-come-from), needs glibc 2.34 or newer for threads |
| Windows | Yes |
| [WebAssembly](webassembly.md) | One lane. `Thread.spawn` runs the `fn` at once, before it returns |
| [Without an operating system](freestanding.md#threads) | One, until your kernel gives them |

A program for one thread gives the same answers, since the lanes do too. Only something that has to wait for another thread cannot
work there: it stops with `this waits for another thread, and this system has only one`.

## How sure is this?

- **The rule.** [`formal/Slarp/Lanes.lean`](../formal/Slarp/Lanes.lean) has a model of lanes, threads and moves, with proofs: a program that the checker of the
  model accepts has no data race, in any order of its steps, and lanes give the same end in each order. The model is not the compiler: a person compared
  the two. See [Ownership](ownership.md#is-it-true).
- **The checker.** [`tests/errors.md`](../tests/errors.md) has a rejected and an accepted program for each rule, and [`tests/mutants.md`](../tests/mutants.md) breaks each rule
  to see that a test notices.
- **The library.** [`tests/orders.slarp`](../tests/orders.slarp) runs small programs with locks, channels, rings and lanes in every order of their steps, up to a number of
  switches, and with the old values that a processor can show. It also breaks the library in 36 ways, and has to notice each. Its model of a processor
  misses two things that a real one can do: a load that sees a store that comes later in the plan of another thread, and a compare-and-swap that fails on an old value.

- **What it believes.** All of this counts on what trusted code says with `concurrent`, on the C functions, and on `Pointer.of`: a function that C calls from a thread of its own is only checked if
  it is an [`entry`](#what-the-compiler-believes).

Not promised: that a program does not wait forever, that waiting threads get their turn in order, and that two threads print in some order.

## Refused, but not wrong

The check does not know everything, and then it refuses. These programs have no data race, and still get an error:

| Program | Instead |
| --- | --- |
| Two parts of one array in `Lanes.split2!`, such as the left and the right half | `Lanes.split!` with parts that hold a piece of both, or two arrays |
| A picture that is split in tiles. A part is a row of elements that are next to each other | Split it in strips of whole rows |
| A function with more than 20 parameters and captures that starts lanes. The check sees those after number 20 as one | A struct |
| A function that gets an `fn` and calls it in lanes, or takes one out of an array or a field, if another `fn` of that type in the program does something that lanes cannot. One `(fn [i] (Pointer.get p i))` spoils each `(Fn [Int] Int)` that goes to lanes in this way | Make that other `fn` a function with a name, that gets `p` as an argument. Or give the first a type of its own: one more parameter is enough |

There is also no task that names all the values that it needs and starts when it has them. `Lock.with2!` does that for two locks.
