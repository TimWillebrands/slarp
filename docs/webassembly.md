# WebAssembly

`--target wasm` makes a WebAssembly module: a file that a browser, Node.js or another program can load, to call functions in it. It has
the whole language, and nothing else has to be installed to make one.

## A whole one

This keeps a few notes between calls. There is no `main`: the program that loads the module decides what happens when.
What a [`static`](c.md) holds may not own memory: so no array or closure in `Note`, but another `static`.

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
`(register sin (Fn [Float64] Float64))` needs `env.sin`, and `Math.sin` will do.

| Slarp | WebAssembly | JavaScript |
| --- | --- | --- |
| `Int`, `Int64`, `UInt64` | `i64` | A `BigInt`, such as `5n` |
| Integers of at most 32 bits | `i32` | A number. A large `UInt32` comes out below 0: use `n >>> 0` |
| `Bool` | `i32` | 0 or 1 |
| `Float32`, `Float64` | `f32`, `f64` | A number |
| `(Ptr T)`, `(Ref T)` | `i32` | A number: the place in `memory.buffer` |

As in C, a struct, a sum, an array or a closure cannot go in or out. Give a pointer, as in
`new Float64Array(notes.memory.buffer, at, 8)`. Make that view again after each call: the old one is empty once the memory has grown.

- `print` needs `env.write`, and `panic` and `assert` also `env.exit`. These take what `core.slarp` registers: `write` gets the
  file descriptor and the size as a `BigInt`, and gives back how much it wrote. `exit` may not return, so let it throw.
- `malloc`, `free`, `memcpy`, `strlen` and the like come [with the module](../runtime/wasm.slarp).
- What opens files or starts programs is an import too, and mostly not worth having.

A module that needs none of this has no imports.

## When it stops

A bad index, no memory left, a division by zero and a stack that is full stop the module with a trap, without the message that a program [has elsewhere](errors.md#when-it-runs). JavaScript
gets that as a `WebAssembly.RuntimeError`, or as a `RangeError` if calls went too deep. The function did not get to its end then, and nothing was dropped. So after a trap, or an `exit` that threw, make a new instance.

## What is different

- An address is 64 bits in Slarp, and the memory has at most 4 GB. So only the lower half of a pointer counts, and a `(Ptr T)` or an array in a struct
  takes 8 bytes for each address.
- The first megabyte is the stack for values that need an address. It has no message of its own when it is full.
- A null pointer is place 0 there. Reading it does not stop the module.
- [`asm`](c.md#instructions) only knows `memory.grow`. That is how `malloc` gets more.
- A function has one type. If two parts of a program register it with other numbers of values, or with a float in one and an integer in the other,
  [that is an error](errors.md#without-a-line) here.
- There are no threads. [Vectors](vectors.md) are there, and a module that uses them needs an engine that knows them.
