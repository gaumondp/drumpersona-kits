# World Percussion (FreePats)

Hand percussion from the **FreePats** project (version 2020-09-05): cajón
flamenco, bongos, egg shakers, tambourine, hand clap, claves, castanets, congas,
maracas and darbuka. Recorded in 2019 by Xavimart (Javier), Gonzalo and Roberto
from Xavimart's collection of instruments; the claves and congas come from the
Versilian Community Sample Library (CC0). A percussion set, not a drum kit.

## The file

FreePats' own SFZ+FLAC release, files unchanged: its archive
[`WorldPercussion-SFZ+FLAC-20200905.7z`](https://github.com/freepats/world-percussion/releases/tag/2020-09-05)
of [freepats/world-percussion](https://github.com/freepats/world-percussion)
(SHA-256 `6e103538dc729a52122911d9ed1006a7e156e62cc12f916a91fe18e5b891d2f6`),
unpacked and zipped again by `../tools/pack_sfz_kits.sh`. DrumPersona does not
open 7z archives; the zip is reproducible (the same files always give the same
SHA-256).

| File | Release | Size | SHA-256 |
|---|---|---|---|
| `WorldPercussion-SFZ-FLAC-20200905.zip` | [`freepats-world-percussion-sfz-2020-09-05`](https://github.com/gaumondp/drumpersona-kits/releases/tag/freepats-world-percussion-sfz-2020-09-05) | 7 MB | `9055eb274ad97a873328fadc90e900aa15d20a57041250a795756e694694435b` |

## Licence

[CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/), public domain
dedication (text in `LICENSE`). No attribution is required; credit is given
anyway: FreePats, Xavimart, Gonzalo and Roberto, Versilian Studios.

## Keys

The set keeps FreePats' keys, 48 to 71. `sfz-keys.json` says which DrumPersona
pieces each key plays (as the General MIDI keys of those pieces; a sound can
play two, such as the tambourine), and `sfz-labels.json` names the pads of the
percussion slots. The index's `<Kit>` carries the same map.

| Key | Sound | DrumPersona piece (pad name) |
|---|---|---|
| 48, 49, 50 | cajón flamenco 1, 3, 2 | HandDrum2Open, HandDrum2Slap, HandDrum2Bass (Cajón) |
| 51, 52, 53 | bongo muted, high, low | HandDrum3Mute, HandDrum3Open (and Bongo), HandDrum3Bass (Bongo) |
| 54, 55 | egg shaker slow, fast | Perc1Main, Perc1Alt (Egg shaker) |
| 57, 58 | tambourine, tambourine fast | Tambourine and Perc3Main, Perc3Alt (Tambourine) |
| 59 | hand clap | HandClap |
| 60 | claves | Claves |
| 61 | castanets | Perc2Main (Castanets) |
| 63, 64 | conga high, low | CongaHigh, CongaLow |
| 67, 68 | maracas forward, backward | Maracas and Perc4Main, Perc4Alt (Maracas) |
| 69, 70, 71 | darbuka doom, tak, pa | HandDrum1Bass, HandDrum1Open, HandDrum1Slap (Darbuka) |

Not played (no DrumPersona piece yet): 56 egg shaker soft, 62 conga, 65 conga
muted, 66 conga low muted.
