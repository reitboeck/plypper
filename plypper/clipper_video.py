"""CA-Clipper's text and Light Lib VGA display modes."""

from itertools import groupby

from .flipper import GraphicsScreen
from .flipper_rom import FONT_16
from .numeric import NUMERIC_TYPES
from .terminal import NORMAL


TEXT_MODE = 3
VGA_MODE = 18
CELL_WIDTH = 8
VGA_CELL_HEIGHT = 16
DISPLAY_MODES = {TEXT_MODE: (25, 80), VGA_MODE: (30, 80)}
PIXEL_BITS = (128, 64, 32, 16, 8, 4, 2, 1)


class VGATextRaster:
    buffered = True

    def __init__(self, terminal, screen):
        self.terminal = terminal
        self.screen = screen
        self.scrolls = 0

    def paint(self, row, col, text, attribute):
        pixels, width = self.screen.pixels, self.screen.width
        if not 0 <= row < self.screen.height // VGA_CELL_HEIGHT or col >= width // CELL_WIDTH:
            return
        if col < 0:
            text, col = text[-col:], 0
        text = text[:width // CELL_WIDTH - col]
        foreground, background = attribute & 15, (attribute >> 4) & 7
        first_scanline = row * VGA_CELL_HEIGHT
        for column, char in enumerate(text.encode("cp437", errors="replace"), col):
            start = char * VGA_CELL_HEIGHT
            glyph = FONT_16[start:start + VGA_CELL_HEIGHT]
            for scanline, bits in enumerate(glyph, first_scanline):
                offset = scanline * width + column * CELL_WIDTH
                pixels[offset:offset + CELL_WIDTH] = bytes(
                    foreground if bits & mask else background for mask in PIXEL_BITS
                )

    def redraw(self):
        rows, attributes = self.terminal.video.visible_cells(self.terminal)
        for row, (line, colors) in enumerate(zip(rows, attributes)):
            column = 0
            for attribute, group in groupby(colors):
                count = sum(1 for _ in group)
                self.paint(row, column, line[column:column + count], attribute)
                column += count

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
