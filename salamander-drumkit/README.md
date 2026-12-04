# Salamander Drumkit

An acoustic kit recorded by **Alexander Holm** in his garage, on a kit he built
himself in 2009 (birch staves, very thick shells, a rope tuning system): an 18"
kick, a 12" rack tom, a 14" floor tom, two 14" snares, a 14" hi-hat, two rides,
three crashes, two chinas, a splash, a cowbell and a bell chime. It has few
velocity layers but many recordings per layer (20 closed hi-hats per layer),
played at random, so a programmed part never repeats the same hit.

## Source and licence

- Source: the author's own upload to the Internet Archive,
  [archive.org/details/SalamanderDrumkit](https://archive.org/details/SalamanderDrumkit)
  (2012-02-25), linked from the
  [author's page](https://rytmenpinne.wordpress.com/salamander-drumkit/):
  `salamanderDrumkit.tar.bz2`, SHA-256
  `34e746ec1721bb530b1caf5b17443ae3cde45a2cce1a80e2637e4c11d6f1e3f5`
  (MD5 `af8e2067668a7f438e7d981877fb771f`, as the archive lists it).
- Licence: [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/),
  text in `LICENSE`, as the archive and the kit's own README (`REAMDE`) state.
  The author writes that the share-alike condition applies only to the samples
  and to sample libraries made from them; music made with the kit may be
  licensed at will. Since 2022 his page also says the kit is in the public
  domain; this folder keeps the licence the files were published under.
- Credit: Alexander Holm (the recordings, the kit and its `.sfz`).

## What is changed, and why

`build.sh` makes the release file from the author's archive. The sounds are
his, at his levels, with his velocity layers, random choices and chokes; three
things are changed so the kit plays in time and without faults:

1. **The silence before each hit is cut.** The author's samples start 0 to 27
   ms before their hit, unevenly (median 7 ms; the kick about 11 ms, the snare
   3 ms, the ride and the cowbell 10 to 13 ms): played as they are, the kick
   lands about 8 ms after the snare, and the random choices shake in time.
   DrumPersona's `dp_kit_build --pack --trim` cuts it, keeping 1 ms before the
   hit, cuts the silence after the sound, and fades each sample's last 5 ms:
   the author notes that his samples end on a click (they were normalised after
   export), and 60 of them end loud. Nothing else is touched: no sample's level
   moves (each keeps its peak), and they are written as 24-bit FLAC (lossless)
   at their own rate and channels.
2. **One sample holds a whole take.** `kick_OH_P_1.wav` is 16 kicks over 43 s,
   not one: about one soft kick in nine played the whole take. Its region now
   ends after the first kick (`end=37515`, 0.78 s, where it has died under
   -70 dB; the second starts at 2.6 s).
3. **Two typos.** A soft open hi-hat's random range ended at `hirand=60`
   instead of `0.60`, so it played on top of the three after it; a bell chime's
   at `0.66s` instead of `0.66`.

The `.sfz` files keep every other byte as the author wrote them; only their
`sample=` paths point at the FLAC copies (`OH\kick_OH_FF_1.wav` becomes
`OH/kick_OH_FF_1.flac`). Four recordings the `.sfz` files do not use are not in
the release file (they are in the original). The original archive is in the
same release, unchanged.

| File | Release | Size | SHA-256 |
|---|---|---|---|
| `SalamanderDrumkit.zip` (trimmed, as DrumPersona installs it) | [`salamander-drumkit-2012`](https://github.com/gaumondp/drumpersona-kits/releases/tag/salamander-drumkit-2012) | 251 MB | `3b05153fe6573d8df9b74122c65359199c0c7f0fb9faf4de4df9afd0a652b92a` |
| `salamanderDrumkit.tar.bz2` (the author's archive, unchanged) | same | 370 MB | `34e746ec1721bb530b1caf5b17443ae3cde45a2cce1a80e2637e4c11d6f1e3f5` |

## Keys

The kit keeps the author's keys, which are far from General MIDI.
`sfz-keys.json` says which DrumPersona piece each key plays; the index's
`<Kit>` carries the same map.

| Key | Sound | DrumPersona piece |
|---|---|---|
| 35 | kick (the author's main) | Kick |
| 36 | kick 2 | Kick2 |
| 40 | snare 1 (14x5", the author's main) | Snare |
| 38 | snare 2 (14x6") | Snare2 |
| 41 | snare stick (cross-stick) | SideStick |
| 42 | hi-hat closed | ClosedHat |
| 44 | hi-hat foot (and stomp, at the top velocities) | PedalHat |
| 46 | hi-hat open | OpenHat |
| 45 | rack tom (12") | LowTom |
| 43 | floor tom (14") | FloorTom |
| 52, 53 | ride 1 and its bell | Ride, RideBell |
| 55 | crash 1 | Crash1 |
| 57 | crash 2 | Crash2 |
| 59 | china 1 | China |
| 63 | splash | Splash |
| 47 | cowbell | Cowbell |
| 48 | ride 2 | Ride2 |
| 42 at controller 64 = 60 | half-open hi-hat (the 4th of 7) | HalfOpenHat |

Key 42 holds the closed hi-hat and seven half-open ones, chosen by controller 64
(the pedal): the HalfOpenHat pad plays the middle one (controller 64 at 60), the
ClosedHat pad the closed one (at 0).

Not played (no DrumPersona piece yet): 37 and 39 the snares with their snares
off, 49 to 51 the second ride's bell, crash and choke, 54, 56, 58 and
61 the cymbal chokes, 60 the second china, 62 a third crash, 64 the bell chime.
