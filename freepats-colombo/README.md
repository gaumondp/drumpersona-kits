# ColomboADK (FreePats)

The **Colombo Hydrogen Drumkit 1.0** by **Marcos Guglielmetti** (2006), assembled
for the **FreePats** project by Roberto (roberto@zenvoid.org), version
2020-05-30. An acoustic kit: a bass drum, two side sticks, three snares, three
toms (and their double strokes), four hi-hats (closed, open, semi-open, long
open), two crashes, two rides and their cups.

## The file

FreePats' own SFZ+FLAC release, files unchanged: its archive
[`ColomboADK-FreePats-SFZ+FLAC-20200530.7z`](https://github.com/freepats/colomboADK/releases/tag/2020-05-30)
of [freepats/colomboADK](https://github.com/freepats/colomboADK)
(SHA-256 `81579d1718e6b568e3e87369956b645e0af516fe2fb6c0d946ac340f788c21fe`),
unpacked and zipped again by `../tools/pack_sfz_kits.sh`. DrumPersona does not
open 7z archives; the zip is reproducible (the same files always give the same
SHA-256).

| File | Release | Size | SHA-256 |
|---|---|---|---|
| `ColomboADK-FreePats-SFZ-FLAC-20200530.zip` | [`freepats-colombo-sfz-2020-05-30`](https://github.com/gaumondp/drumpersona-kits/releases/tag/freepats-colombo-sfz-2020-05-30) | 9 MB | `0edda210eacb342e39e0f33e611c6bab6fce49fbd5a947a78d0f1d707ef2f5ff` |

## Licence

**GNU GPL version 2 or later, with an exception** (text of the GPL in
`LICENSE`). The author's notice, as it ships with the kit:

> As a special exception, if you create a composition which uses these sound
> samples and/or the hydrogen drumkit, and mix these sound samples and/or the
> hydrogen drumkit or unaltered portions of these sound samples and/or the
> hydrogen drumkit into the composition, these sound samples and/or the
> hydrogen drumkit do not by themselves cause the resulting composition to be
> covered by the GNU General Public License.

In short: music made with the kit is yours, under any licence. The kit itself,
shared or changed, stays under the GPL.

Credit: Marcos Guglielmetti (marcospcmusica@gmail.com) for the samples and the
Hydrogen kit; the FreePats project for the SFZ version.

## Keys

The kit keeps FreePats' keys, 48 to 69. `sfz-keys.json` says which DrumPersona
piece each key plays (as the General MIDI key of that piece); the index's
`<Kit>` carries the same map.

| Key | Sound | DrumPersona piece |
|---|---|---|
| 48 | bass drum | Kick |
| 49 | side stick | SideStick |
| 51 | snare drum | Snare |
| 52 | snare drum 2 | SnareRimshot |
| 54 | low tom | FloorTom |
| 55 | mid tom | LowTom |
| 56 | high tom | HighMidTom |
| 57 | closed hi-hat | ClosedHat |
| 58 | open hi-hat | OpenHat |
| 61 | crash (16") | Crash1 |
| 62 | ride (16") | Ride |
| 63 | cup (16") | RideBell |
| 64 | crash (20") | Crash2 |

Not played (no DrumPersona piece yet): 50 side stick 2, 53 dry snare, 59
semi-open hi-hat, 60 long open hi-hat, 65 ride (20"), 66 cup (20"), 67 to 69
the toms' double strokes. The kit has no pedal hi-hat.
