# Adaptive music

The host owns the score, clock and audio. Keep one `Music.Player` per performance.
Call `Music.next!` once per bar. It gives the phrase, bar within it, tempo,
meter and four values that control the parts. Indices start at zero.

```clojure
(include "std.slarp")
(include-safe "modules/music.slarp")
(use Music)

(defn main []
  (let [acts [(Act.init 4 90.0 10.0 0.0 0.6 0.2 0.8 0.0 0.3 0.0)]
        phrases [(Phrase.init 0 (Role.Play) 0 2 0.0 1.0)]
        p (start (Array.length &acts) 0.0)
        cue (Cue.init 0.0 0.8 0.0 -1.0 -1.0)]
    (match (next! &p &acts &phrases &cue 4 false)
      (Maybe.Nothing) 1
      (Maybe.Just b) (do (print-int (cast Int @(Bar.tempo &b))) (println "") 0))))
```

This plays at 98 BPM. `Cue` takes progress through the acts, pressure
within the act, and rest, each in 0..1. Rest from 0.5 selects lull phrases
when available. The final two arguments give seconds until the next
transition out of rest and progress at that transition. Use -1 for unknown.
The last arguments of `next!` give how often an act can be cut short, in
bars, and whether to continue in rest phrases after an ending. Call
`finish!` with a win or loss. `Maybe.Nothing` means stop. Drop the player
to interrupt it and release any sounding voices in the host.

Supply the same validated acts and phrases throughout. Give every act at
least one Play phrase, a positive meter and tempo, and each phrase at
least one bar. Repeat a phrase id in the array to repeat it in the order.
The player retains separate positions in the Play and Rest orders.
A Bridge plays before the next act, a Cadence before a lull and a Pickup
before a timed return. Won and Lost select endings.

For each layer, keep its previous active bit and pass that and its membership
in the selected phrase to `mix-layer`. The entry interval must be positive.
Submit the steps in the selected bar to `note!` in score order. Use one
`Draw` per bar, a positive repeat period and a zero-based turn. Set the last
argument for the first note of each chord, including single notes. A returned
note has voice, MIDI pitch, start tick, duration and velocity. One beat is 96
ticks. Schedule each release against its own attack so that a later attack
on the same pitch survives an earlier release.

## WebAssembly

[examples/music.slarp](../examples/music.slarp) is the numeric adapter.
With a compiler that supports the wasm target, run
`./slarp com examples/music.slarp --target wasm -o build/music.wasm`.
Each instance owns one player. The module needs no imports. Integer arguments
are i32, including booleans (0 or 1). Fractional arguments are f64.

1. Append rows with `music_act`, `music_phrase`, `music_layer` and
   `music_bind(phraseId, layerIndex)`. See their signatures in the adapter
   for field order. Role ids follow `Music.role-id`. Axis ids are force,
   madness, pressure and rest in that order. Limits are 32 acts, 512 order
   entries, 256 distinct phrase ids (0..255), 256 bars per phrase and 256
   layers. Keep the note data in the host. A rejected row returns 0.
2. `music_play(progress, seed, leaveEvery, linger)` freezes the tables and
   starts or restarts the player. It returns 0 for an invalid start.
   `music_reset()` clears the tables for another score.
3. `music_bar(progress, pressure, rest, seconds, target)` returns a phrase
   id, -1 when stopped or -2 for a rejected cue. Read `music_index()`,
   `music_round()`, `music_current_act()`, `music_tempo()`,
   `music_axis(i)` and `music_active(i)` for that bar.
4. Submit each row of that phrase and bar with `music_note`. Its window
   includes low and excludes high. Use 2 for an open top. Roll is in
   milliseconds. A positive result is velocity, with the start available
   immediately from `music_tick()`. Zero skips the row and -1 rejects it.
   The host already has the voice, pitch and duration from the row.
5. `music_mute(layer, muted)` silences a part, `music_finish(won)` requests
   an ending and `music_stop()` stops immediately.

Run `./slarp test modules/tests/music-test.slarp` for two acts with a timed
lull, an ending, a pressure-dependent phrase and a layer with hysteresis.
