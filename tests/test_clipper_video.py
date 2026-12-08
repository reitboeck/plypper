"""Presentation of the native Clipper VGA raster through the IDE protocol."""

from base64 import b64decode
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest

from plypper.arrays import clone_array
from plypper.clipper_bitmap import Bitmap, gbmp_load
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

    def test_graphics_survive_refresh_and_restore_as_pixels(self):
        frames = []
        panel = TextPanelTerminal((25, 80), lambda: None, frames.append)
        video = ClipperVideo(panel)
        video.set_option(18)
        panel.set_cursor_style(0)
        panel.write(3, 5, " ", 0x17)
        bitmap = Bitmap(3, 1, b"\x04\x0e\x0c", b"\0\x01\0")
        video.surface.driver.bitmap(41, 50, bitmap)
        panel.refresh_display()
        saved = video.capture(3, 5, 3, 5)
        shown = b64decode(frames[-1]["graphics"]["pixels"])
        self.assertEqual(shown[50 * 640 + 41:50 * 640 + 44], b"\x04\x01\x0c")

        panel.clear()
        self.assertEqual(video.pixel(41, 50), 0)
        video.restore(4, 6, 4, 6, saved)
        panel.refresh_display()
        shown = b64decode(frames[-1]["graphics"]["pixels"])
        self.assertEqual(shown[66 * 640 + 49:66 * 640 + 52], b"\x04\x01\x0c")

    def test_line_and_rectangle_use_the_same_ide_raster(self):
        frames = []
        panel = TextPanelTerminal((25, 80), lambda: None, frames.append)
        video = ClipperVideo(panel)
        video.set_option(18)
        panel.set_cursor_style(0)
        video.draw_rectangle(1, 1, 5, 5, True, 2, -1)
        video.draw_line(1, 1, 5, 5, 4, -4)
        panel.refresh_display()

        pixels = b64decode(frames[-1]["graphics"]["pixels"])
        self.assertEqual(pixels[640 + 1:640 + 7], bytes([2, 2, 2, 2, 2, 0]))
        self.assertEqual(pixels[2 * 640 + 1:2 * 640 + 7], bytes([2, 6, 2, 2, 2, 0]))
        self.assertEqual(pixels[5 * 640 + 1:5 * 640 + 7], bytes([2, 2, 2, 2, 6, 0]))

        video.draw_line(1, 1, 5, 5)
        panel.refresh_display()
        pixels = b64decode(frames[-1]["graphics"]["pixels"])
        for y in range(1, 6):
            self.assertEqual(pixels[y * 640 + 1:y * 640 + 7], bytes([2, 2, 2, 2, 2, 0]))

    def test_palette_recolors_existing_vga_pixels_without_changing_their_indices(self):
        frames = []
        panel = TextPanelTerminal((25, 80), lambda: None, frames.append)
        video = ClipperVideo(panel)
        video.set_option(18)
        panel.set_cursor_style(0)
        video.put_pixel(3, 5, 4)
        self.assertEqual(video.set_palette(4, [255, 130, 11]), [128, 0, 0])
        panel.refresh_display()
        raster = frames[-1]["graphics"]
        self.assertEqual(raster["palette"][4], "#ff8208")
        self.assertEqual(b64decode(raster["pixels"])[5 * 640 + 3], 4)
        self.assertEqual(video.set_palette(4), [252, 128, 8])

    def test_loaded_bitmap_is_reusable_after_cloning_and_removing_the_file(self):
        fixture = Path(__file__).resolve().parents[1] / "referenz/dos/fall300/OFF.BMP"
        panel = TextPanelTerminal((25, 80), lambda: None, lambda frame: None)
        video = ClipperVideo(panel)
        with TemporaryDirectory() as work:
            folder = Path(work)
            bitmap_path = folder / "OFF.BMP"
            bitmap_path.write_bytes(fixture.read_bytes())
            vm = SimpleNamespace(program_path=folder / "test.ply")
            handle = clone_array(vm, gbmp_load(vm, "off.bmp"))
            self.assertEqual(handle[:2], [8, 8])
            bitmap_path.unlink()
            self.assertIsNone(gbmp_load(vm, "off.bmp"))
            video.display_bitmap(handle, 20, 50)
            self.assertIsNone(video.surface)

        video.set_option(18)
        video.set_clip(21, 51, 24, 55)
        video.display_bitmap(handle, 20, 50)
        panel.refresh_display()
        self.assertEqual(video.pixel(20, 51), 0)
        self.assertEqual(video.pixel(21, 51), 1)
        self.assertEqual(video.pixel(24, 55), 14)
        self.assertEqual(video.pixel(25, 55), 0)
