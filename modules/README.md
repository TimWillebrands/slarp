# Modules

Slarp code for more than one program, such as ciphers, a network and JSON. The programs in [`apps/`](../apps) and [SlarpOS](../slarpos/README.md)
share it. Include a file by its path in this folder:

```clojure
(include "std.slarp")
(include-safe "crypto/sha.slarp")

(defn main []
  (do (String.print &(Bits.hex &(Sha.of &(String.from-cstr "abc")))) (println "") 0))
```

That prints `ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad`. Each file includes the files that it needs, except `std.slarp`.
Comments in the file explain its functions. `./slarp look modules/json.slarp 'Json.*'` prints those with the types.

| File | Modules | What |
| --- | --- | --- |
| `bits.slarp` | `Bits` | Bytes: numbers with the lowest byte first, copy, compare in a fixed time, hex, base64 |
| `pile.slarp` | `Pile` | A buffer of a fixed size for a stream: add at the end, take from the start |
| `queue.slarp` | `Queue` | Messages that wait, in memory of a fixed size. A message that does not fit is lost |
| `json.slarp` | `Json` | Reads JSON in place, or makes a value of it that you can change and write again |
| `pattern.slarp` | `Pattern` | Finds and replaces patterns in text, as grep does: regular expressions |
| `xml.slarp` | `Xml` | Reads XML and makes a value of it, to find elements, attributes and text in |
| `table.slarp` | `Table` | Values that you look up by a text |
| `cell.slarp` | `Cell` `List` | **Trusted.** A value in a place that stays, for state that a host holds, and a list that grows while others know it. Both check how you use them |
| `pool.slarp` | `Pool` | **Trusted.** Things that come and go, such as enemies, each with a number that finds nothing anymore when it is gone |
| `columns.slarp` | `defcolumns` | **Trusted.** A type with an array for each field, for vectors and [lanes](../docs/concurrency.md) |
| `frames.slarp` | `Frames` `Frame` `GpuPtr` | **Trusted.** Memory that the CPU fills for the GPU, a part for each frame. While the GPU can read a frame, nobody can write to it |
| `png.slarp` | `Png` | Writes a picture of a screen as a PNG |
| `picture.slarp` | `Picture` | **Trusted.** A picture as a value: draw, scale, blur, blend, and choose fewer colours, all as Pillow does, and read and write PNG and read JPEG. `picture/` has its parts, of which `Flate` (zlib) and `Jpeg` are safe code |
| `picture/gpu.slarp` | `GpuPicture` | **Trusted.** Scale, blur and grey for large pictures on the [graphics processor](../docs/gpu.md#large-pictures), with the same bytes as `Picture`. Not for SlarpOS |
| `curves.slarp` | `Curves` | Sine, cosine, powers of 2 and which power of 2 something is, for a system without a library for them |
| `maths.slarp` | `Maths` | **Trusted.** The functions of the maths library of C, such as `sin` and `pow`, and rounding, limits and angles |
| `random.slarp` | `Random` `Noise` | **Trusted.** Random numbers that come back for the same seed: those of Python's `random`, and those of numpy, with a bell curve |
| `sound.slarp` | `Sound` `Fourier` `Filter` `Wav` | **Trusted.** Sound as an array of numbers: loudness, peaks and mixing, the spectrum of any length and back, filters and another rate, all as numpy and scipy do, and WAV files. `sound/` has its parts |
| `adpcm.slarp` | `Adpcm` | Sound in 4 bits a sample, as IMA ADPCM |
| [`music.slarp`](music.md) | `Music` | Choose phrases and tempo at bar lines and turn a score into timed notes |
| `unix.slarp` | `Unix` | **Trusted.** Time, random numbers and sockets of macOS and Linux. Not for SlarpOS |
| `native.slarp` | `Native` | **Trusted.** Loads a shared library and finds its functions, on macOS, Linux and Windows, for the bindings in `jolt/` and the window of `viskom/app.slarp` |
| `exec.slarp` | `Exec` | **Trusted.** [Loads a part of your program](../docs/c.md#load-a-part-when-you-need-it) when you first call it, on macOS, Linux and Windows |
| `clang.slarp` | `Clang` | **Trusted.** Reads a C header with Clang, for the programs that generate those bindings |
| `parts.slarp` | `defparts` | [Operators](../docs/data-types.md#operators) for a type that is a few numbers of one kind, such as a point or a colour. Include it with `include`, as safe code can use it too |
| `vec.slarp` | `Vec2` `Vec3` `Vec4` `Mat3` `Mat4` | **Trusted.** Vectors and matrices of `Float32` for graphics, with operators. They work the same in a [shader](../docs/gpu.md) |
| `gpu.slarp` | `Gpu` | **Trusted.** [Shaders](../docs/gpu.md): `defkernel`, `defvertex`, `deffragment`, the functions that a shader can use, and a way to run them without a graphics processor |
| `gpu/device.slarp` | `Gpu` | **Trusted.** The same, and the graphics processor: memory, textures, triangles and rays, through Metal or Vulkan. The other files of `gpu/` are parts of it. Not for SlarpOS |
| `viskom/core.slarp` | `Viskom` | **Trusted.** The core of an [interface](../docs/viskom.md): parts, layout, keys, menus and text to edit, without a window or colours. `viskom/outline.slarp` says in words what there is to see, and `viskom/desk.slarp` has a desktop with windows in it |
| `viskom/luna.slarp` | `Viskom.Luna` | **Trusted.** The look of it: Windows XP with a finish of glass, in four colours. `viskom/theme.slarp` has the colours and `viskom/icons.slarp` the icons |
| `viskom/app.slarp` | `App` `Sdl` | **Trusted.** All of that in [a window](../docs/viskom.md#a-first-window) on macOS, Linux and Windows, with SDL 3. Not for SlarpOS |
| `canvas.slarp` | `Canvas` | **Trusted.** [Flat drawing](../docs/lantern.md#draw-flat-shapes): boxes, lines, pictures, glass and text from a TrueType font. `canvas/brush.slarp` draws it with the processor, and `lantern/board.slarp` with the graphics processor |
| `lantern/lantern.slarp` | `Lantern` | **Trusted.** [The lantern](../docs/lantern.md): a renderer of 3D scenes, with rays for shadows, bounced light and reflections, and flat drawing over it. Not for SlarpOS |
| `gpu/v3d.slarp` | `V3d` | **Trusted.** A simulated V3D 4.2, the graphics processor of a Raspberry Pi 4, for tests |
| `crypto/sha.slarp` | `Sha` `Hmac` | SHA-256, and HMAC with it |
| `crypto/chacha.slarp` | `Chacha` `Poly` `Aead` | ChaCha20-Poly1305 |
| `crypto/blake.slarp` | `Blake` | BLAKE2s |
| `crypto/curve.slarp` | `Curve` | X25519 |
| `crypto/salsa.slarp` | `Salsa` `Box` | The box of NaCl: X25519, XSalsa20 and Poly1305 |
| `net/stack.slarp` | `Net` | IPv4 as a value, with ARP, DHCP, mDNS, ping, UDP and TCP: frames go in and come out. The other files of `net/` are parts of it |
| `net/bytes.slarp` | `Net.Bytes` | Numbers with the highest byte first, and the checksum of the internet |
| `net/ip.slarp` | `Ip` | Addresses as text |
| `net/dns.slarp` | `Dns` | A question for the address of a name, and its answer |

Large pictures, and sound at another rate, use [all processors](../docs/concurrency.md#lanes), on a system that has threads. What they give is the same for any number of them.

All files except those that say **Trusted** are [safe code](../docs/safe-code.md), and cannot use the system: your program gives
them the time and random numbers, and moves the bytes. So they work the same on SlarpOS, on a Mac and in a test.

The ciphers give the results of the examples in their standards. Nobody else reviewed them, and nobody measured whether they take the same time for each key.

## What belongs here

- Two programs use it, or it is a whole standard that others will want. A part of one app stays with that app.
- It does not depend on the program that uses it. For example, the stack gets the name of the machine from the program, and does not have `slarpos` in its code.
- It only includes `std/` and other modules, and nothing from `apps/` or `slarpos/`. `crypto/` does not include `net/`.

These stay out, for now:

| What | Why |
| --- | --- |
| [TLS](../apps/tailnet/tls.slarp) | It does not check certificates. That is enough for a relay of Tailscale, and for nothing else |
| [HTTP/2](../apps/tailnet/h2.slarp) | It only has the parts that one server needs |
| [WebAssembly and Lua](../apps/tic80/README.md) | They share one block of memory with the console around them. Before another program can use them, they need their own memory |

`std/` is for code that nearly every program needs. You include it without a path.

## Tests

`./slarp test modules/tests/crypto-test.slarp` runs one of [`tests/`](tests). `./nob.slarp os-test modules` runs all of them.
`./slarp com modules/tests/speed.slarp -o build/speed && build/speed` says how long the large jobs of `picture.slarp` and `sound.slarp` take, with a check of what they gave.
`speed-gpu.slarp` in the same folder does that for `picture/gpu.slarp`, next to `picture.slarp`.
`./slarp modules/tests/viskom/app.slarp` opens a window that nobody sees, and presses and types in it. It needs SDL 3 and a graphics processor.
`./slarp modules/tests/net/faults.slarp` makes one mistake after another in a copy of `net/`, and checks that a test fails for each.
