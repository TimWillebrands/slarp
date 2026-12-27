# The music room

The `Muziekkamer` of the game Colvekerels, as an app of [SlarpOS](../../README.md). A conductor writes the music bar by bar
while it plays, and three sliders steer it: how far the match is (Voortgang), how hard it goes (Druk) and how much of a lull it is (Rust).
You see the score, with a line at what plays now.

You hear it from the screen, [over HDMI](../../../docs/os.md#sound). No real Pi has played it yet: only the emulator, where a test reads what would go to the screen. If
there is no sound, or if another app plays when it starts, it says `zonder geluid` and you only see the score.

On the desktop, press `p` on the first page. Escape gives the keys back to the desktop there, while the music goes on, and Ctrl-C stops it. Or from a shell:

```text
/> muziekkamer                   zomeravond. Or dwaallicht, windeken or gildehof
/> muziekkamer windeken -20      only the middle of bar 20, which stays until ctrl-c
```

| Key | Does |
| --- | --- |
| Space | Play, wait, go on |
| `s` | Stop, and back to the start |
| Tab, up and down | To the piece, a slider or the panel |
| Left and right | Another piece, or 5% less or more. The music follows at the next bar |
| `1` `2` `3` | The panels: parts, events, matches. The arrows choose there |
| Enter | In a panel: silence a part, let an event sound on the next beat, or let a made-up match steer |
| `+` `-` | Louder, softer |
| `o` | All parts of the act, or only those that play |
| `a` | No part is silent any more |
| Escape | Leave. On the desktop: give the keys back |

Notes in red answer an event. A busy bar shows only the highest and the lowest voice. The game and the
browser version, `tools/muziek/web` in Colvekerels, also have a piano, which is not here.

| File | What |
| --- | --- |
| [`../muziekkamer.slarp`](../muziekkamer.slarp) | The app: keys, screen and sound. The only file that is trusted |
| `room.slarp` | What plays, what a key does, and the picture |
| `match.slarp` | A made-up match, as the numbers that steer the music |
| `sheet.slarp` | The notes on two staves |
| `brush.slarp` | Lines, boxes and letters |
| `conductor.slarp` | Which notes a bar has. The choices are those of [`modules/music.slarp`](../../../modules/music.md) |
| `score.slarp` | Reads a score |
| `orchestra.slarp` | The instruments: notes go in and samples come out. It does what `sound.js` of the browser version does |
| `sounds.slarp` | Reads and writes the recordings of an instrument |
| `tool.slarp` | For your computer: makes `sounds/`, and writes a piece as a WAV to listen to |

The orchestra works 125 ms ahead of what you hear, and the picture follows what you hear. What the game does more with its sound, distortion, a bit crusher and
a sidechain, is not in the orchestra, and not in the browser version either.

    ./slarp slarpos/apps/muziekkamer/tool.slarp wav gildehof 60 build/gildehof.wav

The rest is data from Colvekerels. `scores/` is what `tools/muziek/build.sh` writes there in `build/muziek/`, and `room.json` is what
`tools/muziek/web/build.mjs` writes in `build/muziek-checks/`. To renew them, copy them again. `sounds/` has the recordings of the
game with 4 bits a sample, at most 24000 samples a second, and about an octave apart, as in the browser version. `./slarp slarpos/apps/muziekkamer/tool.slarp pack ../colvekerels` makes them.
`letters.txt` has the letters of the game as pixels, drawn once by a browser. The top of `brush.slarp` says how to read it.

`./slarp test slarpos/tests/muziekkamer/room-test.slarp` compares 540 bars with what the conductor of the game made of them.
`orchestra-test.slarp` next to it listens to the instruments: how high, how loud, the echo and the hall.
`./slarpos/build.slarp test muziekkamer` plays those and a session on the machine.

## License

The scores, `room.json` and the look are of Colvekerels, under [De Twaalf Werken Licentie](Colvekerels-LICENSE.txt). The letters are
pictures of IM Fell English, UnifrakturMaguntia and a part of Bravura, under [the SIL Open Font License](letters-LICENSE.txt).
Most of `sounds/` was made from FluidR3 GM of Frank Wen, under [the MIT license](sounds-LICENSE.txt). These are of Colvekerels itself: `stamp`, `stamp_hard`, `klap`, `tik`, `sis`, `ketel`,
`zuiger`, `dreun`, `bastrom`, `ruis_op`, `ruis_neer` and `zaagstapel`.
