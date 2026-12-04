# MuldjordKit (FreePats)

Recorded by **Lars Muldjord** in 2009-2010 (the original kit is made for
[DrumGizmo](https://www.drumgizmo.org)), assembled for the **FreePats** project
by Roberto (roberto@zenvoid.org), version 2020-10-18. A rock / metal kit: 2
kicks, 3 hanging toms, 1 floor tom, 1 snare, 1 hi-hat, 2 crashes, 2 rides, 1
china, with velocity layers, in stereo.

## The file

FreePats' own SFZ+FLAC release, files unchanged: its archive
[`MuldjordKit-SFZ+FLAC-20201018.7z`](https://github.com/freepats/muldjordkit/releases/tag/2020-10-18)
of [freepats/muldjordkit](https://github.com/freepats/muldjordkit)
(SHA-256 `89261006296a9a4d93dfda2c1c5a3925215e24329f408c2c8bc1bcf6ea123c8f`),
unpacked and zipped again by `../tools/pack_sfz_kits.sh`. DrumPersona does not
open 7z archives; the zip is reproducible (the same files always give the same
SHA-256).

| File | Release | Size | SHA-256 |
|---|---|---|---|
| `MuldjordKit-SFZ-FLAC-20201018.zip` | [`freepats-muldjordkit-sfz-2020-10-18`](https://github.com/gaumondp/drumpersona-kits/releases/tag/freepats-muldjordkit-sfz-2020-10-18) | 157 MB | `5cb2996c86d3b4df89e83ad753247a23944e9bc39e5e83c9f9b3fcff3c94fbeb` |

## Licence

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), text in `LICENSE`
(the licence file from the archive). Credit: Lars Muldjord for the kit, the
FreePats project for its SFZ version. Source page:
[freepats.zenvoid.org, Acoustic Drum Kit](https://freepats.zenvoid.org/Percussion/acoustic-drum-kit.html).

## Keys

The kit keeps FreePats' keys, 48 to 66. `sfz-keys.json` says which DrumPersona
piece each key plays (as the General MIDI key of that piece); the index's
`<Kit>` carries the same map.

| Key | Sound | DrumPersona piece |
|---|---|---|
| 48 | kick left | Kick |
| 49 | kick right | Kick2 |
| 50 | snare 1 | Snare |
| 51 | snare 2 | SnareRimshot |
| 52 | hi-hat closed | ClosedHat |
| 53 | hi-hat open | OpenHat |
| 54 | ride left | Ride |
| 55 | ride bell left | RideBell |
| 56 | ride right | Ride2 |
| 58 | crash left | Crash1 |
| 59 | crash right | Crash2 |
| 60 | china | China |
| 61 | tom 1 | HighTom |
| 62 | tom 2 | HighMidTom |
| 63 | tom 3 | LowTom |
| 64 | tom 4 (floor) | FloorTom |

Not played (no DrumPersona piece yet): 57 ride bell right, 65 and 66 snare
rests. The kit has no pedal hi-hat.
