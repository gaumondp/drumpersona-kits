#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Tests of check_index.py's rules on small indexes (python3 tools/test_check_index.py)."""
import os
import sys
import unittest
import xml.etree.ElementTree as ET

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import check_index  # noqa: E402

SHA = "a" * 64
URL = "https://github.com/gaumondp/drumpersona-kits/releases/download/tabla-1.0/Tabla.zip"


def index(kit_attrs="", body=""):
    """An index of one SFZ kit in the tabla collection (a folder of this repository)."""
    return ET.fromstring(
        '<KitIndex schemaVersion="1" revision="1"><Collection id="tabla" name="Tabla" author="a" licence="CC0-1.0" '
        'source="https://example.org/"><Kit id="5v7fqkpe" name="Tabla" nature="percussion" format="sfz" '
        f'sfz="Tabla/Tabla.sfz" sha256="{SHA}" size="10" url="{URL}" {kit_attrs}>{body}</Kit></Collection></KitIndex>')


class Rules(unittest.TestCase):
    def findings(self, *args):
        return check_index.check(index(*args))[0]

    def test_a_good_kit_has_no_finding(self):
        self.assertEqual(self.findings('pieces="HandDrum1Bass Tambourine" families="Latin &amp; Brazilian"',
                                       '<Key piece="HandDrum1Bass" key="96"/>'), [])

    def test_pieces_are_drumpersona_pieces(self):
        self.assertEqual(len(self.findings('pieces="HandDrum1Bass Gong"')), 1)

    def test_families_are_drumpersona_style_families(self):
        self.assertEqual(len(self.findings('families="Jazz &amp; Fusion|Jazz"')), 1)  # "Jazz" is no family
        self.assertEqual(len(self.findings('families="Metal|Metal"')), 1)  # twice

    def test_a_key_plays_a_piece_the_kit_says_it_plays(self):
        # pieces="" lists what sounds: a Key on a piece outside it maps a sound the kit does not have.
        self.assertEqual(len(self.findings('pieces="Tambourine"', '<Key piece="HandDrum1Bass" key="96"/>')), 1)
        self.assertEqual(self.findings('pieces="Tambourine"', '<Key piece="Kick" none="true"/>'), [])

    def test_a_key_may_play_with_a_controller(self):
        self.assertEqual(self.findings('pieces="HalfOpenHat"', '<Key piece="HalfOpenHat" key="42" cc64="60"/>'), [])
        for bad in ('cc64="128"', 'cc128="60"', 'cc64="x"', 'ccx="1"'):
            self.assertEqual(len(self.findings('', f'<Key piece="HalfOpenHat" key="42" {bad}/>')), 1, bad)

    def test_a_key_may_give_a_brush_or_mallet_stroke_its_own_key(self):
        self.assertEqual(self.findings('pieces="Snare"', '<Key piece="Snare" articulation="Brush" key="70"/>'), [])
        self.assertEqual(len(self.findings('pieces="Snare"', '<Key piece="Snare" articulation="Flam" key="70"/>')), 1)
        self.assertEqual(len(self.findings('pieces="Snare"', '<Key piece="Snare" articulation="Brush"/>')), 1)

    def test_the_shipped_index_passes(self):
        findings, kits = check_index.check(ET.parse(check_index.INDEX).getroot())
        self.assertEqual(findings, [])
        for kit in kits:  # every kit says what it plays, a drum kit the styles it suits (DrumPersona suggests by them)
            if kit.get("nature") == "drums":
                self.assertTrue(kit.get("families"), kit.get("name"))
            if kit.get("format") == "sfz":
                self.assertTrue(kit.get("pieces"), kit.get("name"))


if __name__ == "__main__":
    unittest.main()
