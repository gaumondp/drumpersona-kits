#!/bin/bash
# SPDX-License-Identifier: MIT
# Build the Salamander Drumkit's release file from the author's archive, and check it the way
# DrumPersona plays it.
#
#   salamander-drumkit/build.sh <dp_kit_build> <work folder>
#
# <dp_kit_build>: the tool built from DrumPersona (src/plugin/tools/kit_build.cpp, see its
# tools/README.md). Needs curl and tar. The archive is the author's own upload to the Internet
# Archive, checked against the SHA-256 recorded here. Writes <work>/out/SalamanderDrumkit.zip
# (upload it, with the original archive, to the release salamander-drumkit-2012) and prints its
# <Kit> entry for drumpersona-kits-index.xml in <work>/salamander.log.
set -euo pipefail

TOOL=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
WORK=$2
HERE=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$WORK"
cd "$WORK"

ARCHIVE=salamanderDrumkit.tar.bz2
[ -f "$ARCHIVE" ] || curl -sfL -o "$ARCHIVE" "https://archive.org/download/SalamanderDrumkit/$ARCHIVE"
echo "34e746ec1721bb530b1caf5b17443ae3cde45a2cce1a80e2637e4c11d6f1e3f5  $ARCHIVE" | shasum -a 256 -c - > /dev/null \
    || { echo "$ARCHIVE: not the file recorded here" >&2; exit 1; }

# The archive holds the kit's files at its root: unpacked into a folder of the kit's name.
rm -rf SalamanderDrumkit && mkdir SalamanderDrumkit
tar -xjf "$ARCHIVE" -C SalamanderDrumkit

# Three faults of the .sfz files, fixed (README.md, "What is changed"):
# - a soft open hi-hat's random range ends at 0.60, not 60 (else it plays on top of the three after it);
# - a bell chime's ends at 0.66, not "0.66s";
# - kick_OH_P_1.wav is a whole take of 16 kicks over 43 s, not one: its region ends after the first
#   (frame 37515 of the trimmed file, 0.78 s, where that kick stays under -70 dB; the second is at 2.6 s).
for f in SalamanderDrumkit/*.sfz; do
    perl -pi -e 's/^(<region> sample=OH\\hihatOpen_OH_P_4\.wav lorand=0\.45 hirand=)60$/${1}0.60/;
                 s/^(<region> sample=OH\\bellchime_F_2\.wav lorand=0\.33 hirand=0\.66)s$/$1/;
                 s/^(<region> sample=OH\\kick_OH_P_1\.wav lorand=0 hirand=0\.11)$/$1 end=37515/' "$f"
done
[ "$(grep -c 'hirand=60$\|hirand=0\.66s$' SalamanderDrumkit/*.sfz | awk -F: '{ n += $2 } END { print n }')" = 0 ] \
    && [ "$(grep -c 'kick_OH_P_1\.wav lorand=0 hirand=0\.11 end=37515$' SalamanderDrumkit/ALL.sfz)" = 1 ] \
    || { echo "the .sfz fixes did not apply" >&2; exit 1; }

# Each sample's silence before the hit cut and its end faded (see README.md); the .sfz files
# keep every byte but their sample= paths.
"$TOOL" --pack SalamanderDrumkit --sfz ALL.sfz --name "Salamander Drumkit" --id 4qkz8w2d \
    --keys "$HERE/sfz-keys.json" --nature drums --release salamander-drumkit-2012 \
    --trim trimmed --out out > salamander.log
echo "Salamander Drumkit: $(grep SHA-256 salamander.log)"
