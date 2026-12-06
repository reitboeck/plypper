"""Text-mode CA-Clipper scroll bar geometry and drawing."""

from decimal import Decimal

from .get_controls import paint_button_text
from .numeric import NUMERIC_TYPES, rounded_number
from .terminal import color_attribute, color_text


SCROLL_VERTICAL, SCROLL_HORIZONTAL = 1, 2
HTSCROLLTHUMBDRAG, HTSCROLLUNITDEC, HTSCROLLUNITINC, HTSCROLLBLOCKDEC, HTSCROLLBLOCKINC = range(-3073, -3078, -1)

SCROLL_PROPERTIES = {
    "START": "start", "END": "end", "OFFSET": "offset", "ORIENT": "orient", "STYLE": "style",
    "CURRENT": "current", "TOTAL": "total", "THUMBPOS": "thumb_pos", "COLORSPEC": "colors",
    "SBLOCK": "state", "CARGO": "cargo",
}


class ScrollBar:
    def __init__(self, vm, start, end, offset, state, orient):
        self.vm = vm
        self.start, self.end, self.offset = start, end, offset
        self.orient = orient
        self.state, self.cargo = state, None
        self.current, self.total, self.thumb_pos = 1, 100, 1
        self.style = "\x18░▓\x19" if orient == SCROLL_VERTICAL else "\x1b░▓\x1a"
        palette = vm.terminal.colors
        self.colors = ",".join(color_text(palette[index]) for index in (4, 1))
        self.explicit_thumb = False
        self.painted_thumb = None

    @property
    def bar_length(self):
        return max(0, self.end - self.start - 1)

    def get(self, name):
        if name == "BARLENGTH":
            return self.bar_length
        return getattr(self, SCROLL_PROPERTIES[name])

    def set(self, name, value):
        attribute = SCROLL_PROPERTIES[name]
        if name in ("CURRENT", "TOTAL", "START", "END", "OFFSET", "ORIENT", "THUMBPOS"):
            if type(value) not in NUMERIC_TYPES:
                return
            if name not in ("CURRENT", "TOTAL"):
                value = int(value)
            if name == "ORIENT" and value not in (SCROLL_VERTICAL, SCROLL_HORIZONTAL):
                return
            if name == "THUMBPOS":
                self.explicit_thumb = True
            elif name in ("CURRENT", "TOTAL"):
                self.explicit_thumb = False
        elif name == "STYLE" and (not isinstance(value, str) or len(value) != 4):
            return
        elif name == "COLORSPEC" and (not isinstance(value, str) or len(value.split(",")) != 2):
            return
        setattr(self, attribute, value)

    def send(self, name, args, screen):
        if name == "CLASSNAME":
            return "SCROLLBAR"
        if name == "DISPLAY":
            self.display(screen)
            return self
        if name == "UPDATE":
            self.update(screen)
            return self
        if name == "HITTEST" and len(args) == 2:
            return self.hit_test(*args)
        if args:
            self.set(name, args[0])
        return self.get(name)

    def hit_test(self, row, col):
        position, offset = (row, col) if self.orient == SCROLL_VERTICAL else (col, row)
        if offset != self.offset or not self.start <= position <= self.end:
            return 0
        if position == self.start:
            return HTSCROLLUNITDEC
        if position == self.end:
            return HTSCROLLUNITINC
        thumb = self.start + self.thumb_pos
        if position == thumb:
            return HTSCROLLTHUMBDRAG
        return HTSCROLLBLOCKDEC if position < thumb else HTSCROLLBLOCKINC

    def position(self, offset):
        position = self.start + offset
        return (position, self.offset) if self.orient == SCROLL_VERTICAL else (self.offset, position)

    def display(self, screen):
        cursor = screen.row, screen.col
        track, controls = map(color_attribute, self.colors.split(","))
        try:
            paint_button_text(screen, *self.position(0), self.style[0], controls)
            for offset in range(1, self.bar_length + 1):
                thumb = offset == self.thumb_pos
                paint_button_text(screen, *self.position(offset), self.style[2 if thumb else 1],
                                  controls if thumb else track)
            paint_button_text(screen, *self.position(self.end - self.start), self.style[3], controls)
            self.painted_thumb = self.thumb_pos
        finally:
            screen.cursor(*cursor)

    def position_thumb(self):
        if not self.explicit_thumb:
            range_size = max(0, self.bar_length - 1)
            progress = Decimal(self.current) / Decimal(self.total) if self.total > 0 else Decimal(0)
            self.thumb_pos = 1 + int(rounded_number(min(1, max(0, progress)) * range_size, 0))

    def update(self, screen, *, paint=True):
        if self.vm.valtype(self.state) == "B":
            self.vm.eval(self.state)
        self.position_thumb()
        if not paint or not self.bar_length:
            return
        cursor = screen.row, screen.col
        track, controls = map(color_attribute, self.colors.split(","))
        try:
            if self.painted_thumb != self.thumb_pos and self.painted_thumb is not None:
                paint_button_text(screen, *self.position(self.painted_thumb), self.style[1], track)
            if 1 <= self.thumb_pos <= self.bar_length:
                paint_button_text(screen, *self.position(self.thumb_pos), self.style[2], controls)
            self.painted_thumb = self.thumb_pos
        finally:
            screen.cursor(*cursor)


def scrollbar(vm, start=None, end=None, offset=None, state=None, orient=None, *_):
    dimensions = start, end, offset
    if all(type(value) in NUMERIC_TYPES for value in dimensions):
        direction = SCROLL_HORIZONTAL if orient == SCROLL_HORIZONTAL else SCROLL_VERTICAL
        return ScrollBar(vm, *map(int, dimensions), state, direction)
    return None
