# A machine on a tailnet

This app puts a machine on a [Tailscale](https://tailscale.com) network, so that your other machines can reach it from anywhere. All of it is Slarp: the
ciphers, WireGuard, TLS, and the protocols of Tailscale. It is for [SlarpOS](../../slarpos/README.md), where a Raspberry Pi with only a network cable is on your tailnet when it starts.
On macOS it only lets a new machine in, and tries things out. The sockets are written for Linux too, but nobody ran them there.

[microlink](https://github.com/CamM2325/microlink), which does the same for an ESP32 in C, showed what such an app needs. No code comes from there.

## A Raspberry Pi on your tailnet

**SlarpOS does not work on a real Pi 4 yet**, see [Try it](../../docs/os.md#try-it). In the emulator all of this works, with the same image.

Make `./slarp` first, as in [Start](../../docs/start.md#run-your-first-program), and run these from the root of the repository:

```sh
./slarpos/build.slarp tailnet              # says where to log in, and waits until you did
./slarpos/build.slarp card /Volumes/boot fresh     # the boot partition of a card with nothing else on it
```

The first one makes the keys of the new machine and lets them in, so the Pi itself never has to ask. You do that once. The machine is called `slarpos`, or what you put behind `tailnet`.
From a computer on the same tailnet you can then work on it:

```sh
./slarpos/agent.slarp --at slarpos info    # or its address, 100.x.y.z
```

- **The image is the machine.** `~/.slarpos/tailnet` has its keys, and so has each card that you make after that. Who has the card can be that machine on your tailnet, so do not give it away. If
  you lose it, remove the machine in the admin console of Tailscale.
- **One card for each machine.** Two with the same keys push each other off. Move `~/.slarpos/tailnet` away before you make another one, or say with `SLARPOS_TAILNET` which file to use.
- **Keys expire**, after 180 days if you did not change that. Then nobody can reach the machine over the tailnet any more. Turn that off for this machine in the admin console: "Disable key expiry".
- **It takes the rules of your tailnet.** What its access controls do not allow does not get in. What does get in has to have the key of SlarpOS as well, as on any network.
- With `TAILNET_AUTH_KEY` set to an auth key, `tailnet` does not need you to log in. The key is used once, and is not written anywhere.
- For a control server of your own: `./slarpos/build.slarp tailnet NAME http://HOST:PORT`. [Headscale](https://headscale.net) works.

## What is where

| File | What |
| --- | --- |
| `bits.slarp` | Numbers in bytes, hex, base64, and a buffer of a fixed size |
| `chacha.slarp` `blake.slarp` `curve.slarp` `salsa.slarp` | ChaCha20-Poly1305, BLAKE2s, X25519, and the box of NaCl |
| `noise.slarp` | The handshake that WireGuard and the control server share, and the connection to that server |
| `h2.slarp` `json.slarp` | As much of HTTP/2 and JSON as the control server needs |
| `map.slarp` | Who else is on the tailnet, which relays there are, and who may connect to us |
| `control.slarp` | Log in, get that list, and say where we are |
| `guard.slarp` | WireGuard |
| `look.slarp` | DNS, STUN, and the messages with which two machines find a way to each other |
| `tls.slarp` `derp.slarp` | The relay, for when they do not find one |
| `tail.slarp` | All of it as one value. What is in the tunnel is for the TCP of [`slarpos/net/`](../../slarpos/net) |
| `host.slarp` `login.slarp` `try.slarp` | The sockets of macOS and Linux, and two programs with those. Only these are trusted |

The rest is [safe code](../../docs/safe-code.md). It has no way to the system: `tail.slarp` is told what came in and how late it is, and has what must go out. So the same code runs in a test, on a Mac and in
[`slarpos/apps/tailnet.slarp`](../../slarpos/apps/tailnet.slarp). It has a fixed amount of memory for each thing that others can send.

## Tests

`./nob.slarp os-test tailnet` runs `tests/`: the examples of the standards for each cipher, and two machines in one program. Those lose and change packets, repeat them, pretend to be others and send nonsense.

They do not say whether Tailscale agrees. That was tried by hand, on 26 December 2026, with Headscale 0.29.9 and the client of Tailscale 1.104.7 in containers, and with the image of SlarpOS in QEMU:
ping, a direct way, the relays of Tailscale, 20 MB each way, new keys after two minutes, `agent.slarp`, and a control server that starts again. With the control server of Tailscale itself it was only tried up to where you
log in. The restart of the apps by `init` was tried with an app that stops itself. To try the app without a Pi, connect to port 7117 of this. It says back what you say:

```sh
./apps/tailnet/try.slarp ~/.slarpos/tailnet 41700
```

## What it does not do

- **The certificate of a relay is not checked.** Somebody in between could see which machines talk, and stop them. What they say stays secret: that is WireGuard inside.
- **The key of the control server is the one from the day that you logged in.** The app does not ask for it again. The connection goes to port 80, as the client of Tailscale does it first. If a network does not let that through, there is no other way.
- IPv6, exit nodes, subnet routes, Tailscale SSH, Taildrop, names of the tailnet for apps on the machine itself, and tailnet lock.
- Connect to others. It only takes connections, on the port of `agent.slarp`, and answers a ping.
- More than one relay at a time. Others find us at ours.
- More than 128 other machines, 64 relays and 1024 rules. It says so if there are more, and leaves them out.
- The cookies of WireGuard. Somebody who sends very many first messages keeps the app busy, and only the app.
- The ciphers take the same time for each key, as far as the code goes. Nobody measured it on a Pi.
