# The music room

The `Muziekkamer` of the game Colvekerels, as an app of [SlarpOS](../../README.md). A conductor writes the music bar by bar
while it plays, and three sliders steer it: how far the match is (Voortgang), how hard it goes (Druk) and how much of a lull it is (Rust).
You see the score, with a line at the notes that play now.

The sound comes from the screen, [over HDMI](../../../docs/os.md#sound). No real Pi has played it yet, only the emulator, where a test reads the sound
for the screen from memory. If there is no sound, or if another app plays when it starts, it says `zonder geluid` and you only see the score.

On the desktop, press `p` on the first page. Escape gives the keys back to the desktop there, while the music goes on, and Ctrl-C stops it. Or from a shell:

```text
/> muziekkamer                   zomeravond. Or dwaallicht, windeken, gildehof or miserere
/> muziekkamer windeken -20      only the middle of bar 20, which stays until ctrl-c
```

| Key | Does |
| --- | --- |
| Space | Play, pause, go on |
| `s` | Stop, and go back to the start |
| Tab, up and down | Go to the piece, a slider or the panel |
| Left and right | Choose another piece, or 5% less or more. The music follows at the next bar |
| `1` `2` `3` | The panels: parts, events, matches. The arrows choose there |
| Enter | In a panel: silence a part, let an event sound on the next beat, or let a made-up match steer the music |
| `+` `-` | Louder, softer |
| `o` | Show all parts of the act, or only those that play |
| `a` | Let all silenced parts play again |
| Escape | Leave. On the desktop: give the keys back |

Notes in red answer an event. A busy bar shows only the highest and the lowest voice. The game and the
browser version, `tools/muziek/web` in Colvekerels, also have a piano, which this app does not have.

| File | What |
| --- | --- |
| [`../muziekkamer.slarp`](../muziekkamer.slarp) | The app: keys, screen and sound. The only file that is trusted |
| `room.slarp` | The state of the player, the keys and the picture |
| `match.slarp` | A made-up match, as the numbers that steer the music |
| `sheet.slarp` | The notes on two staves |
| `brush.slarp` | Lines, boxes and letters |
| `conductor.slarp` | Which notes a bar has. The choices are those of [`modules/music.slarp`](../../../modules/music.md) |
| `score.slarp` | Reads a score |
| `orchestra.slarp` | The instruments: notes go in and samples come out. It does what `sound.js` of the browser version does |
| `sounds.slarp` | Reads and writes the recordings of an instrument |
| `midi.slarp` | Reads the notes of a MIDI file |
| `arrange.slarp` | Makes the score of the Miserere out of those notes |
| `miserere.slarp` | For your computer: writes that score, and what `room.json` says about it |
| `tool.slarp` | For your computer: makes `sounds/`, and writes a piece as a WAV to listen to |

The orchestra works 125 ms ahead of what you hear, and the picture follows what you hear. The game also has distortion, a bit crusher and
a sidechain. The orchestra does not have those, and neither does the browser version.

    ./slarp slarpos/apps/muziekkamer/tool.slarp wav gildehof 60 build/gildehof.wav

## The Miserere

This is the only piece that is not from Colvekerels. It begins as a psalm tone in one voice and ends as post-metal, on the *Miserere mei, Deus* of Gregorio Allegri
(1582-1652). It gets there by itself in seven minutes: Voortgang, which goes through the acts, and Druk,
which brings in the parts of an act, both rise by 1% every two bars. If you move a slider, they stay where you put them until you choose the piece again.

| Act | You hear |
| --- | --- |
| I, Psalm | The psalm tone, the choir of five and the four solo voices with their high c. With more Druk a bell, an organ and a bass |
| II, De muur | The same verses over broken chords with an echo. Then slow drums, and a wall of guitars whose filter opens |
| III, De kerk stort in | Low riffs at half speed under the choir, a storm of double bass drum and tremolo under the solo voices, and the nine voices of the end |

The choir sings the notes of [`midi/miserere.mid`](midi/miserere.mid) in all three acts, and the rest follows from them. The lowest voice gives the roots of the guitars
and the bass, and the lead guitar plays the first soprano. Only the harmony under the bare psalm tone is new. After a change to
`arrange.slarp`, make the score again:

    ./slarp slarpos/apps/muziekkamer/miserere.slarp

`miserere-test.slarp` fails if you forget that, or if the choir sings something else than Allegri wrote.

## Data

The rest is data from Colvekerels. There, `tools/muziek/build.sh` writes the files of `scores/`, except `miserere.json`, in `build/muziek/`, and
`tools/muziek/web/build.mjs` writes `room.json` in `build/muziek-checks/`. To renew them, copy them again, and then run `miserere.slarp`, which puts
its piece back in `room.json`. `sounds/` has the recordings of the game with 4 bits a sample, at most 24000 samples a second, and about an octave
apart, as in the browser version. `./slarp slarpos/apps/muziekkamer/tool.slarp pack ../colvekerels` makes them. `letters.txt` has the letters of the
game as pixels, drawn once by a browser. The top of `brush.slarp` says how to read it.

`./slarp test slarpos/tests/muziekkamer/room-test.slarp` compares 540 bars with those that the conductor of the game made.
`orchestra-test.slarp` next to it checks the sound of the instruments: how high, how loud, the echo and the hall.
`./slarpos/build.slarp test muziekkamer` runs both and a session on the machine.

## License

`midi/miserere.mid` was typeset by Jay Nelsestuen for the Mutopia Project. That file and `scores/miserere.json` are under
[CC BY-SA 4.0](miserere-LICENSE.txt). The other scores, `room.json` and the look are from Colvekerels, under
[De Twaalf Werken Licentie](Colvekerels-LICENSE.txt). The letters are pictures of IM Fell English, UnifrakturMaguntia and a part of Bravura (the flat
was drawn here), under [the SIL Open Font License](letters-LICENSE.txt). Most of `sounds/` was made from FluidR3 GM of Frank Wen, under
[the MIT license](sounds-LICENSE.txt). These are from Colvekerels itself: `stamp`, `stamp_hard`, `klap`, `tik`, `sis`, `ketel`, `zuiger`, `dreun`,
`bastrom`, `ruis_op`, `ruis_neer` and `zaagstapel`.
