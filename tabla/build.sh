#!/bin/bash
# SPDX-License-Identifier: MIT
# Build the Tabla kit's release file from its recordings, and check it the way DrumPersona plays it.
#
#   tabla/build.sh <dp_kit_build> <work folder>
#
# <dp_kit_build>: the tool built from DrumPersona (src/plugin/tools/kit_build.cpp, see its
# tools/README.md). Needs curl. The recordings come from Sonic Pi, at a fixed commit, each checked
# against the SHA-256 recorded here. Writes <work>/out/Tabla.zip (upload it to the release
# tabla-1.0) and prints its <Kit> entry for drumpersona-kits-index.xml in <work>/tabla.log.
set -euo pipefail

TOOL=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
WORK=$2
HERE=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$WORK/samples"
cd "$WORK"

# Sonic Pi at a fixed commit (2025-06-08); its etc/samples/README.md gives the samples' Freesound
# origin and the CC0 licence.
SONIC=https://raw.githubusercontent.com/sonic-pi-net/sonic-pi/7fefaeb318c8d0c99c5e2d18233709866ca546c1/etc/samples
while read -r sha name; do
    [ -f "samples/$name" ] || curl -sfL -o "samples/$name" "$SONIC/$name"
    echo "$sha  samples/$name" | shasum -a 256 -c - > /dev/null || { echo "$name: not the file recorded here" >&2; exit 1; }
done <<'EOF'
f5d5a59a674cc9b371ca6f5d10c807dbd74354064602aa7be385ce26f700e7b2 tabla_dhec.flac
ca96042eee5c10f4590da5e52f5f255210cc6e2c31e50e51d5fed62b2cc1f93a tabla_ghe1.flac
02fbfe4919aa6bb7540a69e9b233e8238447182922efd7c78fbf38075bf89f28 tabla_ghe2.flac
53d300a9fbcdeb50a093323a78219ae8b43fb690aa1a149117be02211d6ad3fd tabla_ghe3.flac
297cb521f94e69694987405a6409e7ce0bc6270e464e6f453580a4ededa56f61 tabla_ghe4.flac
d9eb69040c81347aca84abdb311c1dda0e36dc57457e981493fa057942bfa3d9 tabla_ghe7.flac
80168d8f8be81b17df8be6c0b8a3e6c2a68d848aa7e741ce111b1ed745c3bb35 tabla_ghe8.flac
1d6742207c77d6bba5a1ef83cf9642f056fac79384612abad669ec0c18c91b3b tabla_ke1.flac
0fcbede2a4c19a136f20820cfb6ab9d13a112fc55e54f0653a551e9e65dfcca4 tabla_ke2.flac
bd6b009e2759a38cea185deac3f47e7f870940256550afe4f0bb849133b7f5a0 tabla_ke3.flac
2cf51e38f5173d582d751c4333e5b658f02c01944a5b0d648ef83949edc92563 tabla_na.flac
02ebe246c1923fb790437ace7f67154e669b2373fe56a19413f34b416ecede58 tabla_re.flac
df730eddd8400d3163655033454cc223bda9c2a1c6b2d6068531f7cbf12b47b2 tabla_tas1.flac
ef40d32d60bb9759604de2b636014fa030242047073ebca5e887e7e160c685ff tabla_tas2.flac
a08af469a983cb7300ea1bbe848732f3dbd44e9a3a26e993aefb7070dd860e2c tabla_tas3.flac
276b07272060183dd8b5054b14b7bcd56328dd20a7b9a2c738a6f780c0635dd0 tabla_te1.flac
24f48d727d4c74cdd8c10ece1b7f24f00f5b063828a698fe1234b50ac8b08591 tabla_te2.flac
9a7d5e62650f765121b373cfdda7b914212af567057d8b2fbc96126ce1a21769 tabla_te_m.flac
5d4d9dfaf2c7e2894edca62882f19e4d42aeed5da0e8a3a98d204720d9803aa8 tabla_te_ne.flac
b86e20c4654a07c01524547b75600a73c19cb1ce826f5709e4f348e752246651 tabla_tun1.flac
7e86486ff31691db9d2884c81882956928b467057509fc86221412e167e1c801 tabla_tun2.flac
595aed5ce92e8ba5f07ea6c1c31dda321eec3e11a749d73e78af16d68e4592c0 tabla_tun3.flac
EOF
cp "$HERE/recipe.xml" recipe.xml
"$TOOL" recipe.xml --out out --id 5v7fqkpe --release tabla-1.0 > tabla.log
echo "Tabla: $(grep SHA-256 tabla.log)"
