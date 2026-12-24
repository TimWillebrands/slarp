# TIC-80 cartridges

This app plays `.tic` cartridges of the [TIC-80](https://tic80.com) fantasy console that are written in Lua or WebAssembly. All of the app is
Slarp. It has [a part of Lua](#lua) that is enough for a large game. It runs none of the other languages of TIC-80.

Make `./slarp` first, as in [Start](../../docs/start.md#run-your-first-program), and run these from the root of the repository. The window
is only for macOS. On another system, use `headless.slarp`, which writes a picture to a file:

```sh
./slarp apps/tic80/macos.slarp apps/tic80/carts/wasmdemo.tic                    # in a window
./slarp apps/tic80/headless.slarp apps/tic80/carts/wasmmark.tic 60 out.bmp 1-40:1   # 60 frames, up held in 1 to 40
```

The keys are the arrows, and Z X A S for the buttons A B X Y. Escape stops. In `wasmmark` the up arrow makes rabbits.

| File | What | Trusted |
| --- | --- | --- |
| `room.slarp` | All memory that a cartridge can touch. Every index is cut to size, so nothing gets out | yes |
| `wasm.slarp` | An interpreter for WebAssembly. It knows nothing of TIC-80, so use it for something else as well | no |
| `lua.slarp` | An interpreter for a part of Lua 5.3, with its library. It knows nothing of TIC-80 either | no |
| `lua-compiler.slarp` | Turns the text of a Lua program into instructions for that interpreter | no |
| `lua-heap.slarp` | The values, strings and tables of Lua, and the collector that finds what is no longer in use | no |
| `lua-math.slarp` | `sin`, `exp`, `^` and so on, without a C library | no |
| `font.slarp` | The letters, and the 160 other characters that TIC-80 has | no |
| `console.slarp` | The cartridge, drawing, buttons, and what a cartridge can call | no |
| `host.slarp` | What hosts with files share | yes |
| `macos.slarp` `headless.slarp` | The hosts. The one for [SlarpOS](../../slarpos/README.md) is [`slarpos/apps/tic80.slarp`](../../slarpos/apps/tic80.slarp) | yes |

`./nob.slarp test tic80` runs [`tests/tic80.slarp`](../../tests/tic80.slarp), with [`tests/tic80.lua`](../../tests/tic80.lua) for Lua.

What is not trusted is [safe code](../../docs/safe-code.md): it has no pointers, no C and no way to a file.

## Another system

Everything but the hosts needs `core.slarp`, 12.1 MB of zeroed memory, floating point and 24 KB of stack. Lua source that is nested as deep as it may be
takes up to 100 KB of stack. None of it allocates: what Lua makes is in that memory. From outside it
needs `memset`, `strlen` and `write`, the last two only to print. So a host is a file next to `macos.slarp` that does this:

1. Put the bytes of the cartridge, at most `Console.largest`, in place with `(Room.put-file! i byte)`, and call `(Console.open size)`. If that is false,
   `(Console.why)` says why, and `(Console.where)` on which line of the Lua, or 0.
2. 60 times a second, call `(Console.frame pads mouse keys ms date)`. `pads` has a bit for each button: up, down, left, right, A, B, X, Y. The
   others may be 0. `ms` is a `Float64`, since the start.
3. Show 240 by 136 pixels: `(Room.word (+ Console.picture (* 4 i)))` is `0xFFRRGGBB`.
4. Stop when `Console.over` is not 0.

## Lua

The language is that of [Lua 5.3](https://www.lua.org/manual/5.3/), with whole numbers and `goto`. These parts are missing:

- Metatables, coroutines, `...`, `_G`, `load` and `require`.
- Most of the library. There is `next` `pairs` `ipairs` `type` `tostring`, `math.` `floor` `ceil` `abs` `min` `max` `sqrt` `sin` `cos` `atan` `exp` `log`
  `random` `randomseed` `pi` `huge`, `string.` `sub` `upper` `lower` `byte` `len` `find` `match` `gmatch` `gsub` `format`, and `table.` `insert` `remove` `sort`.
- Captures in patterns, `%b` and `%f`.
- `mouse`, and a function as the last argument of `map`.

A missing function is `nil`, as in Lua, so a program only stops when it calls one. The host then says on which line that was, counted in the whole
program with its banks put together.

A program has room for about 262,000 values and pointers in what is still in use, and 64 KB for one string. The compiler translates it to instructions for a
machine with registers, as that of Lua itself does. Unlike in Lua, `return f(x)` takes a place on the stack, which has 5400 places.

## Limits

- No sound. `sfx` and `music` do nothing, and what TIC-80 keeps in memory about the sound that it plays is 0.
- What `sync` writes to the cartridge is there until the app stops, as in TIC-80: the file does not change. What `pmem` keeps is also gone then.
- If a function is missing, a cartridge in WebAssembly goes on without it, after a line that says so. A cartridge in Lua stops when it calls it.
- In `spr`, `map`, `font` and `ttri`, no list of transparent colors means that there are none, whatever the count says. TIC-80 then takes them from
  the first pixels of the screen.
- A module has at most 256 KB of memory, as in TIC-80. The interpreter has WebAssembly 1.0, sign extension, saturating conversions, bulk memory
  and more than one result. No vectors, threads, exceptions or garbage collection.
- A function that does not come back is stopped after 400 million jumps. That takes seconds.
- The function that `map` asks what to draw can call `map` with such a function itself, up to 16 deep.

## Where the cartridges come from

`carts/` has two demos of [TIC-80](https://github.com/nesbox/TIC-80): `wasmdemo.tic`, and `wasmmark.tic` by Josh Goebel. They are under the MIT
license of TIC-80, copyright (c) 2017 Vadim Grigoruk, like the letters. The text of that license is in [`font.slarp`](font.slarp).
