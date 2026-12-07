"""Text-mode controls hosted by READ."""

from dataclasses import dataclass

from .browse import TBrowse
from .choice import letter_selection
from .clipper_bitmap import bitmap_resource
from .clipper_video import CELL_WIDTH, VGA_CELL_HEIGHT
from .clipper_mouse import HTCAPTION, HTCLIENT, HTNOWHERE
from .numeric import NUMERIC_TYPES
from .terminal import ALT_LETTER_SCANS, DEFAULT_COLORS, KEY_CODES, color_attribute, color_text


@dataclass(frozen=True)
class RadioOption:
    row: int
    col: int
    caption: str
    value: object = None


BROWSE_KEYS = {KEY_CODES[key]: key.upper() for key in (
    "up", "down", "left", "right", "home", "end", "pageup", "pagedown",
)}
CAPTION_SHORTCUTS = {
    **{scan + 256: letter for letter, scan in ALT_LETTER_SCANS.items()},
    **dict(enumerate("1234567890", 376)),
}
RECTANGLE_BORDERS = {
    (-1, -1): -1, (-1, 0): -2, (-1, 1): -3, (0, 1): -4,
    (1, 1): -5, (1, 0): -6, (1, -1): -7, (0, -1): -8,
}


def caption_shortcut(caption):
    return caption.partition("&")[2][:1].casefold() if isinstance(caption, str) else ""


class ControlHandle:
    def __init__(self, field, kind, select_position, choices=(), message=None):
        self.field = field
        self.kind = kind
        self.select_position = select_position
        self.choices = choices
        self.numeric = type(field.cell.value) in NUMERIC_TYPES
        self.selection = select_position(field.cell.value)
        self.message = message
        self.focused = False

    def get(self, name):
        if name == "CLASSNAME":
            return self.kind
        if name == "MESSAGE":
            return self.message
        if name == "CAPTION":
            return self.field.caption or ""
        if name == "HASFOCUS":
            return self.focused
        if name == "TYPEOUT":
            return False
        if name == "VALUE" and self.choices:
            return self.selection + 1
        if name == "BUFFER":
            if not self.choices:
                return self.selection
            if self.numeric:
                return self.selection + 1
            return self.choices[self.selection] if self.selection >= 0 else None
        raise KeyError(name)

    def set(self, name, value):
        if name != "MESSAGE":
            raise KeyError(name)
        self.message = value

    def send(self, name, args, screen):
        if name == "HITTEST" and len(args) == 2:
            return self.hit_test(*args)
        if name == "SELECT" and args:
            self.selection = self.select_position(args[0])
        if name in ("SETFOCUS", "KILLFOCUS"):
            self.focused = name == "SETFOCUS"
            focus = getattr(self.field, "focus", None)
            if self.focused and focus is not None:
                self.field.evaluate(focus)
        if name in ("SELECT", "DISPLAY", "SETFOCUS", "KILLFOCUS"):
            if self.kind == "LISTBOX":
                self.field.scroll_to(self.selection)
            self.field.paint(screen, self.selection, focused=self.focused)
            return self
        if args:
            self.set(name, args[0])
        return self.get(name)

    def hit_test(self, row, col):
        field = self.field
        caption = (field.caption or "").replace("&", "", 1)
        if self.kind in ("LISTBOX", "RADIOGROUP"):
            if self.kind == "LISTBOX":
                top, left, bottom, right = field.row, field.col, field.bottom, field.right
            else:
                top, left, bottom, right = field.bounds
            if self.kind == "LISTBOX" and row == top and left - len(caption) - 1 <= col < left - 1:
                return HTCAPTION
            if not (top <= row <= bottom and left <= col <= right):
                return HTNOWHERE
            border = ((row == bottom) - (row == top), (col == right) - (col == left))
            if border in RECTANGLE_BORDERS:
                return RECTANGLE_BORDERS[border]
            if self.kind == "RADIOGROUP":
                for index, button in enumerate(field.buttons, 1):
                    label = (button.caption or "").replace("&", "", 1)
                    if row == button.row and (button.col <= col < button.col + 3 or
                                              button.col + 4 <= col < button.col + 4 + len(label)):
                        return index
                return HTCLIENT
            item = field.first + row - top
            return item if item <= len(self.choices) else HTCLIENT
        top, left = field.bounds[:2]
        if self.kind == "CHECKBOX" and row == top:
            if left <= col < left + 3:
                return HTCLIENT
            if left + 4 <= col < left + 4 + len(caption):
                return HTCAPTION
        if self.kind == "PUSHBUTTON" and row == top and left <= col < left + len(caption) + 2:
            return HTCLIENT
        return HTNOWHERE

    def select_hit(self, hit, screen):
        if self.choices and 1 <= hit <= len(self.choices):
            self.send("SELECT", [hit], screen)
        elif self.kind == "CHECKBOX" and hit in (HTCLIENT, HTCAPTION):
            self.apply_key(32, screen)
        elif self.kind == "PUSHBUTTON" and hit == HTCLIENT:
            self.activate_pushbutton(screen)

    def apply_key(self, code, screen):
        if self.choices:
            return self.apply_selection_key(code, screen)
        if self.kind == "CHECKBOX" and code == 32:
            self.selection = not self.selection
            self.send("DISPLAY", (), screen)
            self.run_state_block()
        elif self.kind == "PUSHBUTTON" and code in (32, KEY_CODES["enter"]):
            self.activate_pushbutton(screen)
            if code == KEY_CODES["enter"]:
                return 0
        return code

    def activate_pushbutton(self, screen, *, await_release=None):
        if not self.focused:
            return
        self.selection = True
        self.send("DISPLAY", (), screen)
        try:
            if await_release is not None:
                await_release()
            self.run_state_block()
        finally:
            self.selection = False
            self.send("DISPLAY", (), screen)

    def run_state_block(self):
        if self.field.state is not None:
            self.field.evaluate(self.field.state)

    def apply_selection_key(self, code, screen):
        position = self.selection
        if code in (KEY_CODES["up"], KEY_CODES["down"]):
            if self.focused:
                step = 1 if code == KEY_CODES["down"] else -1
                position += step
                if self.kind == "RADIOGROUP":
                    position %= len(self.choices)
                else:
                    position = min(max(position, 0), len(self.choices) - 1)
            code = 0
        elif self.kind == "LISTBOX" and code != 32:
            position = letter_selection(self.field.labels, self.field.searchable, position, code & 0xFF)
        elif self.kind == "RADIOGROUP" and 32 <= code <= 255:
            letter = bytes((code,)).decode("cp437").casefold()
            position = next((index for index, button in enumerate(self.field.buttons)
                             if caption_shortcut(button.caption) == letter), position)
        if position != self.selection:
            self.selection = position
            self.send("DISPLAY", (), screen)
        return code


PUSHBUTTON_PIXELS = {
    "SIZEX": "size_x", "SIZEY": "size_y", "CAPXOFF": "cap_x_off", "CAPYOFF": "cap_y_off",
    "BMPXOFF": "bmp_x_off", "BMPYOFF": "bmp_y_off",
}
BUTTON_PROPERTIES = {
    "BITMAP": "bitmap", "BITMAPS": "bitmaps", **PUSHBUTTON_PIXELS,
    "ROW": "row", "COL": "col", "CAPTION": "caption", "CARGO": "cargo", "COLORSPEC": "colors",
    "STYLE": "style", "FBLOCK": "focus", "SBLOCK": "state", "CAPROW": "cap_row", "CAPCOL": "cap_col",
}


class ButtonControl(ControlHandle):
    """A CheckBox or PushButton constructed independently of a GET."""

    color_count = 4

    def __init__(self, vm, kind, row, col, caption):
        self.vm = vm
        self.kind = kind
        self.choices = ()
        self.row, self.col = row, col
        self.caption = caption
        self.cargo = self.focus = self.state = None
        self.message = ""
        self.focused = self.selection = False
        if self.kind != "PUSHBUTTON":
            self.cap_row, self.cap_col = row, col + 4
            self.style = "[√ ]"
        else:
            self.style = "<>"
            self.bitmap = ""
            self.size_x = self.size_y = 0
            self.cap_x_off = self.cap_y_off = self.bmp_x_off = self.bmp_y_off = -1
        if self.kind == "CHECKBOX":
            self.bitmaps = ["CHECK_F.BMU", "CHECK_E.BMU"]
        palette = vm.terminal.colors
        if tuple(palette) == DEFAULT_COLORS:
            colors = (7, 15, 7, 15) if self.kind == "CHECKBOX" else (7, 112, 15, 15)
        else:
            colors = tuple(palette[index] for index in (4, 1, 0, 3))
        self.colors = ",".join(map(color_text, colors))

    def get(self, name):
        if name in BUTTON_PROPERTIES:
            attribute = BUTTON_PROPERTIES[name]
            if not hasattr(self, attribute):
                raise KeyError(name)
            return getattr(self, attribute)
        return super().get(name)

    def set(self, name, value):
        if name == "MESSAGE":
            super().set(name, value)
            return
        attribute = BUTTON_PROPERTIES[name]
        if not hasattr(self, attribute):
            raise KeyError(name)
        if name in ("ROW", "COL", "CAPROW", "CAPCOL"):
            if type(value) not in NUMERIC_TYPES:
                return
            value = int(value)
        elif name == "STYLE":
            lengths = (2, 8) if self.kind == "PUSHBUTTON" else (4,)
            if not isinstance(value, str) or len(value) not in lengths:
                return
        elif name == "COLORSPEC":
            if not isinstance(value, str) or len(value.split(",")) != self.color_count:
                return
        elif name == "CAPTION" and not isinstance(value, str):
            return
        elif name in ("BITMAP", "BITMAPS") or name in PUSHBUTTON_PIXELS:
            if value is None:
                return
            accepted = {"BITMAP": (str,), "BITMAPS": (list,)}.get(name, NUMERIC_TYPES)
            if type(value) not in accepted:
                self.vm.signal_error("", 1001, [value], subsystem=self.kind)
                return
        setattr(self, attribute, value)

    def send(self, name, args, screen):
        if name == "DISPLAY":
            self.display(screen)
        elif name == "SELECT":
            self.select(args[0] if args else None, screen)
        elif name in ("SETFOCUS", "KILLFOCUS"):
            focused = name == "SETFOCUS"
            if self.focused != focused:
                self.focused = focused
                if focused:
                    self.display(screen)
                self.evaluate_block(self.focus)
                if not focused:
                    self.display(screen)
        else:
            return super().send(name, args, screen)
        return self

    def select(self, key, screen):
        if self.kind == "CHECKBOX":
            selected = key if type(key) is bool else not self.selection
            if selected != self.selection:
                self.selection = selected
                self.display(screen)
                self.run_state_block()
        else:
            release = None
            if type(key) in NUMERIC_TYPES:
                release = lambda: self.wait_for_release(int(key))
            self.activate_pushbutton(screen, await_release=release)

    def apply_key(self, code, screen):
        if self.kind == "PUSHBUTTON" and code == 32:
            self.select(code, screen)
            return code
        return super().apply_key(code, screen)

    def select_hit(self, hit, screen):
        if self.kind == "PUSHBUTTON" and hit == HTCLIENT:
            self.select(hit, screen)
        else:
            super().select_hit(hit, screen)

    def wait_for_release(self, key):
        while self.vm.inkey(0) == key:
            pass

    def run_state_block(self):
        self.evaluate_block(self.state)

    def evaluate_block(self, block):
        if self.vm.valtype(block) == "B":
            self.vm.eval(block)

    def hit_test(self, row, col):
        length = len(self.caption.replace("&", "", 1))
        if self.kind == "CHECKBOX":
            if row == self.row and self.col <= col < self.col + 3:
                return HTCLIENT
            if row == self.cap_row and self.cap_col <= col < self.cap_col + length:
                return HTCAPTION
        else:
            bottom = self.row + (2 if len(self.style) == 8 else 0)
            if self.row <= row <= bottom and self.col <= col < self.col + length + 2:
                return HTCLIENT
        return HTNOWHERE

    def display(self, screen):
        cursor = screen.row, screen.col
        before, _, after = self.caption.partition("&")
        caption = before + after
        normal, focused, accent, shortcut = map(color_attribute, self.colors.split(","))
        color = focused if self.focused else normal
        try:
            surface = self.vm.clipper_video.surface
            if surface is not None and self.kind == "PUSHBUTTON":
                self.display_vga_push(surface.driver, before, after, focused if self.focused else normal, shortcut)
                return
            if self.kind == "CHECKBOX":
                if surface is not None:
                    index = int(not self.selection)
                    if index < len(self.bitmaps):
                        bitmap = bitmap_resource(self.vm.program_path, self.bitmaps[index])
                        if bitmap is not None:
                            surface.driver.bitmap((self.col + 1) * CELL_WIDTH, self.row * VGA_CELL_HEIGHT, bitmap)
                    row, col = self.cap_row, self.cap_col
                    paint_button_text(screen, row, col, caption, color)
                    if after:
                        paint_button_text(screen, row, col + len(before), after[0], shortcut)
                    return
                mark = self.style[1 if self.selection else 2]
                paint_button_text(screen, self.row, self.col, self.style[0], accent)
                paint_button_text(screen, self.row, self.col + 1, mark, color)
                paint_button_text(screen, self.row, self.col + 2, self.style[3], accent)
                row, col = self.cap_row, self.cap_col
                paint_button_text(screen, row, col, caption, color)
            else:
                color = accent if self.selection else color
                row, col = self.row, self.col + 1
                if len(self.style) == 8:
                    screen.box_rectangle(row, self.col, row + 2, col + len(caption), self.style, None, color)
                    row += 1
                    paint_button_text(screen, row, col, caption, color)
                else:
                    paint_button_text(screen, row, self.col, self.style[0] + caption + self.style[1], color)
            if after:
                paint_button_text(screen, row, col + len(before), after[0], shortcut)
        finally:
            screen.cursor(*cursor)


    def display_vga_push(self, raster, before, after, color, shortcut):
        x, y = self.col * CELL_WIDTH, self.row * VGA_CELL_HEIGHT
        caption = before + after
        width = int(self.size_x) or len(caption) * CELL_WIDTH + 12
        height = int(self.size_y) or VGA_CELL_HEIGHT
        if width < 1 or height < 1:
            return

        light, dark = (8, 15) if self.selection else (15, 8)
        inner_width, inner_height = width, height
        if self.focused:
            raster.fill(x + width, y, 1, height, light)
            raster.fill(x + 1, y + height, width, 1, light)
            raster.fill(x, y + height, 1, 1, dark)
            inner_width -= 1
            inner_height -= 1
        raster.fill(x, y, inner_width, inner_height, color & 15)
        raster.fill(x, y, inner_width, 1, light)
        raster.fill(x, y, 1, inner_height + 1, light)
        raster.fill(x + inner_width, y, 1, inner_height + 1, dark)
        raster.fill(x + 1, y + inner_height, inner_width, 1, dark)

        down = int(self.selection)
        cap_x = int(self.cap_x_off) if self.cap_x_off >= 0 else (width - len(caption) * CELL_WIDTH + 4) // 2
        cap_y = int(self.cap_y_off) if self.cap_y_off >= 0 else (height - VGA_CELL_HEIGHT) // 2
        cap_x, cap_y = x + cap_x + down, y + cap_y + down
        bitmap = bitmap_resource(self.vm.program_path, self.bitmap)
        if bitmap is not None:
            bmp_x = x + (int(self.bmp_x_off) if self.bmp_x_off >= 0 else 1) + down
            bmp_y = y + (int(self.bmp_y_off) if self.bmp_y_off >= 0 else 1) + down
            raster.bitmap(bmp_x, bmp_y, bitmap)
        raster.text(cap_x, cap_y, caption, 0)
        if after:
            raster.text(cap_x + len(before) * CELL_WIDTH, cap_y, after[0], shortcut & 15)


def paint_button_text(screen, row, col, text, color):
    if col < 0:
        text, col = text[-col:], 0
    if text and 0 <= row < screen.row_count and col < screen.column_count:
        screen.write(row, col, text, color)


def button_control(vm, row=None, col=None, caption=None, *_, kind):
    if type(row) in NUMERIC_TYPES and type(col) in NUMERIC_TYPES:
        return ButtonControl(vm, kind, int(row), int(col), caption if isinstance(caption, str) else "")
    return None


class RadioButton(ButtonControl):
    color_count = 7
    default_style = "(* )"

    def __init__(self, vm, row, col, caption, data):
        super().__init__(vm, "RADIOBUTTN", row, col, caption)
        self.style = self.default_style
        self.colors = self.default_colors()
        self.data = data

    def default_colors(self):
        palette = self.vm.terminal.colors
        colors = ((7, 15, 15, 112, 7, 7, 15) if tuple(palette) == DEFAULT_COLORS else
                  tuple(palette[index] for index in (4, 4, 1, 1, 0, 0, 3)))
        return ",".join(map(color_text, colors))

    @property
    def value(self):
        if self.data is not None:
            return self.data
        if not isinstance(self.caption, str):
            return self.vm.at("&", self.caption)
        return self.caption.replace("&", "", 1)

    def get(self, name):
        if name == "DATA":
            return self.value
        if name in ("TYPEOUT", "MESSAGE"):
            raise KeyError(name)
        return super().get(name)

    def set(self, name, value):
        if name == "DATA":
            self.data = value
        elif name == "MESSAGE":
            raise KeyError(name)
        elif name != "CARGO":
            super().set(name, value)

    def send(self, name, args, screen):
        if name == "ISACCEL":
            return self.is_accel(args[0] if args else None)
        return super().send(name, args, screen)

    def is_accel(self, code):
        if type(code) in NUMERIC_TYPES and 32 <= int(code) <= 255:
            letter = bytes((int(code),)).decode("cp437").casefold()
            return caption_shortcut(self.caption) == letter
        return False

    def select(self, key, screen):
        selected = key if type(key) is bool else not self.selection
        if selected != self.selection:
            self.selection = selected
            self.run_state_block()

    def hit_test(self, row, col):
        caption = (self.caption or "").replace("&", "", 1)
        if row == self.row and self.col <= col < self.col + 3:
            return HTCLIENT
        if row == self.cap_row and self.cap_col <= col < self.cap_col + len(caption):
            return HTCLIENT
        return HTNOWHERE

    def display(self, screen):
        cursor = screen.row, screen.col
        colors = tuple(map(color_attribute, self.colors.split(",")))
        state = 2 * self.focused + self.selection
        mark = self.style[1 if self.selection else 2]
        before, _, after = (self.caption or "").partition("&")
        try:
            paint_button_text(screen, self.row, self.col, self.style[0] + mark + self.style[3], colors[state])
            paint_button_text(screen, self.cap_row, self.cap_col, before + after, colors[4])
            if after:
                paint_button_text(screen, self.cap_row, self.cap_col + len(before), after[0], colors[5 + self.focused])
        finally:
            screen.cursor(*cursor)


def radio_button(vm, row=None, col=None, caption=None, data=None, *_):
    if type(row) in NUMERIC_TYPES and type(col) in NUMERIC_TYPES:
        return RadioButton(vm, int(row), int(col), caption if isinstance(caption, str) else None, data)
    return None


class GetControl:
    def __init__(self, kind, bounds, cell, name, data, options, evaluate):
        self.kind, self.bounds, self.cell, self.name = kind, bounds, cell, name
        self.valid = options.get("VALID")
        self.when = options.get("WHEN")
        self.caption = options.get("CAPTION") or ""
        self.style = options.get("STYLE")
        self.color = options.get("COLOR")
        self.state = options.get("STATE")
        self.focus = options.get("FOCUS")
        self.message = options.get("MESSAGE")
        self.evaluate = evaluate
        self.buttons = []
        self.browse = None
        if kind == "RADIOGROUP":
            if not isinstance(data, list) or not data:
                raise ValueError("RADIOGROUP needs an array of radio buttons")
            self.buttons = [item if isinstance(item, RadioButton) else RadioOption(*item) for item in data]
        elif kind == "TBROWSE":
            if not isinstance(data, TBrowse):
                raise ValueError("GET TBROWSE needs a TBrowse object")
            self.browse = data
            if "MESSAGE" in options:
                self.browse.message = self.message
        elif kind == "CHECKBOX" and type(cell.value) is not bool:
            raise ValueError(f"GET {kind} needs a logical variable")

    def control_handle(self):
        if self.buttons:
            return ControlHandle(self, self.kind, self.selected, tuple(button.value for button in self.buttons),
                                 self.message)
        return ControlHandle(self, self.kind, bool, message=self.message)

    def selected(self, value):
        if type(value) in NUMERIC_TYPES:
            return max(0, min(len(self.buttons) - 1, int(value) - 1))
        return next((i for i, button in enumerate(self.buttons) if button.value == value), 0)

    def paint(self, screen, value, *, focused=False):
        row, col = self.bounds[:2]
        tint = screen.enhanced if focused else screen.standard
        if isinstance(self.color, str):
            colors = self.color.split(",")
            index = 1 if focused and len(colors) > 1 else 0
            tint = color_attribute(colors[index])
        before, marker, after = self.caption.partition("&")
        caption = before + after
        if self.kind == "CHECKBOX":
            style = self.style or "[√ ]"
            if len(style) != 4:
                raise ValueError("CHECKBOX STYLE needs four characters")
            mark = style[1] if value else style[2]
            screen.write(row, col, style[0] + mark + style[3] + (" " + caption if caption else ""), tint)
            if marker and after:
                screen.write(row, col + 4 + len(before), after[0], tint | 8)
        elif self.kind == "PUSHBUTTON":
            style = self.style or "<><>"
            if len(style) not in (2, 4):
                raise ValueError("PUSHBUTTON STYLE needs two or four characters")
            left, right = style[2:4] if focused and len(style) >= 4 else style[:2]
            screen.write(row, col, left + caption + right, tint)
            if marker and after:
                screen.write(row, col + 1 + len(before), after[0], tint | 8)
        elif self.kind == "RADIOGROUP":
            bottom, right = self.bounds[2:]
            screen.box_rectangle(row, col, bottom, right, "┌─┐│┘─└│", None, tint)
            if caption:
                screen.write(row, col + 2, caption, tint)
            for index, button in enumerate(self.buttons):
                mark = "*" if index == value else " "
                screen.write(button.row, button.col, "(" + mark + ")", tint | 8 if index == value else tint)
                screen.write(button.row, button.col + 3, " " + (button.caption or "").replace("&", "", 1), tint)
        else:
            self.browse.force_stable()
        screen.cursor(row, col)


class ControlEditor:
    def __init__(self, field, screen):
        self.field = field
        self.original = field.cell.value
        self.value = field.selected(self.original) if field.buttons else self.original
        self.cursor_style = screen.set_cursor_style(0)
        if field.browse is None:
            field.owner.control.focused = True
        if field.focus is not None:
            field.evaluate(field.focus)

    def paint(self, screen):
        if self.field.browse is None:
            self.field.owner.control.selection = self.value
        self.field.paint(screen, self.value, focused=True)

    def close(self, screen):
        if self.field.browse is None:
            self.field.owner.control.focused = False
        self.field.paint(screen, self.value)
        screen.set_cursor_style(self.cursor_style)

    def edit(self, code):
        field = self.field
        if field.buttons:
            if code in (KEY_CODES["right"], KEY_CODES["down"]):
                self.value = (self.value + 1) % len(field.buttons)
            elif code in (KEY_CODES["left"], KEY_CODES["up"]):
                self.value = (self.value - 1) % len(field.buttons)
            elif 32 <= code <= 255:
                character = bytes((code,)).decode("cp437").casefold()
                for index, button in enumerate(field.buttons):
                    if caption_shortcut(button.caption) == character:
                        self.value = index
                        break
        elif field.browse is not None:
            if command := BROWSE_KEYS.get(code):
                field.browse.send(command, [])
        elif code == 32:
            self.activate()

    def activate(self):
        field = self.field
        if field.kind in ("CHECKBOX", "PUSHBUTTON"):
            self.value = not self.value if field.kind == "CHECKBOX" else False
            field.owner.control.selection = self.value
            field.cell.value = self.value
            field.owner.control.run_state_block()

    def assign(self):
        value = self.value
        if self.field.kind == "PUSHBUTTON":
            value = False
        elif self.field.buttons:
            value = value + 1 if type(self.original) in NUMERIC_TYPES else self.field.buttons[value].value
        self.field.cell.value = value
        return value != self.original
