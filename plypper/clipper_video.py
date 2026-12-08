"""CA-Clipper's text and Light Lib VGA display modes."""

from itertools import groupby, pairwise
from math import ceil, floor
from operator import and_, or_, xor
from struct import pack, unpack

from . import vga_snapshot
from .clipper_bitmap import Bitmap
from .clipper_dither import MATCH_PALETTE, nearest_color
from .clipper_ellipse import ellipse_endpoint, render_ellipse
from .clipper_font import ROM_FONT, read_font
from .numeric import NUMERIC_TYPES
from .terminal import NORMAL
from .vga_snapshot import PIXEL_BITS


TEXT_MODE = 3
VGA_MODE = 18
CELL_WIDTH = 8
VGA_CELL_HEIGHT = 16
DISPLAY_MODES = {TEXT_MODE: (25, 80), VGA_MODE: (30, 80)}
VGA_BOUNDS = (0, 0, DISPLAY_MODES[VGA_MODE][1] * CELL_WIDTH - 1,
              DISPLAY_MODES[VGA_MODE][0] * VGA_CELL_HEIGHT - 1)
PIXEL_OPERATIONS = (None, and_, or_, xor)


def graphics_coordinate(value):
    return (int(value) + 32768) % 65536 - 32768 if type(value) in NUMERIC_TYPES else 0


class VGATextRaster:
    buffered = True

    def __init__(self, video, screen):
        self.video = video
        self.terminal = video.terminal
        self.screen = screen
        self.scrolls = 0
        self.clip = VGA_BOUNDS
        self.regions = None
        self.rows = [("", b"")] * DISPLAY_MODES[VGA_MODE][0]

    def allow_pixel(self, x, y):
        return self.regions is None or any(
            left <= x <= right and top <= y <= bottom for left, top, right, bottom in self.regions
        )

    def paint(self, row, col, text, attribute, *, clip_pixels=False):
        rows, columns = DISPLAY_MODES[VGA_MODE]
        if not 0 <= row < rows or col >= columns:
            return
        if col < 0:
            text, col = text[-col:], 0
        text = text[:columns - col]
        foreground, background = attribute & 15, (attribute >> 4) & 7
        self.text(col * CELL_WIDTH, row * VGA_CELL_HEIGHT, text, foreground, background, clip_pixels=clip_pixels)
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
                    self.paint(row, column, line[column:column + count], attribute, clip_pixels=force)
                column += count

    def scanline(self, x, y, colors, transparent=b"", *, clip_pixels=False, operation=None, exclude=True):
        pixels, width, height = self.screen.pixels, self.screen.width, self.screen.height
        clip_left, top, clip_right, bottom = self.clip if clip_pixels else VGA_BOUNDS
        left, right = max(0, x, clip_left), min(width, x + len(colors), clip_right + 1)
        if max(0, top) <= y <= min(height - 1, bottom) and left < right:
            spans = ((left, right),) if self.regions is None or not exclude else (
                (max(left, a), min(right, c + 1)) for a, b, c, d in self.regions if b <= y <= d
            )
            for start, end in spans:
                if start >= end:
                    continue
                target = slice(y * width + start, y * width + end)
                source = slice(start - x, end - x)
                line = colors[source]
                if operation is not None:
                    line = bytes(operation(old, color) for old, color in zip(pixels[target], line))
                if transparent:
                    line = bytes(old if masked else color for old, masked, color in zip(
                        pixels[target], transparent[source], line
                    ))
                pixels[target] = line

    def fill(self, x, y, width, height, color, operation=None):
        left, top, right, bottom = self.clip
        start = max(x, left, 0)
        end = min(x + width, right + 1, self.screen.width)
        colors = bytes((color,)) * max(0, end - start)
        for line in range(max(y, top, 0), min(y + height, bottom + 1, self.screen.height)):
            self.scanline(start, line, colors, operation=operation)

    def line(self, x1, y1, x2, y2, color, operation):
        if x1 == x2 or y1 == y2:
            self.fill(min(x1, x2), min(y1, y2), abs(x2 - x1) + 1, abs(y2 - y1) + 1, color, operation)
            return

        pixels, width, height = self.screen.pixels, self.screen.width, self.screen.height
        left, top, right, bottom = self.clip
        left, top = max(0, left), max(0, top)
        right, bottom = min(width - 1, right), min(height - 1, bottom)
        steep = abs(y2 - y1) > abs(x2 - x1)
        if steep:
            x1, y1, x2, y2 = y1, x1, y2, x2
            left, top, right, bottom = top, left, bottom, right
        span, rise = abs(x2 - x1), abs(y2 - y1)
        direction = 1 if x2 > x1 else -1
        vertical = 1 if y2 > y1 else -1
        first, last = (left - x1, right - x1) if direction > 0 else (x1 - right, x1 - left)

        # The original accumulator visits the first pixel twice on a non-axis-aligned line.
        if operation is xor:
            first = max(1, first)
        for step in range(max(0, first), min(span, last) + 1):
            x = x1 + direction * step
            y = y1 + vertical * (((step + 1) * rise - 1) // span)
            if top <= y <= bottom:
                column, row = (y, x) if steep else (x, y)
                if self.allow_pixel(column, row):
                    offset = row * width + column
                    pixels[offset] = operation(pixels[offset], color) if operation is not None else color

    def bitmap(self, x, y, bitmap):
        for row in range(max(0, -y), min(bitmap.height, self.screen.height - y)):
            start = row * bitmap.width
            end = start + bitmap.width
            self.scanline(x, y + row, bitmap.pixels[start:end], bitmap.transparent[start:end], clip_pixels=True)

    def frame(self, left, top, right, bottom, widths, colors, operation, filled):
        up, from_left, down, from_right = widths
        inside_left, inside_right = left + from_left, right - from_right
        inside_top, inside_bottom = top + up, bottom - down
        background, light, dark = colors

        def band(x1, y1, x2, y2, color):
            if color is not None:
                self.fill(min(x1, x2), min(y1, y2), abs(x2 - x1) + 1, abs(y2 - y1) + 1,
                          color, operation)

        # Draw the background before both sets of edges so XOR applies to overlaps.
        if filled:
            band(left + 1, top, right - 1, bottom, background)
        else:
            band(left + 1, top, right - 1, inside_top, background)
            if inside_top + 1 < inside_bottom:
                band(left + 1, inside_top + 1, inside_left - 1, inside_bottom - 1, background)
                band(inside_right + 1, inside_top + 1, right - 1, inside_bottom - 1, background)
            lower_start = max(inside_top + 1, inside_bottom)
            if lower_start <= bottom:
                band(left + 1, lower_start, right - 1, bottom, background)

        band(left, top, right, top, light)
        band(right, top, right, bottom, dark)
        band(left, bottom, right, bottom, dark)
        band(left, top, left, bottom, light)
        band(inside_left, inside_top, inside_right, inside_top, dark)
        band(inside_right, inside_top, inside_right, inside_bottom, light)
        band(inside_left, inside_bottom, inside_right, inside_bottom, light)
        band(inside_left, inside_top, inside_left, inside_bottom, dark)

    def polygon(self, vertices, outline, background, operation):
        edges = tuple(pairwise((*vertices, vertices[0])))
        if background is not None:
            self.fill_polygon(vertices, edges, background, operation)
        if outline is not None:
            for (x1, y1), (x2, y2) in edges:
                self.line(x1, y1, x2, y2, outline, operation)

    def fill_polygon(self, vertices, edges, color, operation):
        events = {y: [] for _, y in vertices}
        top = max(0, min(events))
        bottom = min(self.screen.height, max(events))
        for (x1, y1), (x2, y2) in edges:
            start = max(top, min(y1, y2))
            stop = max(y1, y2)
            if start >= stop:
                continue
            # Light Lib stores the slope in single precision and starts from the edge's second vertex.
            slope = unpack("f", pack("f", (x2 - x1) / (y2 - y1)))[0]
            events.setdefault(start, []).append((x2 + (start - y2) * slope, stop, slope))

        active = []
        for y in range(top, bottom):
            if y in events:
                active = sorted([edge for edge in active if edge[1] > y] + events[y])
            # Between vertices the DOS scan converter swaps crossing neighbors as it consumes each pair.
            for i in range(0, len(active), 2):
                if active[i][0] > active[i + 1][0]:
                    active[i], active[i + 1] = active[i + 1], active[i]
                if i + 2 < len(active) and active[i + 1][0] > active[i + 2][0]:
                    active[i + 1], active[i + 2] = active[i + 2], active[i + 1]
                start, stop, slope = active[i]
                end, next_stop, next_slope = active[i + 1]
                active[i] = (start + slope, stop, slope)
                active[i + 1] = (end + next_slope, next_stop, next_slope)
                left, right = sorted((max(0, ceil(start)), min(self.screen.width - 1, floor(end))))
                self.fill(left, y, right - left + 1, 1, color, operation)

    def ellipse_rows(self, spans, top, bottom, color, operation, filled, caps):
        if top > bottom:
            return
        left, right = spans[top]
        if filled or caps[0]:
            self.line(left, top, right, top, color, operation)
        else:
            self.line(left, top, left, top, color, operation)
            self.line(right, top, right, top, color, operation)
        for row in range(top + 1, bottom + 1):
            next_left, next_right = spans[row]
            if filled:
                self.fill(min(next_left, next_right), row, abs(next_right - next_left) + 1, 1, color, operation)
            else:
                self.fill(min(left, next_left), row, abs(next_left - left) + 1, 1, color, operation)
                self.fill(min(right, next_right), row, abs(next_right - right) + 1, 1, color, operation)
            left, right = next_left, next_right
        if not filled and caps[1]:
            self.line(left, bottom + 1, right, bottom + 1, color, operation)

    def ellipse_extrusion(self, spans, top, bottom, color, ink, operation, depth, sides, caps):
        if top > bottom:
            return
        (left_limit, left_start), (right_limit, right_start) = sides

        def wall(first, last, row):
            if first <= last:
                ymin, ymax = sorted((row + 1, row + depth - 1))
                self.fill(first, ymin, last - first + 1, ymax - ymin + 1, color, operation)

        left, right = spans[top]
        self.line(left, top, right, top, ink if caps[0] else color, operation)
        for row in range(top + 1, bottom + 1):
            next_left, next_right = spans[row]
            if depth and row >= left_start:
                wall(left, min(next_left - 1, left_limit), row)
            if depth and row >= right_start:
                wall(max(next_right + 1, right_limit), right, row)
            self.line(left, row, next_left, row, ink, operation)
            self.line(max(left, next_left) + 1, row, min(right, next_right) - 1, row, color, operation)
            self.line(right, row, next_right, row, ink, operation)
            left, right = next_left, next_right

        if depth:
            wall(left, right, bottom + 1)
            self.line(left, bottom + 1 + depth, right, bottom + 1 + depth, ink, operation)
        if caps[1]:
            self.line(left, bottom + 1, right, bottom + 1, ink, operation)
        else:
            self.line(left, bottom + 1, left, bottom + 1, ink, operation)
            self.line(left + 1, bottom + 1, right - 1, bottom + 1, color, operation)
        if not depth:
            return
        for row in range(top + 1, bottom + 1):
            left, right = spans[row - 1]
            next_left, next_right = spans[row]
            edge_y = row + depth
            if row > left_start:
                end = min(next_left, left_limit) - 1
                if left <= end:
                    self.line(left, edge_y, end, edge_y, ink, operation)
            if row > right_start:
                begin = max(next_right, right_limit) + 1
                if begin <= right:
                    self.line(begin, edge_y, right, edge_y, ink, operation)

    def text(self, x, y, text, foreground, background=None, *, clip_pixels=False):
        pixels, width = self.screen.pixels, self.screen.width
        clip_left, clip_top, clip_right, clip_bottom = self.clip
        if clip_left > clip_right or max(y, clip_top) > min(y + VGA_CELL_HEIGHT - 1, clip_bottom):
            return
        font = self.video.fonts[self.video.active_font]
        top, bottom = (1, font.height) if clip_pixels else self.video.font_clips[self.video.active_font]
        for column, char in enumerate(text.encode("cp437", errors="replace")):
            left = x + column * CELL_WIDTH
            if max(left, clip_left) > min(left + CELL_WIDTH - 1, clip_right):
                continue
            # Standard text paints a whole cell whenever any part of it is visible.
            if self.regions is not None and not clip_pixels and not any(
                left <= c and left + CELL_WIDTH - 1 >= a and y <= d and y + VGA_CELL_HEIGHT - 1 >= b
                for a, b, c, d in self.regions
            ):
                continue
            _, rows = font.glyph(char)
            for line, bits in enumerate(rows[top - 1:bottom], y + top - 1):
                if background is not None:
                    colors = bytes(foreground if bits & mask else background for mask in PIXEL_BITS)
                    self.scanline(left, line, colors, clip_pixels=clip_pixels, exclude=clip_pixels)
                elif 0 <= line < self.screen.height:
                    for col, mask in enumerate(PIXEL_BITS, left):
                        if bits & mask and 0 <= col < width and (not clip_pixels or self.allow_pixel(col, line)):
                            pixels[line * width + col] = foreground

    def graphics_text(self, x, y, glyphs, font, clip, color, operation, italic, bold):
        regions = (self.clip,) if self.regions is None else self.regions
        first, last = clip
        for width, rows in glyphs:
            extent = width + italic + bold
            colors = bytes((color,)) * extent
            if 0 <= x and x + extent <= self.screen.width:
                for row in range(first - 1, last):
                    line = y + row
                    if not any(a <= x and x + extent - 1 <= c and b <= line <= d for a, b, c, d in regions):
                        continue
                    shift = (font.height - 1 - row) // 2 if italic else 0
                    bits = rows[row] << (italic - shift + bold)
                    for _ in range(bold):
                        bits |= bits >> 1
                    mask = bytes(not bits & (1 << bit) for bit in range(extent - 1, -1, -1))
                    self.scanline(x, line, colors, mask, clip_pixels=True, operation=operation)
            x += width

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
        self.clip = VGA_BOUNDS
        self.exclusions = []
        self.exclusion_count = 0
        self.draw_color = 7
        self.draw_mode = -256
        self.fonts = {1: ROM_FONT}
        self.font_clips = {1: (1, 16)}
        self.active_font = 1
        self.next_font = 2
        self.graphics_palette = []

    @property
    def surface(self):
        surface = self.terminal.graphics
        return surface if surface is not None and isinstance(surface.driver, VGATextRaster) else None

    def switch(self, mode):
        current = VGA_MODE if self.surface is not None else TEXT_MODE
        if mode == current:
            return

        self.font_clips[1] = (1, ROM_FONT.height)
        terminal = self.terminal
        cursor = terminal.row, terminal.col
        rows, columns = DISPLAY_MODES[mode]
        surface = None
        if mode == VGA_MODE:
            from .flipper import GraphicsScreen
            surface = GraphicsScreen(columns * CELL_WIDTH, rows * VGA_CELL_HEIGHT, mouse_enabled=True)
            surface.driver = VGATextRaster(self, surface)
            self.graphics_palette = [tuple(channel & 252 for channel in entry) for entry in MATCH_PALETTE]
        self.exclusion_count = 0
        terminal.begin_display()
        try:
            terminal.set_graphics(surface)
            terminal.reset_display_mode(rows, columns, attribute=NORMAL)
            terminal.cursor(*cursor)
        finally:
            terminal.end_display()
        if surface is not None:
            self.color_count = 16
            self.clip = surface.driver.clip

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
        # Light Lib reports its version and drawing state in the last three entries.
        result = [rows, cols, rows * text_height, cols * CELL_WIDTH, text_height, CELL_WIDTH,
                  self.color_count, mode, 422, self.draw_color, self.draw_mode]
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

    def set_clip(self, *coordinates):
        previous = list(self.clip)
        if len(coordinates) >= 4 and all(type(value) in NUMERIC_TYPES for value in coordinates[:4]):
            self.clip = tuple(int(value) for value in coordinates[:4])
            surface = self.surface
            self.exclusion_count = 0
            if surface is not None:
                surface.driver.clip = self.clip
                surface.driver.regions = None
        return previous

    def update_exclusion_regions(self):
        surface = self.surface
        if surface is None:
            return
        regions = [self.clip]
        for left, top, right, bottom, graphics in self.exclusions[:self.exclusion_count]:
            if not graphics:
                left, right = left * CELL_WIDTH, (right + 1) * CELL_WIDTH - 1
                top, bottom = top * VGA_CELL_HEIGHT, (bottom + 1) * VGA_CELL_HEIGHT - 1
            remaining = []
            for a, b, c, d in regions:
                x1, y1, x2, y2 = max(left, a), max(top, b), min(right, c), min(bottom, d)
                if x1 > x2 or y1 > y2:
                    remaining.append((a, b, c, d))
                else:
                    remaining.extend(rect for rect in (
                        (a, b, c, y1 - 1), (a, y2 + 1, c, d),
                        (a, y1, x1 - 1, y2), (x2 + 1, y1, c, y2)
                    ) if rect[0] <= rect[2] and rect[1] <= rect[3])
            regions = remaining
        surface.driver.regions = regions if self.exclusion_count else None

    def set_exclusion(self, *args):
        if len(args) < 4:
            if not args or type(args[0]) not in NUMERIC_TYPES:
                return self.exclusion_count
            index = graphics_coordinate(args[0]) - 1
            if index < 0:
                self.exclusion_count = 0
                self.update_exclusion_regions()
                return None
            if index > self.exclusion_count:
                return [None] * 5
            left, top, _, bottom, _ = self.exclusions[index] if index < len(self.exclusions) else (0, 0, 0, 0, False)
            return [left, top, left, bottom, self.surface is not None]
        if self.exclusion_count < 50 and all(type(value) in NUMERIC_TYPES for value in args[:4]):
            top, left, bottom, right = map(graphics_coordinate, args[:4])
            left, right = sorted((left, right))
            top, bottom = sorted((top, bottom))
            index = self.exclusion_count
            self.exclusions[index:index + 1] = [(left, top, right, bottom, len(args) >= 5 and args[4] is True)]
            self.exclusion_count += 1
            self.update_exclusion_regions()
        return self.exclusion_count

    def set_palette(self, color=None, *args):
        surface = self.surface
        video = self.terminal.video
        palette = (self.graphics_palette if surface is not None else
                   [tuple(channel << 2 for channel in video.dac[slot]) for slot in video.mapping])
        index = int(color) if type(color) in NUMERIC_TYPES else -1
        single = 0 <= index < self.color_count
        previous = list(palette[index]) if single else [list(rgb) for rgb in palette[:self.color_count]]
        if single:
            components = args[0] if len(args) == 1 and isinstance(args[0], list) else args
            entries = ((index, components),)
        else:
            entries = enumerate(color[:self.color_count]) if isinstance(color, list) else ()
        changed = False
        for slot, components in entries:
            if (isinstance(components, (tuple, list)) and len(components) >= 3
                    and all(type(channel) in NUMERIC_TYPES for channel in components[:3])):
                rgb = tuple(int(channel) & 252 for channel in components[:3])
                if surface is not None:
                    palette[slot] = rgb
                    surface.palette[slot] = "#%02x%02x%02x" % tuple(channel | (channel >> 6) for channel in rgb)
                else:
                    video.dac[video.mapping[slot]] = tuple(channel >> 2 for channel in rgb)
                    video.custom_palette = True
                changed = True
        if changed:
            if surface is not None:
                self.terminal.render_graphics()
            else:
                self.terminal.render_screen()
        return previous

    def display_bitmap(self, handle=None, x=None, y=None, *_):
        surface = self.surface
        if surface is None or not isinstance(handle, list) or len(handle) < 3 or not isinstance(handle[2], Bitmap):
            return
        x = abs(int(x)) if type(x) in NUMERIC_TYPES else 0
        y = abs(int(y)) if type(y) in NUMERIC_TYPES else 0
        surface.driver.bitmap(x, y, handle[2])
        self.terminal.render_graphics()

    def pixel_operation(self, mode):
        if mode:
            value = int(mode[0]) if type(mode[0]) in NUMERIC_TYPES else 0
            self.draw_mode = value % 256 - 256
        return PIXEL_OPERATIONS[(-1 - self.draw_mode) & 3]

    @staticmethod
    def pixel_color(color):
        color &= 0xFFFFFFFF
        if color == 0xFFFFFFFF:
            return None
        if color & 0x80000000:
            rgb = tuple((color >> shift) & 255 for shift in (0, 8, 16))
            return nearest_color(rgb, MATCH_PALETTE)
        return color & 15

    def shape_color(self, args):
        if args:
            value = args[0]
            self.draw_color = int(value) if type(value) in NUMERIC_TYPES else -1
        return self.pixel_color(self.draw_color)

    @staticmethod
    def graphics_color_value(value):
        if type(value) in NUMERIC_TYPES:
            value = int(value) & 0xFFFF
            return -1 if value == 0xFFFF else value
        if isinstance(value, list) and len(value) >= 3 and all(type(part) in NUMERIC_TYPES for part in value[:3]):
            return sum((int(part) & 255) << shift for part, shift in zip(value, (0, 8, 16))) - 0x80000000
        return -1

    def graphics_color(self, value):
        return self.pixel_color(self.graphics_color_value(value))

    def put_pixel(self, x=None, y=None, color=None, *mode):
        operation = self.pixel_operation(mode)
        surface = self.surface
        if surface is None or type(color) not in NUMERIC_TYPES:
            return
        color = self.pixel_color(int(color))
        if color is None:
            return
        x = int(x) if type(x) in NUMERIC_TYPES else 0
        y = int(y) if type(y) in NUMERIC_TYPES else 0
        left, top, right, bottom = self.clip
        if not (max(0, left) <= x <= min(surface.width - 1, right)
                and max(0, top) <= y <= min(surface.height - 1, bottom)):
            return
        if not surface.driver.allow_pixel(x, y):
            return
        index = y * surface.width + x
        surface.pixels[index] = color if operation is None else operation(surface.pixels[index], color)
        self.terminal.render_graphics()

    def draw_line(self, x1=None, y1=None, x2=None, y2=None, *args):
        color = self.shape_color(args[:1])
        operation = self.pixel_operation(args[1:2])
        surface = self.surface
        if surface is None or color is None:
            return
        endpoints = [int(value) if type(value) in NUMERIC_TYPES else 0 for value in (x1, y1, x2, y2)]
        surface.driver.line(*endpoints, color, operation)
        self.terminal.render_graphics()

    def draw_rectangle(self, x1=None, y1=None, x2=None, y2=None, filled=None, *args):
        color = self.shape_color(args[:1])
        operation = self.pixel_operation(args[1:2])
        surface = self.surface
        if surface is None or color is None:
            return
        x1, y1, x2, y2 = (int(value) if type(value) in NUMERIC_TYPES else 0 for value in (x1, y1, x2, y2))
        left, right = sorted((x1, x2))
        top, bottom = sorted((y1, y2))
        width, height = right - left + 1, bottom - top + 1
        raster = surface.driver
        if filled is True:
            raster.fill(left, top, width, height, color, operation)
        else:
            raster.fill(left, top, width, 1, color, operation)
            raster.fill(left, bottom, width, 1, color, operation)
            raster.fill(left, top + 1, 1, height - 2, color, operation)
            raster.fill(right, top + 1, 1, height - 2, color, operation)
        self.terminal.render_graphics()

    def draw_frame(self, x1=None, y1=None, x2=None, y2=None, background=None, light=None, dark=None,
                   up=None, right_width=None, down=None, left_width=None, *options):
        operation = self.pixel_operation(options[:1])
        surface = self.surface
        if surface is None:
            return
        x1, y1, x2, y2 = map(graphics_coordinate, (x1, y1, x2, y2))
        left, right = sorted((x1, x2))
        top, bottom = sorted((y1, y2))
        colors = tuple(self.graphics_color(value) for value in (background, light, dark))
        # Light Lib uses the right width for the left inset and vice versa.
        widths = tuple((int(value) - 1) & 255 if type(value) in NUMERIC_TYPES else 255
                       for value in (up, right_width, down, left_width))
        filled = len(options) < 2 or options[1] is not False
        surface.driver.frame(left, top, right, bottom, widths, colors, operation, filled)
        self.terminal.render_graphics()

    def draw_polygon(self, vertices=None, filled=None, outline=None, background=0, *mode):
        surface = self.surface
        if surface is None or not isinstance(vertices, list) or not vertices:
            return
        points = []
        for point in vertices[:256]:
            if not isinstance(point, list) or len(point) < 2 or any(type(value) not in NUMERIC_TYPES for value in point[:2]):
                return
            points.append(tuple(map(graphics_coordinate, point[:2])))
        value = self.draw_mode
        if mode:
            value = int(mode[0]) if type(mode[0]) in NUMERIC_TYPES else 0
        operation = PIXEL_OPERATIONS[(-1 - value) & 3]
        surface.driver.polygon(points, self.graphics_color(outline),
                               self.graphics_color(background) if filled is not False else None, operation)
        self.terminal.render_graphics()

    def draw_ellipse(self, x=None, y=None, rx=None, ry=None, start=None, end=None, filled=False, *options):
        if options:
            self.draw_color = self.graphics_color_value(options[0])
        outline = self.graphics_color_value(options[2]) if len(options) >= 3 else self.draw_color
        color, ink = self.pixel_color(self.draw_color), self.pixel_color(outline)
        surface = self.surface
        if surface is None or color is None or ink is None:
            return
        x, y, rx, ry, start, end = map(graphics_coordinate, (x, y, rx, ry, start, end))
        rx, ry = abs(rx), abs(ry)
        mode = (graphics_coordinate(options[1]) % 256 - 256) if len(options) >= 2 else -1
        operation = PIXEL_OPERATIONS[(-1 - mode) & 3]
        depth = graphics_coordinate(options[3]) & 255 if len(options) >= 4 else 0
        if min(rx, ry) < 2:
            self.draw_mode = mode
            return
        start = start % 360 if start < 0 else start
        end = end % 360 if end < 0 else end
        raster = surface.driver
        if start == end and start:
            self.draw_mode = mode
            endpoint = ellipse_endpoint(x, y, rx, ry, start)
            raster.line(x, y, *endpoint, ink, operation)
        else:
            render_ellipse(raster, x, y, rx, ry, start, end, filled is not False, color, ink, operation, depth)
        self.terminal.render_graphics()

    def load_font(self, program, name=None, *_):
        font = read_font(name, program)
        if font is None:
            return None
        number = self.next_font
        self.next_font += 1
        self.fonts[number] = font
        self.font_clips[number] = (1, font.height)
        return font.handle(number)

    def font_number(self, handle):
        if type(handle) in NUMERIC_TYPES and handle == -2:
            return 1
        if isinstance(handle, list) and len(handle) == 11 and type(handle[10]) in NUMERIC_TYPES:
            number = int(handle[10])
            if number in self.fonts:
                return number
        return self.active_font

    def set_font(self, handle=None, top=None, bottom=None, *_):
        number = self.font_number(handle)
        if self.fonts[number].signature == "LLIBFND":
            self.active_font = number
        number = self.active_font
        previous = list(self.font_clips[number])
        if type(top) in NUMERIC_TYPES and type(bottom) in NUMERIC_TYPES:
            height = self.fonts[number].height
            first = int(top) & 255
            first = first if first <= height else 1
            last = min(height, int(bottom) & 255)
            if first < last:
                self.font_clips[number] = (first or 256, last)
        return previous

    def erase_font(self, handle=None, *_):
        if isinstance(handle, list) and len(handle) == 11 and type(handle[10]) in NUMERIC_TYPES:
            number = int(handle[10])
            if number > 1 and number in self.fonts:
                del self.fonts[number]
                del self.font_clips[number]
                if number == self.active_font:
                    self.active_font = 1

    def write_graphics_text(self, x=None, y=None, text=None, *options):
        if not isinstance(text, str):
            return
        if options:
            self.draw_color = self.graphics_color_value(options[0])
        operation = self.pixel_operation(options[1:2])
        encoded = text.encode("cp437", errors="replace").partition(b"\0")[0]
        number = self.font_number(options[2] if len(options) >= 3 else None)
        font = self.fonts[number]
        glyphs = [font.glyph(char) for char in encoded]
        style = (graphics_coordinate(options[3]) & 255) if len(options) >= 4 else 0
        italic = font.height // 2 if style < 8 and style & 1 else 0
        bold = (font.height + 15) // 16 if style < 8 and style & 2 else 0
        color = self.pixel_color(self.draw_color)
        surface = self.surface
        if glyphs and color is not None and surface is not None and self.draw_mode != -5:
            surface.driver.graphics_text(graphics_coordinate(x), graphics_coordinate(y), glyphs, font,
                                         self.font_clips[number], color, operation, italic, bold)
            self.terminal.render_graphics()
        return sum(width for width, _ in glyphs) + italic + bold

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
