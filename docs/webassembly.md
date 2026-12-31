# WebAssembly

`--target wasm` makes a WebAssembly module: a file that a browser, Node.js or another program loads to call the functions in it. The
whole language works in a module, and you need no other tools to make one.

## A whole one

This module keeps a few notes between calls. It has no `main`: the program that loads the module decides when to call what.
The values in a [`static`](memory.md#raw-memory) may not own memory. So a `Note` cannot have an array or a closure in it. Use another `static` for that.

```clojure
(include "std.slarp")

(deftype Note [pitch Int32 length Float64])
(def notes (static Note 16))
(def count 0)

(sig add (Fn [Int32 Float64] Int32))
(defn add [pitch length]
  (do (assert (< count 16) "too many notes")
      (Pointer.set! notes count (Note.init pitch length))
      (set! count (+ count 1))
      (cast Int32 count)))
(export add)

(sig total (Fn [] Float64))
(defn total []
  (let [sum 0.0]
    (do (for [i 0 count] (set! sum (+ sum @(Note.length &(Pointer.get notes i)))))
        sum)))
(export total "total_length")
```

```sh
slarp com notes.slarp -o notes.wasm --target wasm
```

In JavaScript, with Node.js:

```js
const fs = require('fs');
const env = {
  write: (fd, at, size) => {
    process.stderr.write(Buffer.from(notes.memory.buffer, at, Number(size)));
    return size;
  },
  exit: code => { throw new Error('stopped with ' + code); },
};
const file = new WebAssembly.Module(fs.readFileSync('notes.wasm'));
const notes = new WebAssembly.Instance(file, { env }).exports;
notes.add(60, 0.5);           // 1
notes.add(64, 1.25);          // 2
notes.total_length();         // 1.75
```

## What goes in and out

The module has each function that you [`export`](c.md#export-a-function), `main` if there is one, and its `memory`. A function that you
[`register`](c.md#call-a-c-function) and that is not in the module is an import with that name, from `env`:
`(register sin (Fn [Float64] Float64))` needs `env.sin`, for which you can pass `Math.sin`.

| Slarp | WebAssembly | JavaScript |
| --- | --- | --- |
| `Int`, `Int64`, `UInt64` | `i64` | A `BigInt`, such as `5n` |
| Integers of at most 32 bits | `i32` | A number. A large `UInt32` comes out below 0: use `n >>> 0` |
| `Bool` | `i32` | 0 or 1 |
| `Float32`, `Float64` | `f32`, `f64` | A number |
| `(Ptr T)`, `(Ref T)` | `i32` | A number: the place in `memory.buffer` |

As with C, you cannot pass or return a struct, a sum, an array or a closure. Use a pointer, and read the memory there, as in
`new Float64Array(notes.memory.buffer, at, 8)`. Make that view again after each call: the old one is empty once the memory has grown.

- `print` needs `env.write`, and `panic` and `assert` also `env.exit`. These have the types that `core.slarp` registers: `write` gets the
  file descriptor and the size as a `BigInt`, and gives back how much it wrote. `exit` may not return, so let it throw.
- `malloc`, `free`, `memcpy`, `strlen` and similar functions are [in the module](../runtime/wasm.slarp).
- The functions that open files or start programs are imports too, but usually not worth supplying.

A module that needs none of this has no imports.

## When it stops

A bad index, no memory left, a division by zero and a stack that is full stop the module with a trap, without the message that a program
[has elsewhere](errors.md#when-it-runs). JavaScript gets that as a `WebAssembly.RuntimeError`, or as a `RangeError` if calls went too deep. The
function then stopped halfway, and dropped nothing. So after a trap, or an `exit` that threw, make a new instance.

## What is different

- An address is 64 bits in Slarp, and the memory has at most 4 GB. So only the lower half of a pointer counts, and a `(Ptr T)` or an array in a struct
  takes 8 bytes for each address.
- The first megabyte is the stack for values that need an address. If it is full, you get no separate message.
- A null pointer is address 0 of the memory. Reading it does not stop the module.
- [`asm`](memory.md#instructions) only knows `memory.grow`, with which `malloc` gets more memory.
- A function has one type. If two parts of a program register it with different numbers of values, or with a float in one and an integer in the other,
  [that is an error](errors.md#without-a-line) here.
- There is one thread. [Lanes](concurrency.md) work and give the same answers, one part after the other. `Thread.spawn` runs its `fn` before it returns, and
  what has to wait for another thread stops the module. [Vectors](vectors.md) work, but a module that uses them needs an engine that supports them.
- A [shader](gpu.md) runs on the processor, also in a browser with WebGPU. `Gpu.run!` starts one. `gpu.slarp` adds imports such as `env.dlopen`, but `Gpu.run!` calls none of them,
  so any function will do.
