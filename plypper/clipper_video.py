"""CA-Clipper's text and Light Lib VGA display modes."""

from itertools import groupby

from . import vga_snapshot
from .flipper_rom import FONT_16
from .numeric import NUMERIC_TYPES
from .terminal import NORMAL
from .vga_snapshot import PIXEL_BITS


TEXT_MODE = 3
VGA_MODE = 18
CELL_WIDTH = 8
VGA_CELL_HEIGHT = 16
DISPLAY_MODES = {TEXT_MODE: (25, 80), VGA_MODE: (30, 80)}


class VGATextRaster:
    buffered = True

    def __init__(self, terminal, screen):
        self.terminal = terminal
        self.screen = screen
        self.scrolls = 0
        self.rows = [("", b"")] * DISPLAY_MODES[VGA_MODE][0]

    def paint(self, row, col, text, attribute):
        rows, columns = DISPLAY_MODES[VGA_MODE]
        if not 0 <= row < rows or col >= columns:
            return
        if col < 0:
            text, col = text[-col:], 0
        text = text[:columns - col]
        foreground, background = attribute & 15, (attribute >> 4) & 7
        self.text(col * CELL_WIDTH, row * VGA_CELL_HEIGHT, text, foreground, background)
        previous, colors = self.rows[row]
        end = col + len(text)
        self.rows[row] = (
            previous.ljust(col, "\0")[:col] + text + previous[end:],
            colors.ljust(col, b"\0")[:col] + bytes((attribute,)) * len(text) + colors[end:],
        )

    def redraw(self, *, force=False):
        rows, attributes = self.terminal.video.visible_cells(self.terminal)
        for row, (line, colors) in enumerate(zip(rows, attributes)):
            previous, old_colors = self.rows[row]
            if not force and line == previous and colors == old_colors:
                continue
            column = 0
            changed = (force or old != new or before != after for old, new, before, after in
                       zip(previous.ljust(len(line), "\0"), line, old_colors.ljust(len(line), b"\0"), colors))
            for (dirty, attribute), group in groupby(zip(changed, colors)):
                count = sum(1 for _ in group)
                if dirty:
                    self.paint(row, column, line[column:column + count], attribute)
                column += count

    def scanline(self, x, y, colors, transparent=b""):
        pixels, width, height = self.screen.pixels, self.screen.width, self.screen.height
        left, right = max(0, x), min(width, x + len(colors))
        if 0 <= y < height and left < right:
            target = slice(y * width + left, y * width + right)
            source = slice(left - x, right - x)
            line = colors[source]
            if transparent:
                line = bytes(old if masked else color for old, masked, color in zip(
                    pixels[target], transparent[source], line
                ))
            pixels[target] = line

    def fill(self, x, y, width, height, color):
        colors = bytes((color,)) * max(0, min(self.screen.width, x + width) - max(x, 0))
        for line in range(max(y, 0), min(y + height, self.screen.height)):
            self.scanline(max(x, 0), line, colors)

    def bitmap(self, x, y, bitmap):
        for row in range(max(0, -y), min(bitmap.height, self.screen.height - y)):
            start = row * bitmap.width
            end = start + bitmap.width
            self.scanline(x, y + row, bitmap.pixels[start:end], bitmap.transparent[start:end])

    def text(self, x, y, text, foreground, background=None):
        pixels, width = self.screen.pixels, self.screen.width
        for column, char in enumerate(text.encode("cp437", errors="replace")):
            start = char * VGA_CELL_HEIGHT
            left = x + column * CELL_WIDTH
            for line, bits in enumerate(FONT_16[start:start + VGA_CELL_HEIGHT], y):
                if background is not None:
                    self.scanline(left, line, bytes(foreground if bits & mask else background for mask in PIXEL_BITS))
                elif 0 <= line < self.screen.height:
                    for col, mask in enumerate(PIXEL_BITS, left):
                        if bits & mask and 0 <= col < width:
                            pixels[line * width + col] = foreground

    def cursor_image(self, pixels):
        terminal, screen = self.terminal, self.screen
        row, col = terminal.video.displayed_cursor(terminal)
        rows, columns = DISPLAY_MODES[VGA_MODE]
        if not terminal.cursor_style or not (0 <= row < rows and 0 <= col < columns):
            return pixels
        image = pixels.copy()
        bottom = (row + 1) * VGA_CELL_HEIGHT
        height = {1: 2, 2: VGA_CELL_HEIGHT, 3: VGA_CELL_HEIGHT // 2, 4: 2}[terminal.cursor_style]
        top = row * VGA_CELL_HEIGHT if terminal.cursor_style == 4 else bottom - height
        for scanline in range(top, top + height):
            offset = scanline * screen.width + col * CELL_WIDTH
            image[offset:offset + CELL_WIDTH] = bytes(value ^ 15 for value in image[offset:offset + CELL_WIDTH])
        return image


class ClipperVideo:
    def __init__(self, terminal):
        self.terminal = terminal
        self.setting = TEXT_MODE
        self.color_count = 1

    @property
    def surface(self):
        surface = self.terminal.graphics
        return surface if surface is not None and isinstance(surface.driver, VGATextRaster) else None

    def switch(self, mode):
        current = VGA_MODE if self.surface is not None else TEXT_MODE
        if mode == current:
            return

        terminal = self.terminal
        cursor = terminal.row, terminal.col
        rows, columns = DISPLAY_MODES[mode]
        surface = None
        if mode == VGA_MODE:
            from .flipper import GraphicsScreen
            surface = GraphicsScreen(columns * CELL_WIDTH, rows * VGA_CELL_HEIGHT, mouse_enabled=True)
            surface.driver = VGATextRaster(terminal, surface)
        terminal.begin_display()
        try:
            terminal.set_graphics(surface)
            terminal.reset_display_mode(rows, columns, attribute=NORMAL)
            terminal.cursor(*cursor)
        finally:
            terminal.end_display()
        if surface is not None:
            self.color_count = 16

    def set_option(self, value=None):
        previous = self.setting
        if type(value) not in NUMERIC_TYPES:
            return previous
        mode = int(value)
        if mode not in DISPLAY_MODES:
            return mode
        self.switch(mode)
        self.setting = mode
        return previous

    def mode_info(self, value=None):
        terminal = self.terminal
        rows, cols = terminal.physical_mode
        text_height = terminal.video.height
        mode = VGA_MODE if self.surface is not None else TEXT_MODE
        # Light Lib reports its version and initial drawing state in the last three entries.
        result = [rows, cols, rows * text_height, cols * CELL_WIDTH, text_height, CELL_WIDTH,
                  self.color_count, mode, 422, 7, -256]
        if type(value) in NUMERIC_TYPES and int(value) in DISPLAY_MODES:
            self.switch(int(value))
        return result

    def pixel(self, x=None, y=None):
        surface = self.surface
        if surface is None:
            return 0
        x = int(x) if type(x) in NUMERIC_TYPES else 0
        y = int(y) if type(y) in NUMERIC_TYPES else 0
        if 0 <= x < surface.width and 0 <= y < surface.height:
            return surface.pixels[y * surface.width + x]
        return 0

    def rectangle(self, top=None, left=None, bottom=None, right=None):
        rows, cols = DISPLAY_MODES[VGA_MODE]
        top, left, bottom, right = (
            int(value) if type(value) in NUMERIC_TYPES else default
            for value, default in zip((top, left, bottom, right), (0, 0, rows - 1, cols - 1))
        )
        top, bottom = sorted((top, bottom))
        left, right = sorted((left, right))
        return max(0, top), max(0, left), min(rows - 1, bottom), min(cols - 1, right)

    def capture(self, *bounds):
        top, left, bottom, right = self.rectangle(*bounds)
        if top > bottom or left > right:
            return None
        return vga_snapshot.capture(self.surface, left * CELL_WIDTH, top * VGA_CELL_HEIGHT,
                                    right - left + 1, bottom - top + 1, CELL_WIDTH, VGA_CELL_HEIGHT)

    def restore(self, top, left, bottom, right, snapshot):
        top, left, bottom, right = self.rectangle(top, left, bottom, right)
        if isinstance(snapshot, list) and top <= bottom and left <= right:
            vga_snapshot.restore(self.surface, left * CELL_WIDTH, top * VGA_CELL_HEIGHT,
                                 (right - left + 1) * CELL_WIDTH, (bottom - top + 1) * VGA_CELL_HEIGHT, snapshot)
            self.terminal.render_graphics()
