# drumpersona-kits

Free, openly licensed sampled drum kits for
[DrumPersona](https://github.com/gaumondp/drumpersona), kept in one place so
they stay available. DrumPersona installs them from its **Kit Library**, or
imports a downloaded one with **Edit kit → Import .sf2 / .sfz…**.

Each kit ships in the format its author made it in, the richest one:

- **SFZ** (`.zip`: the `.sfz` and its WAV or FLAC samples), for kits published
  as SFZ, and for kits built here from recordings. SFZ keeps every velocity
  layer, round robin and choke group. Any SFZ player can play them too
  (sfizz, Sforzando).
- **SoundFont 2** (`.sf2`), for kits made as SoundFonts (GeneralUser GS,
  MuseScore General). Any SoundFont player can play them too.

Each kit is copied here as its author published it (or built from its author's
recordings, see "Adding a kit"), and keeps its author's licence. This
repository is not affiliated with the authors of the kits.

## The kits

The files are attached to the [Releases](https://github.com/gaumondp/drumpersona-kits/releases)
of this repository (one release per collection), not stored in its history.
Each collection's folder holds its author, source, licence text, checksums and
key map. `drumpersona-kits-index.xml` lists the kits for DrumPersona; the table
below is written from it by `tools/write_readme.py`, and `tools/check_index.py`
checks it (`--remote`: against the releases; `--sha DIR`: against the files).

<!-- kits:begin -->
| Kit | Collection | Author | Licence | What it is | Suits | Format | Size | File |
|---|---|---|---|---|---|---|---|---|
| Black Pearl | [AVL Drumkits](avl-drumkits/) | Glen MacArthur | CC BY-SA 3.0 | drum kit | Rock 50s-60s · Rock 70s · Blues & Roots · Soul, Funk & Gospel · Caribbean & African | SFZ | 14 MB | [BLACK_PEARL_2023_repack.zip](https://github.com/gaumondp/drumpersona-kits/releases/download/avl-drumkits-sfz-2023/BLACK_PEARL_2023_repack.zip) |
| Red Zeppelin | [AVL Drumkits](avl-drumkits/) | Glen MacArthur | CC BY-SA 3.0 | drum kit | Rock 70s · Rock 80s & New Wave · Prog · Blues & Roots | SFZ | 17 MB | [RED_ZEPPELIN_2023_repack.zip](https://github.com/gaumondp/drumpersona-kits/releases/download/avl-drumkits-sfz-2023/RED_ZEPPELIN_2023_repack.zip) |
| Blonde Bop | [AVL Drumkits](avl-drumkits/) | Glen MacArthur | CC BY-SA 3.0 | drum kit | Jazz & Fusion · Latin & Brazilian · Blues & Roots | SFZ | 18 MB | [BLONDE_BOP_SFZ.zip](https://github.com/gaumondp/drumpersona-kits/releases/download/avl-drumkits-sfz-2023/BLONDE_BOP_SFZ.zip) |
| Blonde Bop HR | [AVL Drumkits](avl-drumkits/) | Glen MacArthur | CC BY-SA 3.0 | drum kit | Jazz & Fusion · Latin & Brazilian · Blues & Roots | SFZ | 16 MB | [BLONDE_BOP_HR_SFZ.zip](https://github.com/gaumondp/drumpersona-kits/releases/download/avl-drumkits-sfz-2023/BLONDE_BOP_HR_SFZ.zip) |
| Black Pearl 5pc | [AVL Drumkits](avl-drumkits/) | Glen MacArthur | CC BY-SA 3.0 | drum kit | Rock 70s · Rock 80s & New Wave · Prog · Jazz & Fusion | SFZ | 8 MB | [Black_Pearl_5pc.zip](https://github.com/gaumondp/drumpersona-kits/releases/download/avl-drumkits-1.1/Black_Pearl_5pc.zip) |
| Buskmans Holiday | [AVL Drumkits](avl-drumkits/) | Glen MacArthur | CC BY-SA 3.0 | percussion | Latin & Brazilian · Caribbean & African | SFZ | 21 MB | [BUSKMANS_HOLIDAY_SFZ.zip](https://github.com/gaumondp/drumpersona-kits/releases/download/avl-drumkits-sfz-2023/BUSKMANS_HOLIDAY_SFZ.zip) |
| Salamander Drumkit | [Salamander Drumkit](salamander-drumkit/) | Alexander Holm | CC BY-SA 3.0 | drum kit | Rock 90s-today · Rock 70s · Prog · Polyrhythms | SFZ | 251 MB | [SalamanderDrumkit.zip](https://github.com/gaumondp/drumpersona-kits/releases/download/salamander-drumkit-2012/SalamanderDrumkit.zip) |
| MuldjordKit | [MuldjordKit (FreePats)](freepats-muldjordkit/) | Lars Muldjord, FreePats | CC BY 4.0 | drum kit | Metal · Rock 90s-today · Prog | SFZ | 157 MB | [MuldjordKit-SFZ-FLAC-20201018.zip](https://github.com/gaumondp/drumpersona-kits/releases/download/freepats-muldjordkit-sfz-2020-10-18/MuldjordKit-SFZ-FLAC-20201018.zip) |
| ColomboADK | [ColomboADK (FreePats)](freepats-colombo/) | Marcos Guglielmetti, FreePats | GPL-2.0-or-later | drum kit | Rock 90s-today · Rock 70s · Blues & Roots | SFZ | 9 MB | [ColomboADK-FreePats-SFZ-FLAC-20200530.zip](https://github.com/gaumondp/drumpersona-kits/releases/download/freepats-colombo-sfz-2020-05-30/ColomboADK-FreePats-SFZ-FLAC-20200530.zip) |
| World Percussion | [World Percussion (FreePats)](freepats-world-percussion/) | FreePats | CC0 | percussion | Latin & Brazilian · Caribbean & African | SFZ | 7 MB | [WorldPercussion-SFZ-FLAC-20200905.zip](https://github.com/gaumondp/drumpersona-kits/releases/download/freepats-world-percussion-sfz-2020-09-05/WorldPercussion-SFZ-FLAC-20200905.zip) |
| Tabla | [Tabla](tabla/) | mmiron (Marius Miron) | CC0 | percussion | — | SFZ | 1 MB | [Tabla.zip](https://github.com/gaumondp/drumpersona-kits/releases/download/tabla-1.0/Tabla.zip) |
| GeneralUser GS 2.0.3 | [GeneralUser GS](generaluser-gs/) | S. Christian Collins | GeneralUser GS License v2.0 (sample origin not guaranteed) | drum kit | Electronic & Hip-Hop · Rock 80s & New Wave · Soul, Funk & Gospel | SoundFont | 31 MB | [GeneralUser-GS-2.0.3.sf2](https://github.com/gaumondp/drumpersona-kits/releases/download/generaluser-gs-2.0.3/GeneralUser-GS-2.0.3.sf2) |
| MuseScore General 0.2 | [MuseScore General](musescore-general/) | S. Christian Collins, Frank Wen (FluidR3) | MIT (sample origin not guaranteed) | drum kit | Electronic & Hip-Hop · Rock 80s & New Wave · Soul, Funk & Gospel | SoundFont | 20 MB | [MuseScore_General-Drums-0.2.sf2](https://github.com/gaumondp/drumpersona-kits/releases/download/musescore-general-drums-0.2/MuseScore_General-Drums-0.2.sf2) |
<!-- kits:end -->

An SFZ kit keeps its author's keys. Where they are not the General MIDI ones,
its `<Kit>` in the index says which key plays each DrumPersona piece, so the
files themselves are never changed. In DrumPersona, a pad whose sound is not
the piece it names can still be redirected with **Edit kit**.

## Making the release files

- `tools/pack_sfz_kits.sh <dp_kit_build> <work>` downloads the authors' SFZ
  releases, checks each against the SHA-256 it records, and checks each kit as
  DrumPersona plays it. The AVL archives are uploaded unchanged; the FreePats
  `.7z` archives are unpacked and zipped again, reproducibly (needs `7zz`).
  The key maps it reads are each collection's `sfz-keys*.json` (and
  `sfz-labels*.json` for the pad names). It also lists the keys of each kit
  that no DrumPersona piece plays, which the collection's README names.
- `tabla/build.sh <dp_kit_build> <work>` builds the Tabla kit from its
  recordings and its `recipe.xml`.
- `salamander-drumkit/build.sh <dp_kit_build> <work>` builds the Salamander
  Drumkit from the author's archive: each sample's silence before the hit cut
  and its end faded (`dp_kit_build --pack --trim`), three faults of its `.sfz`
  fixed (see its README).
- `dp_kit_build` is DrumPersona's tool (`src/plugin/tools/kit_build.cpp`,
  documented in its `tools/README.md`). Each script prints the `<Kit>` entry,
  size and SHA-256 of every file it makes.
- `tools/extract_drums.py` makes the drum-kit file of MuseScore General from
  the whole bank (see its folder).

## Adding a kit

A kit is added only when:

1. its author states an open licence on their own page (CC0, CC BY, CC BY-SA,
   MIT, Apache-2.0, GPL, or an author's own licence that allows redistribution
   and changes), not only a re-uploader or an archive;
2. the file is copied unchanged from the author's own release (extracted from
   its archive if it ships in one), or, for a kit built here from single
   recordings, the recordings are downloaded unchanged by a script that checks
   their SHA-256, and a `recipe.xml` beside it says how they play;
3. its source page, the file's date, its licence and its SHA-256 are recorded in
   its collection's folder, with the licence text;
4. its `<Kit>` says what it plays and what it suits: `pieces="..."`, the
   pieces `dp_kit_build` measured (it prints them), and, for a drum kit,
   `families="..."`, the DrumPersona style families it is made for (the
   *Suits* column above). DrumPersona suggests a kit to the drummers of those
   styles, and to a percussionist by the pieces it plays.

`tools/check_index.py` holds the index to these rules (`tools/test_check_index.py`
tests it), and a check runs them on every push to `kits` and every pull request,
with the README's table and the release files.

When a file holds many presets of which only some are kits worth picking (variants
for compatibility, sound effects), its `<Kit>` lists the ones DrumPersona installs
with `<Preset bank="" preset=""/>`; the file itself is not changed. How DrumPersona
turns each element of the index into its lists and menus is written at the top of
`drumpersona-kits-index.xml`.

A kit's keys are never changed in its files: the index maps them. A file may
be **changed** here only to make it usable as a drum kit (today: the drum kits
of MuseScore General taken out of its 216 MB bank; the Salamander Drumkit's
samples starting on their hit and its `.sfz` faults fixed), and only when its licence
allows changes (no ND licence). Then the original is kept unchanged next to it, the
change is explained in the collection's README with the reason, the script that
makes it is in the folder, and the changed file keeps the original's licence
(and the same licence again for a share-alike one).

Kits under a non-commercial (NC) or no-derivatives (ND) licence, or of unknown
origin, are not added. When an author says the origin of some samples is not
fully known, the kit is marked so in the table and its README. A new version of
a collection is a new release; a published release is never changed.

## Licence of this repository

Each kit file is under its author's licence (see its folder). The README files
of this repository are under CC BY-SA 3.0.
