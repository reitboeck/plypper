"""Presentation of the native Clipper VGA raster through the IDE protocol."""

from base64 import b64decode
import unittest

from plypper.clipper_video import ClipperVideo
from plypper.text_panel import TextPanelTerminal


class ClipperVideoTest(unittest.TestCase):
    def test_vga_mode_emits_pixels_and_returns_to_the_text_protocol(self):
        frames = []
        panel = TextPanelTerminal((25, 80), lambda: None, frames.append)
        video = ClipperVideo(panel)
        panel.write(3, 5, "old text")
        panel.cursor(4, 12)

        self.assertEqual(video.set_option(18), 3)
        self.assertEqual((panel.row, panel.col), (4, 12))
        panel.write(28, 2, "█", 0x24)
        panel.present(immediate=True)
        frame = frames[-1]
        raster = frame["graphics"]
        self.assertFalse(raster.get("showText", False))
        self.assertEqual((raster["width"], raster["height"]), (640, 480))
        self.assertEqual((frame["columns"], len(frame["lines"])), (80, 30))
        pixels = b64decode(raster["pixels"])
        self.assertEqual(len(pixels), 640 * 480)
        self.assertEqual(pixels[3 * 16 * 640 + 5 * 8], 0)
        self.assertEqual(pixels[28 * 16 * 640 + 2 * 8], 4)
        self.assertEqual(video.pixel(16, 448), 4)

        self.assertEqual(video.set_option(3), 18)
        frame = frames[-1]
        self.assertNotIn("graphics", frame)
        self.assertEqual(len(frame["lines"]), 25)
        self.assertTrue(all(not row.strip() for row in frame["lines"]))
        self.assertEqual((panel.row, panel.col), (28, 3))
