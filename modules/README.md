# Modules

Slarp to use in more than one program: ciphers, a network, JSON. The programs in [`apps/`](../apps) and [SlarpOS](../slarpos/README.md) share it. Include a file by its path:

```clojure
(include "std.slarp")
(include-safe "modules/crypto/sha.slarp")

(defn main []
  (do (String.print &(Bits.hex &(Sha.of &(String.from-cstr "abc")))) (println "") 0))
```

That prints `ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad`. Each file includes what it needs itself, except `std.slarp`. The file says
what its functions do, and has their types. `./slarp look modules/json.slarp 'Json.*'` prints both.

| File | Modules | What |
| --- | --- | --- |
| `bits.slarp` | `Bits` | Bytes: numbers with the lowest byte first, copy, compare in a fixed time, hex, base64 |
| `pile.slarp` | `Pile` | A buffer of a fixed size for a stream: add at the end, take from the start |
| `queue.slarp` | `Queue` | Messages that wait, in memory of a fixed size. What does not fit is lost |
| `json.slarp` | `Json` | Reads JSON where it stands, without making anything of it. And writes a text as a string of it |
| `png.slarp` | `Png` | Writes a picture of a screen as a PNG |
| `curves.slarp` | `Curves` | Sine, cosine, powers of 2 and which power of 2 something is, for a system without a library for them |
| `adpcm.slarp` | `Adpcm` | Sound in 4 bits a sample, as IMA ADPCM |
| [`music.slarp`](music.md) | `Music` | Choose phrases and tempo at bar lines and turn a score into timed notes |
| `unix.slarp` | `Unix` | **Trusted.** Time, random numbers and sockets of macOS and Linux. Not for SlarpOS |
| `native.slarp` | `Native` | **Trusted.** Loads a shared library and finds its functions, on macOS, Linux and Windows, for the bindings in `raylib/`, `filament/` and `jolt/` |
| `clang.slarp` | `Clang` | **Trusted.** Asks Clang what is in a header of C, for the programs that generate those bindings |
| `crypto/sha.slarp` | `Sha` `Hmac` | SHA-256, and HMAC with it |
| `crypto/chacha.slarp` | `Chacha` `Poly` `Aead` | ChaCha20-Poly1305 |
| `crypto/blake.slarp` | `Blake` | BLAKE2s |
| `crypto/curve.slarp` | `Curve` | X25519 |
| `crypto/salsa.slarp` | `Salsa` `Box` | The box of NaCl: X25519, XSalsa20 and Poly1305 |
| `net/stack.slarp` | `Net` | IPv4 as a value, with ARP, DHCP, mDNS, ping, UDP and TCP: frames go in and come out. The rest of `net/` are its parts |
| `net/bytes.slarp` | `Net.Bytes` | Numbers with the highest byte first, and the checksum of the internet |
| `net/ip.slarp` | `Ip` | Addresses as text |
| `net/dns.slarp` | `Dns` | A question for the address of a name, and its answer |

All but `unix.slarp`, `native.slarp` and `clang.slarp` is [safe code](../docs/safe-code.md), and has no way to the system: who uses it says what time it is, brings the random numbers, and moves the bytes. So it is the same on
SlarpOS, on a Mac and in a test.

The ciphers give what the examples of their standards say. Nobody else looked at them, and nobody measured whether they take the same time for each key.

## What belongs here

- Two programs use it, or it is all of a standard that others will want. A part of one app stays with that app.
- It knows nothing of who uses it. The stack is told the name of the machine, and does not say `slarpos` by itself.
- It includes `std/` and other files in here, and nothing from `apps/` or `slarpos/`. In here, `crypto/` does not know `net/`.

These stay out, for now:

| What | Why |
| --- | --- |
| [TLS](../apps/tailnet/tls.slarp) | It does not check certificates. That is enough for a relay of Tailscale, and for nothing else |
| [HTTP/2](../apps/tailnet/h2.slarp) | It is only what one server wants |
| [WebAssembly and Lua](../apps/tic80/README.md) | They share one block of memory with the console around them. For another program they first need memory of their own |

`std/` is for what nearly every program wants, and is found without a path.

## Tests

`./slarp test modules/tests/crypto-test.slarp` runs one of [`tests/`](tests). `./nob.slarp os-test modules` runs all of them. `./slarp modules/tests/net/faults.slarp` makes one mistake after another in a copy
of `net/`, and sees that a test fails.
