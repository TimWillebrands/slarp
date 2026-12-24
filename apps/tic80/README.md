# TIC-80 cartridges

Plays a `.tic` cartridge of the [TIC-80](https://tic80.com) fantasy console, if there is WebAssembly in it. All of it is
Slarp. It runs no Lua, nor the other languages of TIC-80: those cartridges hold source text, and most are of that kind.

```sh
./slarp apps/tic80/macos.slarp apps/tic80/carts/wasmdemo.tic                    # in a window
./slarp apps/tic80/headless.slarp apps/tic80/carts/wasmmark.tic 60 out.bmp 1-40:1   # 60 frames, up held in 1 to 40
```

The arrows, and Z X A S for the buttons A B X Y. Escape stops. In `wasmmark` the up arrow makes rabbits.

| File | What | Trusted |
| --- | --- | --- |
| `room.slarp` | All memory that a cartridge can touch. Every index is cut to size, so nothing gets out | yes |
| `wasm.slarp` | An interpreter for WebAssembly. It knows nothing of TIC-80, so use it for something else as well | no |
| `font.slarp` | The letters, and the 160 other characters that TIC-80 has | no |
| `console.slarp` | The cartridge, drawing, buttons, and what a cartridge can call | no |
| `host.slarp` | What hosts with files share | yes |
| `macos.slarp` `headless.slarp` | The hosts. That for [SlarpOS](../../slarpos/README.md) is [`slarpos/apps/tic80.slarp`](../../slarpos/apps/tic80.slarp) | yes |

`./nob.slarp test tic80` runs [`tests/tic80.slarp`](../../tests/tic80.slarp).

What is not trusted is [safe code](../../docs/c.md#safe-code): it has no pointers, no C and no way to a file.

## Another system

The first four files need `core.slarp`, 6.8 MB of zeroed memory, floating point and 24 KB of stack. They never allocate. From outside they
want `memset`, `strlen` and `write`, the last two only to print. So a host is a file next to `macos.slarp` that does this:

1. Put the bytes of the cartridge, at most `Console.largest`, in place with `(Room.put-file! i byte)`, and call `(Console.open size)`. If that is false,
   `(Console.why)` says why.
2. 60 times a second, call `(Console.frame pads mouse keys ms date)`. `pads` has a bit for each button: up, down, left, right, A, B, X, Y. The
   others may be 0. `ms` is a `Float64`, since the start.
3. Show 240 by 136 pixels: `(Room.word (+ Console.picture (* 4 i)))` is `0xFFRRGGBB`.
4. Stop when `Console.over` is not 0.

## Limits

- No sound. `sfx` and `music` do nothing, and what TIC-80 keeps in memory about the sound that it plays is 0.
- What `sync` writes to the cartridge is there until the end, as in TIC-80: the file does not change. What `pmem` keeps is also gone afterwards.
- A cartridge goes on without a function that is not there, after a line that says so.
- In `spr`, `map`, `font` and `ttri`, no list of transparent colors means that there are none, whatever the count says. TIC-80 then takes them from
  the first pixels of the screen.
- A module has at most 256 KB of memory, as in TIC-80. The interpreter has WebAssembly 1.0, sign extension, saturating conversions, bulk memory
  and more than one result. No vectors, threads, exceptions or garbage collection.
- A function that does not come back is stopped after 400 million jumps. That is seconds.
- The function that `map` asks what to draw can call `map` with such a function itself, up to 16 deep.

## Where the cartridges come from

`carts/` has two demos of [TIC-80](https://github.com/nesbox/TIC-80): `wasmdemo.tic`, and `wasmmark.tic` by Josh Goebel. They are under the MIT
license of TIC-80, copyright (c) 2017 Vadim Grigoruk, like the letters. The text of it is in [`font.slarp`](font.slarp).
