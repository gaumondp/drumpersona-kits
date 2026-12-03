#!/bin/bash
# SPDX-License-Identifier: MIT
# Make the SFZ release files of drumpersona-kits from their authors' own downloads, and check each
# kit the way DrumPersona plays it.
#
#   tools/pack_sfz_kits.sh <dp_kit_build> <work folder>
#
# <dp_kit_build>: the tool built from DrumPersona (src/plugin/tools/kit_build.cpp, see its
# tools/README.md). Needs curl, unzip and 7zz (7-Zip; Homebrew: sevenzip). Each download is checked
# against the SHA-256 recorded here; the files are never changed: the AVL archives are uploaded as
# their author ships them, the FreePats 7z archives are unpacked and zipped again, as they are.
# The <Kit> entries for drumpersona-kits-index.xml are printed in <work folder>/*.log.
set -euo pipefail

TOOL=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
WORK=$2
HERE=$(cd "$(dirname "$0")/.." && pwd)
mkdir -p "$WORK"
cd "$WORK"

fetch() { # url name sha256
    [ -f "$2" ] || curl -sfL -A "Mozilla/5.0" -o "$2" "$1"
    echo "$3  $2" | shasum -a 256 -c - > /dev/null || { echo "$2: not the file recorded here" >&2; exit 1; }
}

# AVL Drumkits (Glen MacArthur, CC BY-SA 3.0): https://www.bandshed.net/sounds/AVLDrumkits_SFZ/
AVL=https://www.bandshed.net/sounds/AVLDrumkits_SFZ
avl() { # zip sha folder sfz name id keys [labels] [nature]
    fetch "$AVL/$1" "$1" "$2"
    rm -rf "$3" && unzip -q "$1"
    local args=(--pack "$3" --sfz "$4" --name "$5" --id "$6" --keys "$HERE/avl-drumkits/$7" --archive "$1"
                --release avl-drumkits-sfz-2023 --out out --nature "${9:-drums}")
    [ -n "${8:-}" ] && args+=(--labels "$HERE/avl-drumkits/$8")
    "$TOOL" "${args[@]}" > "$6.log"
    echo "$5: $(grep SHA-256 "$6.log")"
}
avl BLACK_PEARL_2023_repack.zip 1ab43270ce4ea5d8794e98b158210a566e431d7e76646ef778ebabafba807609 \
    BLACK_PEARL_2023_repack Black_Pearl_2023_repack.sfz "Black Pearl" nemfgz5n sfz-keys-pearl-zeppelin.json
avl RED_ZEPPELIN_2023_repack.zip 9f5c5e5a76decae7eb63b2242f91a51210e91f7e5bb57587352c544721b1012f \
    RED_ZEPPELIN_2023_repack Red_Zeppelin_2023_repack.sfz "Red Zeppelin" 3nqmfnn7 sfz-keys-pearl-zeppelin.json
avl BLONDE_BOP_SFZ.zip a89629acd89a888e628bc790e1d3406bb03f6b9ad9b7f634298b23d79c8c5d2d \
    BLONDE_BOP_SFZ BLONDE_BOP.sfz "Blonde Bop" x87v6yec sfz-keys-blonde-bop.json
avl BLONDE_BOP_HR_SFZ.zip 761c2b7492d2793662d76b6f2b89a72ac48fb547d6e5d4d0561bbdea28aa1468 \
    BLONDE_BOP_HR_SFZ BLONDE_BOP_HR.sfz "Blonde Bop HR" e9crw7fh sfz-keys-blonde-bop.json
avl BUSKMANS_HOLIDAY_SFZ.zip ed0108935710e210df1b016229167045fc025212df40082f34bf5061d6b9be82 \
    BUSKMANS_HOLIDAY_SFZ Buskmans_Holiday.sfz "Buskmans Holiday" f7sdamnv sfz-keys-buskmans.json \
    sfz-labels-buskmans.json percussion

# FreePats (https://github.com/freepats): SFZ+FLAC releases, 7z.
freepats() { # repo tag 7z sha folder sfz name id keys [labels] [nature] release
    fetch "https://github.com/freepats/$1/releases/download/$2/$(printf '%s' "$3" | sed 's/+/%2B/g')" "$3" "$4"
    rm -rf "$5" && 7zz x -y "$3" > /dev/null
    local args=(--pack "$5" --sfz "$6" --name "$7" --id "$8" --keys "$9" --release "${12}" --out out
                --nature "${11}")
    [ -n "${10}" ] && args+=(--labels "${10}")
    "$TOOL" "${args[@]}" > "$8.log"
    echo "$7: $(grep SHA-256 "$8.log")"
}
freepats world-percussion 2020-09-05 "WorldPercussion-SFZ+FLAC-20200905.7z" \
    6e103538dc729a52122911d9ed1006a7e156e62cc12f916a91fe18e5b891d2f6 "WorldPercussion SFZ+FLAC-20200905" \
    "WorldPercussion 20200905.sfz" "World Percussion" 1vw3x27z "$HERE/freepats-world-percussion/sfz-keys.json" \
    "$HERE/freepats-world-percussion/sfz-labels.json" percussion freepats-world-percussion-sfz-2020-09-05
freepats colomboADK 2020-05-30 "ColomboADK-FreePats-SFZ+FLAC-20200530.7z" \
    81579d1718e6b568e3e87369956b645e0af516fe2fb6c0d946ac340f788c21fe "ColomboADK FreePats SFZ+FLAC-20200530" \
    "ColomboADK FreePats 20200530.sfz" "ColomboADK" rfkrz2g9 "$HERE/freepats-colombo/sfz-keys.json" "" drums \
    freepats-colombo-sfz-2020-05-30
freepats muldjordkit 2020-10-18 "MuldjordKit-SFZ+FLAC-20201018.7z" \
    89261006296a9a4d93dfda2c1c5a3925215e24329f408c2c8bc1bcf6ea123c8f "MuldjordKit SFZ+FLAC-20201018" \
    "MuldjordKit 20201018.sfz" "MuldjordKit" 5yz7h1cb "$HERE/freepats-muldjordkit/sfz-keys.json" "" drums \
    freepats-muldjordkit-sfz-2020-10-18

echo "The release files are in $WORK/out (FreePats) and $WORK (AVL, unchanged)."
