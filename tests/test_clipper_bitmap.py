"""Decode Windows BMP resources used by the Clipper VGA renderer."""

from pathlib import Path
from struct import pack_into, unpack_from
import unittest

from plypper.clipper_bitmap import read_bitmap


FIXTURES = Path(__file__).resolve().parents[1] / "referenz/dos/fall302"


class ClipperBitmapTest(unittest.TestCase):
    def test_rle_matches_the_equivalent_uncompressed_bitmap(self):
        for depth in (4, 8):
            with self.subTest(depth=depth):
                plain = read_bitmap((FIXTURES / f"RAW{depth}.BMP").read_bytes())
                compressed = read_bitmap((FIXTURES / f"RLE{depth}.BMP").read_bytes())
                self.assertIsNotNone(plain)
                self.assertEqual(compressed, plain)

    def test_rle_rejects_runs_and_deltas_outside_the_bitmap(self):
        bitmap = bytearray((FIXTURES / "RLE8.BMP").read_bytes())
        offset = unpack_from("<I", bitmap, 10)[0]
        for encoded in (b"\x0a\x04\x00\x01", b"\x00\x02\x00\x06\x00\x01",
                        b"\x00\x05\x01\x02", b"\x09\x04"):
            with self.subTest(encoded=encoded):
                pack_into("<I", bitmap, 34, len(encoded))
                self.assertIsNone(read_bitmap(bitmap[:offset] + encoded))

    def test_rle_rejects_top_down_storage_and_excessive_dimensions(self):
        bitmap = bytearray((FIXTURES / "RLE4.BMP").read_bytes())
        for height in (-6, 2_000_000_000):
            with self.subTest(height=height):
                pack_into("<i", bitmap, 22, height)
                self.assertIsNone(read_bitmap(bitmap))
