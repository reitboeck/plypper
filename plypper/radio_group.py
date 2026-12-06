"""Standalone text-mode RadioGroup and its READ input dispatch."""

from .clipper_mouse import HTCLIENT, HTNOWHERE
from .get_controls import ControlHandle, RECTANGLE_BORDERS, RadioButton, paint_button_text
from .numeric import NUMERIC_TYPES
from .terminal import DEFAULT_COLORS, KEY_CODES, color_attribute, color_text


GROUP_PROPERTIES = {
    "TOP": "top", "LEFT": "left", "BOTTOM": "bottom", "RIGHT": "right", "CAPTION": "caption",
    "CAPROW": "cap_row", "CAPCOL": "cap_col", "CARGO": "cargo", "COLORSPEC": "colors",
    "COLDBOX": "cold_box", "HOTBOX": "hot_box", "FBLOCK": "focus",
}


class RadioGroup(ControlHandle):
    kind = "RADIOGROUP"

    def __init__(self, vm, top, left, bottom, right):
        self.vm = vm
        self.top, self.left, self.bottom, self.right = top, left, bottom, right
        self.cap_row, self.cap_col = top, left + 2
        self.caption = self.message = ""
        self.cargo = self.focus = self.buffer = None
        self.items = []
        self.current = 0
        self.focused = False
        self.cold_box = "┌─┐│┘─└│"
        self.hot_box = "╔═╗║╝═╚║"
        palette = vm.terminal.colors
        colors = (7, 7, 15) if tuple(palette) == DEFAULT_COLORS else tuple(palette[i] for i in (2, 0, 3))
        self.colors = ",".join(map(color_text, colors))

    def get(self, name):
        if name in GROUP_PROPERTIES:
            return getattr(self, GROUP_PROPERTIES[name])
        if name == "BUFFER":
            return self.buffer
        if name == "VALUE":
            return self.current
        if name == "ITEMCOUNT":
            return len(self.items)
        if name == "TYPEOUT":
            return not self.items
        return super().get(name)

    def set(self, name, value):
        if name == "MESSAGE":
            super().set(name, value)
            return
        attribute = GROUP_PROPERTIES[name]
        if name in ("TOP", "LEFT", "BOTTOM", "RIGHT", "CAPROW", "CAPCOL"):
            if type(value) not in NUMERIC_TYPES:
                return
            value = int(value)
        elif name in ("HOTBOX", "COLDBOX"):
            if not isinstance(value, str) or len(value) not in (0, 8, 9):
                return
        elif name == "COLORSPEC":
            if not isinstance(value, str) or len(value.split(",")) != 3:
                return
        elif name == "CAPTION" and not isinstance(value, str):
            return
        setattr(self, attribute, value)

    def item(self, position):
        if type(position) in NUMERIC_TYPES and 1 <= int(position) <= len(self.items):
            return self.items[int(position) - 1]
        return None

    def send(self, name, args, screen):
        argument = args[0] if args else None
        if name == "DISPLAY":
            self.display(screen)
        elif name == "SELECT":
            self.select(argument, screen)
        elif name == "ADDITEM":
            self.insert(len(self.items) + 1, argument)
        elif name == "INSITEM":
            self.insert(argument, args[1] if len(args) > 1 else None)
        elif name == "DELITEM":
            if self.item(argument) is not None:
                del self.items[int(argument) - 1]
        elif name == "GETITEM":
            return self.item(argument)
        elif name == "GETACCEL":
            return self.accel(argument)
        elif name in ("NEXTITEM", "PREVITEM"):
            self.step(1 if name == "NEXTITEM" else -1, screen)
        elif name in ("SETFOCUS", "KILLFOCUS"):
            self.set_focus(name == "SETFOCUS", screen)
        elif name in ("SETCOLOR", "SETSTYLE"):
            self.set_button_property(name, argument)
        else:
            return super().send(name, args, screen)
        return self

    def insert(self, position, item):
        if type(position) not in NUMERIC_TYPES or not isinstance(item, RadioButton):
            return
        index = int(position)
        if 1 <= index <= len(self.items) + 1:
            self.items.insert(index - 1, item)

    def set_button_property(self, name, value):
        for item in self.items:
            if name == "SETCOLOR":
                item.set("COLORSPEC", item.default_colors() if value is None else value)
            else:
                item.set("STYLE", item.default_style if value is None else value)

    def select(self, value, screen):
        if isinstance(value, str):
            position = next((index for index, item in enumerate(self.items, 1) if item.value == value), 0)
            if self.buffer is None or not position:
                self.buffer = value
        elif type(value) in NUMERIC_TYPES:
            position = int(value)
        else:
            return
        item = self.item(position)
        if item is None or self.current == position:
            return
        previous = self.item(self.current)
        if previous is not None:
            previous.select(False, screen)
            previous.display(screen)
        self.current = position
        self.buffer = item.value if isinstance(self.buffer, str) else position
        item.select(True, screen)
        item.display(screen)

    def step(self, direction, screen):
        if self.focused and self.items:
            start = self.current or (0 if direction == 1 else 1)
            position = (start - 1 + direction) % len(self.items) + 1
            self.select(position, screen)

    def display(self, screen):
        cursor = screen.row, screen.col
        border, caption, shortcut = map(color_attribute, self.colors.split(","))
        box = self.hot_box if self.focused else self.cold_box
        before, _, after = self.caption.partition("&")
        try:
            if box:
                screen.box_rectangle(self.top, self.left, self.bottom, self.right, box[:8], box[8:9] or None, border)
            paint_button_text(screen, self.cap_row, self.cap_col, before + after, caption)
            if after:
                paint_button_text(screen, self.cap_row, self.cap_col + len(before), after[0], shortcut)
            for item in self.items:
                item.display(screen)
        finally:
            screen.cursor(*cursor)

    def set_focus(self, focused, screen):
        if focused == self.focused:
            return
        self.focused = focused
        if not focused and self.vm.valtype(self.focus) == "B":
            self.vm.eval(self.focus)
        for item in self.items:
            item.send("SETFOCUS" if focused else "KILLFOCUS", (), screen)
        self.display(screen)
        if focused and self.vm.valtype(self.focus) == "B":
            self.vm.eval(self.focus)

    def hit_test(self, row, col):
        if not (self.top <= row <= self.bottom and self.left <= col <= self.right):
            return HTNOWHERE
        edge = ((row == self.bottom) - (row == self.top), (col == self.right) - (col == self.left))
        if edge in RECTANGLE_BORDERS:
            return RECTANGLE_BORDERS[edge]
        return next((index for index, item in enumerate(self.items, 1) if item.hit_test(row, col)), HTCLIENT)

    def accel(self, code):
        return next((index for index, item in enumerate(self.items, 1) if item.is_accel(code)), 0)

    def apply_key(self, code, screen):
        if code in (KEY_CODES["up"], KEY_CODES["down"]):
            self.step(1 if code == KEY_CODES["down"] else -1, screen)
            return 0
        if position := self.accel(code):
            self.select(position, screen)
        return code

    def select_hit(self, hit, screen):
        if hit > 0:
            self.select(hit, screen)


def radio_group(vm, top=None, left=None, bottom=None, right=None, *_):
    bounds = top, left, bottom, right
    if all(type(value) in NUMERIC_TYPES for value in bounds):
        return RadioGroup(vm, *map(int, bounds))
    return None
