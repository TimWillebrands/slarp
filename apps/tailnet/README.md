# A machine on a tailnet

This app puts a machine on a [Tailscale](https://tailscale.com) network, so that your other machines can reach it from anywhere. All of it is Slarp:
the ciphers, WireGuard, TLS, and the protocols of Tailscale. It is for [SlarpOS](../../slarpos/README.md), where a Raspberry Pi with only a network
cable is on your tailnet when it starts. On macOS you can only use it to add a new machine to the tailnet, and to try things out. The code for the
sockets also supports Linux, but nobody ran it there.

[microlink](https://github.com/CamM2325/microlink), which does the same for an ESP32 in C, showed what such an app needs. This app has no code from it.

## A Raspberry Pi on your tailnet

**Nobody tried this on a real Pi yet.** SlarpOS itself [runs on one](../../docs/os.md#on-a-real-raspberry-pi-4), with the network. In the emulator all
of this works, with the same image.

Make `./slarp` first, as in [Start](../../docs/start.md#run-your-first-program), and run these from the root of the repository:

```sh
./slarpos/build.slarp tailnet              # prints where to log in, and waits until you did
./slarpos/build.slarp card /Volumes/boot fresh     # the boot partition of a card with nothing else on it
```

The first command makes the keys of the new machine and adds it to your tailnet, so the Pi itself never has to log in. You do that once. The machine
is called `slarpos`, or the name that you put after `tailnet`. From a computer on the same tailnet you can then work on it:

```sh
./slarpos/agent.slarp --at slarpos info    # or its address, 100.x.y.z
```

- **The keys are on the card.** `~/.slarpos/tailnet` has the keys of the machine, and so has each card that you make after that. Whoever has the card
  can be that machine on your tailnet, so do not give it away. If you lose it, remove the machine in the admin console of Tailscale.
- **One card for each machine.** Two machines with the same keys disconnect each other. Move `~/.slarpos/tailnet` away before you make another card,
  or set `SLARPOS_TAILNET` to the file to use.
- **Keys expire**, after 180 days if you did not change that. Then nobody can reach the machine over the tailnet any more. Turn that off for this
  machine in the admin console: "Disable key expiry".
- **The app follows the access controls of your tailnet**, and refuses a connection that they do not allow. Whoever connects also needs the key of
  SlarpOS, as on any network.
- With `TAILNET_AUTH_KEY` set to an auth key, `tailnet` does not need you to log in. It uses the key once, and does not write it anywhere.
- For your own control server: `./slarpos/build.slarp tailnet NAME http://HOST:PORT`. [Headscale](https://headscale.net) works.

## What is where

| File | What |
| --- | --- |
| `noise.slarp` | The handshake that WireGuard and the control server share, and the connection to that server |
| `h2.slarp` | As much of HTTP/2 as the control server needs |
| `map.slarp` | Who else is on the tailnet, which relays there are, and who may connect to us |
| `control.slarp` | Log in, get that list, and tell the server where we are |
| `guard.slarp` | WireGuard |
| `look.slarp` | STUN, and the messages with which two machines find a way to each other |
| `tls.slarp` `derp.slarp` | The relay, for when they do not find one |
| `tail.slarp` | Combines the files above in one value. The packets from the tunnel are for the TCP of [`modules/net/`](../../modules/README.md) |
| `host.slarp` `login.slarp` `try.slarp` | The part for macOS and Linux, and two programs that use it. Only these are trusted |

The ciphers, JSON, DNS, the buffers and the sockets are in [`modules/`](../../modules/README.md), for other programs too. The rest is
[safe code](../../docs/safe-code.md). It cannot use the system itself: the program around it gives `tail.slarp` the time and the packets that came in,
and sends the packets that must go out. So the same code runs in a test, on a Mac and in
[`slarpos/apps/tailnet.slarp`](../../slarpos/apps/tailnet.slarp). It has a fixed amount of memory for each kind of data that others can send.

## Tests

`./nob.slarp os-test tailnet` runs `tests/`: two machines in one program, that lose and change packets, repeat them, pretend to be others and send
nonsense. The ciphers have [their own tests](../../modules/README.md#tests).

They do not show whether the app works with Tailscale. We tried that by hand, on 26 December 2026, with Headscale 0.29.9 and the client of Tailscale
1.104.7 in containers, and with the image of SlarpOS in QEMU: ping, a direct connection, the relays of Tailscale, 20 MB each way, new keys after two
minutes, `agent.slarp`, and a control server that starts again. With the control server of Tailscale itself we only tried it up to the login. We tried
the restart of the apps by `init` with an app that stops itself. To try the app without a Pi, run this and connect to its port 7117. It sends back
what you send:

```sh
./apps/tailnet/try.slarp ~/.slarpos/tailnet 41700
```

## What it does not do

- **Check the certificate of a relay.** Somebody between the app and the relay could see which machines talk, and stop them. The contents stay secret,
  because WireGuard encrypts them.
- **Renew the key of the control server.** The app keeps the key from the day that you logged in. It connects to port 80, as the client of Tailscale
  does first. If a network blocks that port, the app has no other way.
- IPv6, exit nodes, subnet routes, Tailscale SSH, Taildrop, names of the tailnet for apps on the machine itself, and tailnet lock.
- Connect to others. It only takes connections, on the port of `agent.slarp`, and answers a ping.
- More than one relay at a time. Others find us at that one.
- More than 128 other machines, 64 relays and 1024 rules. If there are more, the app reports it and leaves them out.
- The cookies of WireGuard. Somebody who sends very many first messages keeps the app busy, but only the app.
- Prove that the ciphers take the same time for each key. The code is written that way, but nobody measured it on a Pi.
