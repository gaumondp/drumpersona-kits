# AVL Drumkits

By **Glen MacArthur**. Acoustic kits and hand percussion recorded with 5 to 10
velocity layers per piece.

- Source: [bandshed.net/avldrumkits](https://www.bandshed.net/avldrumkits/),
  SFZ archives from [bandshed.net/sounds/AVLDrumkits_SFZ](https://www.bandshed.net/sounds/AVLDrumkits_SFZ/)
  (the 2023 repacks).
- Licence: [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/), text in `LICENSE`.
  As the author puts it, music made with the kits may be shared or sold without
  attribution; attribution and the same licence apply to the samples and the
  kit files themselves, when they are shared or changed.
- The same kits exist for Hydrogen, as SoundFonts and as an LV2 plug-in: see
  the source page.

## The files

The author's SFZ archives, uploaded **unchanged**: each file below is the
author's own, byte for byte. `../tools/pack_sfz_kits.sh` downloads them, checks
their SHA-256 and checks each kit as DrumPersona plays it.

| File | Release | Size | SHA-256 | What it is |
|---|---|---|---|---|
| `BLACK_PEARL_2023_repack.zip` | [`avl-drumkits-sfz-2023`](https://github.com/gaumondp/drumpersona-kits/releases/tag/avl-drumkits-sfz-2023) | 14 MB | `1ab43270ce4ea5d8794e98b158210a566e431d7e76646ef778ebabafba807609` | a 4-piece acoustic kit |
| `RED_ZEPPELIN_2023_repack.zip` | same | 17 MB | `9f5c5e5a76decae7eb63b2242f91a51210e91f7e5bb57587352c544721b1012f` | a 4-piece acoustic kit |
| `BLONDE_BOP_SFZ.zip` | same | 18 MB | `a89629acd89a888e628bc790e1d3406bb03f6b9ad9b7f634298b23d79c8c5d2d` | a jazz (bop) kit |
| `BLONDE_BOP_HR_SFZ.zip` | same | 16 MB | `761c2b7492d2793662d76b6f2b89a72ac48fb547d6e5d4d0561bbdea28aa1468` | the same kit, "HR" variant |
| `BUSKMANS_HOLIDAY_SFZ.zip` | same | 21 MB | `ed0108935710e210df1b016229167045fc025212df40082f34bf5061d6b9be82` | hand percussion, not a drum kit |
| `Black_Pearl_5pc.zip` | [`avl-drumkits-1.1`](https://github.com/gaumondp/drumpersona-kits/releases/tag/avl-drumkits-1.1) | 8 MB | `b07917893cc57bcbef2fd1b6e810edeb370616fd00ea872006e4726445557010` | the 1.1 Black Pearl, 5 pieces, with three rototoms |

`Black_Pearl_5pc.zip` comes from the AVL Drumkits 1.1 SFZ files kept in
[studiorack/avl-drumkits](https://github.com/studiorack/avl-drumkits) (commit
`b06cb2c27359cbc68a830a82bddced05bd73d1a0`, its `LICENSE`: CC BY-SA 3.0): the
author's `Black_Pearl_5pc.sfz` unchanged, the 133 samples it names unchanged, his
`LICENSE` and `README.md`, zipped by `dp_kit_build --pack`. It is the only AVL kit
here with rototoms (keys 61 to 63, high to low: Rototom 1 to 3);
`sfz-keys-black-pearl-5pc.json` is its map.

## Keys

The kits keep the author's keys. `sfz-keys-pearl-zeppelin.json`,
`sfz-keys-blonde-bop.json` and `sfz-keys-buskmans.json` say which DrumPersona
piece each key plays (as the General MIDI key of that piece);
`sfz-labels-buskmans.json` names Buskmans Holiday's percussion pads. The
index's `<Kit>` entries carry the same maps.

The drum kits follow a key map close to General MIDI but not identical (from
the author's note-name files,
[AVL-Drumkits-1.0-Midnams.zip](https://www.bandshed.net/sounds/midnams/AVL-Drumkits-1.0-Midnams.zip)):

| Key | Piece | | Key | Piece |
|---|---|---|---|---|
| 36 | kick | | 49 | crash 1 |
| 37 | snare side stick | | 50 | crash 1 choke |
| 38 | snare centre | | 51 | ride tip |
| 39 | hand clap | | 52 | ride choke |
| 40 | snare edge | | 53 | ride bell |
| 41 | floor tom centre | | 54 | tambourine |
| 42 | closed hat | | 55 | splash |
| 43 | floor tom edge / alt | | 56 | cowbell |
| 44 | pedal hat | | 57 | crash 2 |
| 45 | tom centre | | 58 | crash 2 choke |
| 46 | semi-open hat | | 59 | ride shank |
| 47 | tom edge / alt | | 60 | crash 3 |
| 48 | swish hat (General MIDI: a tom) | | 61-64 | roto toms, maracas |

*Buskmans Holiday* is a percussion set on its own map (the author's
`AVL-Drumkits-Percussion.midnam`).

Not played (no DrumPersona piece yet): Black Pearl and Red Zeppelin 48, 50,
52, 58, 59 and 60; the Blonde Bop kits 48, 50, 52, 58 and 59; Black Pearl 5pc
48, 50, 52, 58 and 59 (its 60, a china, plays China); Buskmans Holiday 50.
