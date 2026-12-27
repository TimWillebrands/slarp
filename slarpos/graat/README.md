# Graat

A font for text on a grid, made from [Dosis](https://github.com/googlefonts/dosis-vf). Graat is Dutch for fishbone: the strokes
are thin and round, and there is a fish in it.

```sh
./slarp slarpos/graat/graat.slarp      # the three fonts in slarpos/etc/graat and docs/slop-carp.svg
./slarp slarpos/graat/console.slarp    # Graat Regular to core/font.slarp, the letters of the console
./slarp slarpos/graat/banner.slarp     # Graat Light to the day and night banners in the project README
```

The results are in the repository, so only who changes Graat needs this.

- Every letter is 500 units wide in a box of 1000 high, so a cell is twice as high as it is wide.
- Dosis has a weight axis. The difference between two weights says where the stroke of a letter is, so a letter can get narrower while its
  strokes stay as they are.
- Letters that Dosis has too thin for a grid are drawn again: `i j l 1 I t f`, and `(` and `)`, which are almost `[` and `]` in Dosis. The
  zero has a seed in it.
- New are lines and blocks, braille, the round ends U+E0B4 and U+E0B6, and the signs of the system from U+E100 on: fish, folder, file,
  program, clock, ripple, leaf, pulse, sliders, cube, tasks and notes.

[Slop Carp](../../docs/slop-carp.svg) is the mark of Slarp. The same curves make the SVG and U+E10D, the carp next to
`pond` on the first page. At twenty pixels across there is only room for one whisker. U+E100 swims to the right and U+E101 to the left.

| File | What |
| --- | --- |
| `Dosis.ttf` | The font that it starts from |
| `face.slarp` | Reads a font, also one with a weight axis |
| `mono.slarp` `pen.slarp` | Make the letters, and draw those that Dosis does not have |
| `carp.slarp` | Draw Slop Carp and the two small fish |
| `write.slarp` | Writes a font |
| `ink.slarp` | From the shape of a letter to pixels. Pond uses this and `face.slarp` too |

Dosis and Graat have the [SIL Open Font License](../etc/graat/OFL.txt), and not the license of the rest of this repository.
