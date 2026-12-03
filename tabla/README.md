# Tabla

A tabla played with the fingers: the **dayan** (the small, tuned drum) and the
**bayan** (the bass drum), 22 strokes recorded by **mmiron (Marius Miron)**.
A percussion set, not a drum kit. Built for DrumPersona, it plays in any SFZ
player (`Tabla/Tabla.sfz`) and in Decent Sampler (`Tabla/Tabla.dspreset`).

## How it is made

`recipe.xml` says which recording plays on which key; `build.sh` downloads the
recordings and builds the kit with DrumPersona's `dp_kit_build` (its
`tools/README.md`, "dp_kit_build"):

```
tabla/build.sh <path to dp_kit_build> <work folder>
```

The tool keeps the recordings' own sound. For each one it only cuts the
silence before and after the hit, fades the last 5 ms so a stroke cut while
still ringing never clicks, and evens the levels of the strokes that take turns
on one key (round robins). It writes them as FLAC (24 bits). The same recordings
always give the same `Tabla.zip`, byte for byte.

| Key | Pad (DrumPersona piece) | Stroke | Recordings (round robin) |
|---|---|---|---|
| 96 | Tun (hand drum 1 bass) | dayan, open, ringing | `tabla_tun1` to `tun3` |
| 97 | Na (hand drum 1 open) | dayan rim | `tabla_na`, `tas1` to `tas3` |
| 98 | Te (hand drum 1 slap) | dayan, closed | `tabla_te1`, `te2`, `te_ne`, `te_m` |
| 99 | Re (hand drum 1 mute) | dayan, closed | `tabla_re` |
| 100 | Ghe (hand drum 2 bass) | bayan, short | `tabla_ghe4`, `ghe8`, `ghe1` |
| 101 | Ghe open (hand drum 2 open) | bayan, long and ringing | `tabla_ghe2`, `ghe3`, `ghe7` |
| 102 | Ke (hand drum 2 slap) | bayan, flat-hand, closed | `tabla_ke1` to `ke3` |
| 103 | Dhec (hand drum 2 mute) | bayan, closed | `tabla_dhec` |

The ghe recordings are split by length. The short ones play the groove; the
long, ringing ones (`ghe2` rings for 2 s) are kept for accents.

The kit has **choke groups**, as a player's hand stops the skin. Ke and Dhec
cut a ringing Ghe (40 ms fade). Te and Re cut a ringing Tun or Na (30 ms). The
SFZ writes them as `group` / `off_by`, the Decent Sampler preset as `tags` /
`silencedByTags`.

Four recordings of the pack are not in the kit yet: `tabla_ghe5`, `ghe6`,
`na_o`, `na_s`.

## Source and licence

- Recordings: Freesound pack [tabla bols](https://freesound.org/people/mmiron/packs/8162/)
  by mmiron (sounds 130404 to 130430; for example
  [na.wav](https://freesound.org/s/130421/)). Sonic Pi ships them as
  `etc/samples/tabla_*.flac` and credits them under the account's former name,
  dio_333. `build.sh` downloads that copy, at Sonic Pi commit
  `7fefaeb318c8d0c99c5e2d18233709866ca546c1`, each file checked against the
  SHA-256 recorded in the script.
- Licence: [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/), public
  domain dedication, on each sound's page and in
  [Sonic Pi's samples README](https://github.com/sonic-pi-net/sonic-pi/blob/dev/etc/samples/README.md)
  (text in `LICENSE`). No attribution is required; credit is given anyway: mmiron
  (Marius Miron), and Sonic Pi (Sam Aaron) for keeping the files available.

| File | Release | Size | SHA-256 |
|---|---|---|---|
| `Tabla.zip` | [`tabla-1.0`](https://github.com/gaumondp/drumpersona-kits/releases/tag/tabla-1.0) | 1 MB | `480aaae5aacaba199ab1f09d973026c2e4ad26fa2dd6352eb2b99512844ac230` |
