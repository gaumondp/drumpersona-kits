#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Check drumpersona-kits-index.xml by the rules DrumPersona holds it to.

    tools/check_index.py              the index alone (offline)
    tools/check_index.py --remote     also: every file is a release asset of this
                                      repository, of the size the index says
    tools/check_index.py --sha DIR    also: the files in DIR (by name) have the
                                      index's SHA-256

Exit 1 on any finding. DrumPersona's own tests apply the same rules to the copy
it embeds; keep the two lists of licences the same.
"""
import hashlib
import json
import os
import re
import sys
import urllib.parse
import urllib.request
import xml.etree.ElementTree as ET

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
INDEX = os.path.join(ROOT, "drumpersona-kits-index.xml")
REPO = "gaumondp/drumpersona-kits"
URL_PREFIX = f"https://github.com/{REPO}/releases/download/"
LICENCES = {"CC0-1.0", "CC-BY-3.0", "CC-BY-4.0", "CC-BY-SA-3.0", "CC-BY-SA-4.0", "MIT", "Apache-2.0",
            "GPL-2.0-or-later", "GPL-3.0-or-later", "LicenseRef-GeneralUser-GS-2.0"}
ID = re.compile(r"^[0-9abcdefghjkmnpqrstvwxyz]{8}$")
SHA = re.compile(r"^[0-9a-f]{64}$")
MAX_SIZE = 1 << 30
PIECES = {"Kick", "Kick2", "Snare", "SnareRimshot", "SideStick", "ClosedHat", "PedalHat", "OpenHat", "HighTom",
          "HighMidTom", "LowMidTom", "LowTom", "FloorTom", "LowFloorTom", "Ride", "RideBell", "Crash1", "Crash2",
          "China", "Splash", "Cowbell", "Tambourine", "Triangle", "CongaHigh", "CongaLow", "Bongo", "Timbale",
          "Maracas", "Cabasa", "Claves", "Guiro", "Agogo", "WoodBlock", "HandClap", "Sticks", "Snare2",
          "HalfOpenHat", "Ride2", "Rototom1", "Rototom2", "Rototom3", "Rototom4", "BrushSweep"}
# The percussion slots: four hand drums of four sounds, eight percussions of two.
PIECES |= {f"HandDrum{d}{s}" for d in range(1, 5) for s in ("Bass", "Open", "Slap", "Mute")}
PIECES |= {f"Perc{p}{s}" for p in range(1, 9) for s in ("Main", "Alt")}
MAX_LABEL = 40
# DrumPersona's style families (each style's family=""): a kit's families="" names some of them, so the
# drummers its styles suggest are suggested the kit. Keep this list the same as DrumPersona's styles.
FAMILIES = {"Rock 50s-60s", "Rock 70s", "Rock 80s & New Wave", "Rock 90s-today", "Prog", "Metal",
            "Electronic & Hip-Hop", "Soul, Funk & Gospel", "Blues & Roots", "Jazz & Fusion", "Latin & Brazilian",
            "Caribbean & African", "Polyrhythms"}


def check(root):
    findings, kits, ids = [], [], set()
    if root.tag != "KitIndex" or root.get("schemaVersion") != "1":
        return ["the root must be <KitIndex schemaVersion=\"1\">"], kits
    if not (root.get("revision") or "").isdigit():
        findings.append("revision must be a whole number")
    for col in root.findall("Collection"):
        cid = col.get("id", "?")
        for attr in ("id", "name", "author", "licence", "source"):
            if not col.get(attr):
                findings.append(f"collection {cid}: no {attr}")
        if col.get("licence") not in LICENCES:
            findings.append(f"collection {cid}: licence {col.get('licence')} is not in the accepted list")
        if not (col.get("source") or "").startswith("https://"):
            findings.append(f"collection {cid}: source is not https")
        if not os.path.isdir(os.path.join(ROOT, cid)):
            findings.append(f"collection {cid}: no folder of that name")
        for kit in col.findall("Kit"):
            kid = kit.get("id", "?")
            where = f"kit {kid} ({kit.get('name')})"
            if not ID.match(kid):
                findings.append(f"{where}: id is not 8 Crockford base32 characters")
            if kid in ids:
                findings.append(f"{where}: id used twice")
            ids.add(kid)
            if not kit.get("name"):
                findings.append(f"{where}: no name")
            if kit.get("nature") not in ("drums", "percussion"):
                findings.append(f"{where}: nature must be drums or percussion")
            url = kit.get("url") or ""
            if not url.startswith(URL_PREFIX):
                findings.append(f"{where}: url is not a release asset of {REPO}")
            # format="sf2" (the default): an .sf2; format="sfz": a .zip holding the .sfz that sfz="" names.
            fmt = kit.get("format", "sf2")
            if fmt == "sfz":
                sfz = kit.get("sfz") or ""
                parts = sfz.split("/")
                if not sfz.endswith(".sfz") or "\\" in sfz or sfz.startswith("/") or ".." in parts or len(sfz) > 200:
                    findings.append(f"{where}: sfz must name the .sfz inside the archive (a relative path)")
                if not url.endswith(".zip"):
                    findings.append(f"{where}: an SFZ kit's url must be a .zip")
            elif fmt == "sf2":
                if not url.endswith(".sf2"):
                    findings.append(f"{where}: a SoundFont kit's url must be an .sf2")
            else:
                findings.append(f"{where}: format must be sf2 or sfz")
            if not SHA.match(kit.get("sha256") or ""):
                findings.append(f"{where}: sha256 is not 64 lowercase hex digits")
            size = kit.get("size") or ""
            if not size.isdigit() or not 0 < int(size) <= MAX_SIZE:
                findings.append(f"{where}: size must be 1 byte to 1 GB")
            # pieces="": what the kit plays (dp_kit_build measures it); families="": the style families it suits.
            plays = (kit.get("pieces") or "").split()
            for p in plays:
                if p not in PIECES:
                    findings.append(f"{where}: pieces names an unknown piece {p}")
            families = [f for f in (kit.get("families") or "").split("|")] if kit.get("families") else []
            for f in families:
                if f not in FAMILIES:
                    findings.append(f"{where}: {f!r} is not one of DrumPersona's style families")
            if len(set(families)) != len(families):
                findings.append(f"{where}: a family is named twice")
            for key in kit.findall("Key"):
                if key.get("piece") not in PIECES:
                    findings.append(f"{where}: unknown piece {key.get('piece')}")
                elif plays and key.get("none") != "true" and key.get("piece") not in plays:
                    findings.append(f"{where}: a Key maps {key.get('piece')}, which pieces does not list")
                if key.get("none") != "true" and not (key.get("key") or "").isdigit():
                    findings.append(f"{where}: a Key needs key=\"0..127\" or none=\"true\"")
                elif key.get("none") != "true" and int(key.get("key")) > 127:
                    findings.append(f"{where}: key above 127")
                if key.get("articulation") not in (None, "Brush", "Mallet"):
                    findings.append(f"{where}: a Key's articulation must be Brush or Mallet")
                for name, value in key.attrib.items():
                    # A controller the key plays with (cc64="60": the hi-hat's opening), as DrumPersona reads it.
                    if name.startswith("cc") and not (name[2:].isdigit() and int(name[2:]) <= 127
                                                      and value.isdigit() and int(value) <= 127):
                        findings.append(f"{where}: a Key's controller must be cc0..cc127 at 0..127")
                label = key.get("label")
                if label is not None and not (0 < len(label.encode("utf-8")) <= MAX_LABEL):
                    findings.append(f"{where}: a Key's label must be 1 to {MAX_LABEL} bytes")
            seen = set()
            for p in kit.findall("Preset"):
                bank, number = p.get("bank") or "", p.get("preset") or ""
                if not (bank.isdigit() and number.isdigit() and int(bank) <= 128 and int(number) <= 127):
                    findings.append(f"{where}: a Preset needs bank=\"0..128\" and preset=\"0..127\"")
                elif (bank, number) in seen:
                    findings.append(f"{where}: preset {bank}:{number} listed twice")
                seen.add((bank, number))
            kits.append(kit)
    return findings, kits


def remote(kits):
    findings = []
    assets = {}
    with urllib.request.urlopen(f"https://api.github.com/repos/{REPO}/releases?per_page=100", timeout=30) as r:
        for rel in json.load(r):
            for a in rel["assets"]:
                assets[a["browser_download_url"]] = a["size"]
    for kit in kits:
        url = kit.get("url")
        if url not in assets:
            findings.append(f"kit {kit.get('id')}: no such release asset: {url}")
        elif str(assets[url]) != kit.get("size"):
            findings.append(f"kit {kit.get('id')}: the asset is {assets[url]} bytes, the index says {kit.get('size')}")
    return findings


def local_sha(kits, folder):
    findings = []
    for kit in kits:
        path = os.path.join(folder, urllib.parse.unquote(kit.get("url").rsplit("/", 1)[1]))
        if not os.path.isfile(path):
            findings.append(f"kit {kit.get('id')}: {path} not found")
            continue
        h = hashlib.sha256()
        with open(path, "rb") as f:
            for block in iter(lambda: f.read(1 << 20), b""):
                h.update(block)
        if h.hexdigest() != kit.get("sha256"):
            findings.append(f"kit {kit.get('id')}: {path} has SHA-256 {h.hexdigest()}")
    return findings


def main(argv):
    findings, kits = check(ET.parse(INDEX).getroot())
    if "--remote" in argv:
        findings += remote(kits)
    if "--sha" in argv:
        findings += local_sha(kits, argv[argv.index("--sha") + 1])
    for f in findings:
        print(f)
    print(f"{len(kits)} kits, {len(findings)} findings")
    return 1 if findings else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
