# The music room

The `Muziekkamer` of the game Colvekerels, as an app of [SlarpOS](../../README.md). A conductor writes the music bar by bar
while it plays, and three sliders steer it: how far the match is (Voortgang), how hard it goes (Druk) and how much of a lull it is (Rust).
You see the score, with a line at what plays now.

**There is no sound.** SlarpOS has no driver for it. The room works out all notes with their length and how loud they are, so
a driver and instruments are what is missing.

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
| `o` | All parts of the act, or only those that play |
| `a` | No part is silent any more |
| Escape | Leave |

Notes in red answer an event. A busy bar shows only the highest and the lowest voice. The game and the
browser version, `tools/muziek/web` in Colvekerels, also have a piano and a volume: they need sound.

| File | What |
| --- | --- |
| [`../muziekkamer.slarp`](../muziekkamer.slarp) | The app: keys, clock and screen. The only file that is trusted |
| `room.slarp` | What plays, what a key does, and the picture |
| `match.slarp` | A made-up match, as the numbers that steer the music |
| `sheet.slarp` | The notes on two staves |
| `brush.slarp` | Lines, boxes and letters |
| `conductor.slarp` | Which notes a bar has. The choices are those of [`modules/music.slarp`](../../../modules/music.md) |
| `score.slarp` | Reads a score |

The rest is data from Colvekerels. `scores/` is what `tools/muziek/build.sh` writes there in `build/muziek/`, and `room.json` is what
`tools/muziek/web/build.mjs` writes in `build/muziek-checks/`. To renew them, copy them again. `letters.txt` has the letters
of the game as pixels, drawn once by a browser. The top of `brush.slarp` says how to read it.

`./slarp test slarpos/tests/muziekkamer/room-test.slarp` compares 540 bars with what the conductor of the game made of them.
`./slarpos/build.slarp test muziekkamer` plays that and a session on the machine.

## License

The scores, `room.json` and the look are of Colvekerels, under [De Twaalf Werken Licentie](Colvekerels-LICENSE.txt). The letters are
pictures of IM Fell English, UnifrakturMaguntia and a part of Bravura, under [the SIL Open Font License](letters-LICENSE.txt).
