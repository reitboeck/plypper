"""GET editing, READ navigation, and text menus."""

from bisect import bisect_left
from dataclasses import dataclass, field
from typing import TYPE_CHECKING
from copy import copy
from decimal import Decimal
import re

from .dates import ClipperDate, DATE_PARTS, DateSettings
from .clipper_mouse import HTCAPTION, HTCLIENT, HTNOWHERE
from .get_controls import ControlEditor, ControlHandle, GetControl
from .listbox import ListBox, ListBoxEditor, listbox_colors
from .numeric import NUMERIC_TYPES, number_text, rounded_number
from .terminal import KEY_CODES, color_attribute, color_text

if TYPE_CHECKING:
    from .runtime import Accessor, Block, Cell


NEXT_FIELD = ("tab", "down")
PREVIOUS_FIELD = ("backtab", "up")
FINISH_CONTROL_READ = frozenset(KEY_CODES[key] for key in ("pageup", "pagedown", "ctrl-end"))
GE_NOEXIT, GE_UP, GE_DOWN, GE_TOP, GE_BOTTOM, GE_ENTER, GE_WRITE, GE_ESCAPE, GE_WHEN, GE_SHORTCUT, GE_MOUSEHIT = range(11)
GET_KEY_EXITS = {
    KEY_CODES["up"]: GE_UP, KEY_CODES["backtab"]: GE_UP,
    KEY_CODES["down"]: GE_DOWN, KEY_CODES["tab"]: GE_DOWN,
    KEY_CODES["enter"]: GE_ENTER,
    KEY_CODES["pageup"]: GE_WRITE, KEY_CODES["pagedown"]: GE_WRITE, KEY_CODES["ctrl-end"]: GE_WRITE,
    KEY_CODES["ctrl-home"]: GE_TOP,
}
TBROWSE_GET_EXIT_KEYS = frozenset(KEY_CODES[key] for key in ("tab", "backtab", "enter", "esc", "ctrl-end"))
GET_KEY_METHODS = {
    KEY_CODES["ctrl-u"]: "UNDO", KEY_CODES["home"]: "HOME", KEY_CODES["end"]: "END",
    KEY_CODES["right"]: "RIGHT", KEY_CODES["left"]: "LEFT",
    KEY_CODES["ctrl-right"]: "WORDRIGHT", KEY_CODES["ctrl-left"]: "WORDLEFT",
    KEY_CODES["backspace"]: "BACKSPACE", KEY_CODES["delete"]: "DELETE",
    KEY_CODES["ctrl-t"]: "DELWORDRIGHT", KEY_CODES["ctrl-y"]: "DELEND", 127: "DELWORDLEFT",
}
CURRENT_VALUE = object()
GET_PROPERTIES = {"ROW": "row", "COL": "col", "NAME": "name", "PICTURE": "picture", "EXITSTATE": "exit_state",
                  "TYPEOUT": "type_out", "READER": "reader", "PREBLOCK": "when", "POSTBLOCK": "valid",
                  "SUBSCRIPT": "subscript", "MESSAGE": "message", "CONTROL": "control", "CAPTION": "caption",
                  "CAPROW": "cap_row", "CAPCOL": "cap_col"}


def get_color_spec(screen, color=None):
    if color is None:
        palette = screen.colors
        accelerator = screen.standard | 8 if screen.is_default_color() else palette[3]
        return ",".join(map(color_text, (palette[4], palette[1], palette[0], accelerator)))
    pairs = color.split(",")[:4] if isinstance(color, str) else ["N/N"]
    pairs = [color_text(color_attribute(pair.strip() or "N/N")) for pair in pairs]
    return ",".join(pairs + [pairs[0]] * (4 - len(pairs)))


@dataclass
class GetBinding:
    block: "Block"
    evaluate: object

    @property
    def value(self):
        return self.evaluate(self.block) if self.block is not None else None

    @value.setter
    def value(self, value):
        if self.block is not None:
            self.evaluate(self.block, value)


@dataclass
class Get:
    row: int
    col: int
    cell: "Cell | Accessor | GetBinding"
    picture: str | None
    valid: "Block | None"
    when: "Block | None" = None
    dates: DateSettings | None = None
    name: str = ""
    normal_color: int | None = None
    active_color: int | None = None
    invisible: bool = False
    color_spec: str | None = None
    binding_arguments: tuple = ()
    assign_on_undo: bool = False
    exit_state: int | None = None
    type_out: bool = False
    reader: object = None
    message: str | None = None
    control: object = None
    caption: str = ""
    cap_row: int = 0
    cap_col: int = 0
    gui_field: object = field(default=None, repr=False, compare=False)
    subscript: list | None = None
    defer_value: bool = False
    owner: object = field(default=None, init=False, repr=False, compare=False)
    editor: "Editor | None" = field(default=None, init=False, repr=False, compare=False)
    unbound_focus: bool = field(default=False, init=False)

    def __post_init__(self):
        if not self.defer_value:
            self.prepare(self.cell.value)

    def prepare(self, value):
        self.numeric = type(value) in NUMERIC_TYPES
        self.logical = type(value) is bool
        self.date = isinstance(value, ClipperDate)
        self.mask = None
        self.decimals = 0
        self.decimal_slot = None
        self.uppercase = self.picture == "@!"
        self.visible_width = None
        self.clear_on_type = False
        picture = self.picture
        if isinstance(picture, str):
            if picture.upper().startswith("@K "):
                self.clear_on_type = True
                picture = picture[3:]
            scrolling = re.fullmatch(r"@(!?)S([1-9][0-9]*)(?: +(.+))?", picture, re.IGNORECASE)
            if scrolling and isinstance(value, str):
                self.uppercase = bool(scrolling[1])
                self.visible_width = int(scrolling[2])
                picture = scrolling[3]
        if self.numeric and not picture:
            default = number_text(value)
            whole, separator, fraction = default.partition(".")
            picture = "9" * len(whole) + separator + "9" * len(fraction)
        if self.numeric and isinstance(picture, str) and re.fullmatch(r"9+(?:\.9+)?", picture):
            self.width = len(picture)
            if "." in picture:
                self.mask = tuple(picture)
                self.decimal_slot = picture.index(".")
                self.decimals = self.width - self.decimal_slot - 1
                self.editable = tuple(i for i, char in enumerate(self.mask) if char == "9")
        elif self.logical and (picture is None or isinstance(picture, str)
                               and re.fullmatch(r"(?:@! +)?[YL]", picture, re.IGNORECASE)):
            self.logical_mask = picture[-1].upper() if picture else "L"
            self.width = 1
        elif self.date and self.picture is None and self.dates is not None:
            self.width = len(self.dates.format)
            fixed = [None] * self.width
            for match in DATE_PARTS.finditer(self.dates.format):
                for position in range(match.start(), match.end()):
                    fixed[position] = "9"
            self.mask = tuple(char if char is not None else literal
                              for char, literal in zip(fixed, self.dates.format))
            self.editable = tuple(i for i, marker in enumerate(fixed) if marker is not None)
        elif isinstance(value, str):
            if picture in (None, "@!"):
                self.width = len(value)
            elif picture and not picture.startswith("@"):
                self.mask = tuple(picture)
                self.width = len(self.mask)
                self.editable = tuple(i for i, char in enumerate(self.mask) if char in "9ANX!#")
            else:
                raise ValueError("Unsupported character GET PICTURE")
        else:
            raise ValueError("Unsupported GET type or PICTURE")
        if self.mask is None:
            self.editable = tuple(range(self.width))
        if not self.editable and not self.defer_value:
            raise ValueError("GET requires at least one editable position")
        self.visible_width = min(self.width, self.visible_width or self.width)
        self.defer_value = False

    def display_value(self, value=CURRENT_VALUE):
        if value is CURRENT_VALUE:
            value = self.cell.value
        if self.defer_value:
            self.prepare(value)
        if self.numeric:
            return number_text(value, self.width, self.decimals)
        if self.logical:
            if self.logical_mask == "Y":
                return "Y" if value else "N"
            return "T" if value else "F"
        if self.date:
            return self.dates.render(value)
        text = value[:self.width].ljust(self.width)
        if self.mask is not None:
            positions = set(self.editable)
            return "".join((upper_char(char) if marker == "!" else char) if index in positions else marker
                           for index, (marker, char) in enumerate(zip(self.mask, text)))
        if self.uppercase:
            return "".join(upper_char(char) for char in text)
        return text

    def open_editor(self, *, intensity=True):
        self.editor = Editor(self, intensity=intensity)
        return self.editor

    @property
    def unbound(self):
        return isinstance(self.cell, GetBinding) and self.cell.block is None

    def get(self, name):
        if name == "CLASSNAME":
            return "GET"
        if name == "BLOCK" and isinstance(self.cell, GetBinding):
            return self.cell.block
        if name == "COLORSPEC":
            return self.color_spec
        if name == "TYPE":
            if self.defer_value:
                value = self.cell.value
                if type(value) in NUMERIC_TYPES:
                    return "N"
                return {str: "C", bool: "L", ClipperDate: "D"}.get(type(value), "U")
            return "N" if self.numeric else "D" if self.date else "L" if self.logical else "C"
        if name == "HASFOCUS":
            return self.editor is not None or self.unbound_focus
        if name == "BUFFER":
            return self.editor.buffer if self.editor is not None else None
        if name == "POS":
            return self.editable[self.editor.position] + 1 if self.editor is not None and self.editable else 0
        if name == "CHANGED":
            return self.editor is not None and self.editor.changed
        return getattr(self, GET_PROPERTIES[name])

    def set(self, name, value):
        if name == "BLOCK" and isinstance(self.cell, GetBinding):
            self.cell.block = value
            return
        if name == "COLORSPEC":
            self.color_spec = value
            palette = value.split(",")
            self.normal_color = color_attribute(palette[0])
            self.active_color = color_attribute(palette[1] if len(palette) > 1 else palette[0])
            return
        setattr(self, GET_PROPERTIES[name], value)
        if name == "PICTURE":
            self.__post_init__()

    def hit_test(self, row, col):
        if isinstance(self.control, ControlHandle):
            return self.control.hit_test(row, col)
        if isinstance(self.gui_field, GetControl) and self.gui_field.browse is not None:
            return self.gui_field.browse.hit_test(row, col)
        width = getattr(self, "visible_width", None)
        if width and row == self.row and self.col <= col < self.col + width:
            return HTCLIENT
        if isinstance(self.caption, str) and row == self.cap_row and self.cap_col <= col < self.cap_col + len(self.caption):
            return HTCAPTION
        return HTNOWHERE

    def paint_caption(self, screen):
        if not isinstance(self.caption, str) or not self.caption or not 0 <= self.cap_row < screen.row_count:
            return
        before, _, after = self.caption.partition("&")
        caption = before + after
        left = max(0, self.cap_col)
        colors = (self.color_spec or "").split(",")
        caption_color = color_attribute(colors[2]) if len(colors) > 2 and colors[2].strip() else screen.standard
        shortcut_color = color_attribute(colors[3]) if len(colors) > 3 and colors[3].strip() else screen.standard | 8
        if left < screen.column_count:
            screen.write(self.cap_row, left, caption[left - self.cap_col:], caption_color)
        if after and 0 <= self.cap_col + len(before) < screen.column_count:
            screen.write(self.cap_row, self.cap_col + len(before), after[0], shortcut_color)

    def send(self, name, args, terminal):
        if name == "HITTEST" and len(args) == 2:
            return self.hit_test(*args)
        if name == "VARGET":
            return self.cell.value
        if name == "VARPUT" and args:
            self.cell.value = args[0]
            return args[0]
        if name == "SETFOCUS":
            if self.editor is None:
                self.unbound_focus = self.unbound
                if not self.unbound_focus:
                    self.open_editor().paint(terminal)
                self.type_out = not self.unbound_focus and not self.editable
            return self
        elif name == "KILLFOCUS":
            if self.editor is not None:
                self.editor.close(terminal)
            self.type_out = False
            return self
        elif name == "BADDATE":
            return bool(self.editor and self.date and any(c.isdigit() for c in self.editor.buffer)
                        and not self.dates.parse(self.editor.buffer).julian)
        elif name == "COLORDISP":
            if args and isinstance(args[0], str):
                self.set("COLORSPEC", get_color_spec(terminal, args[0]))
            return self.send("DISPLAY", (), terminal)
        elif name == "DISPLAY":
            if not self.unbound:
                (self.editor or Editor(self, intensity=False)).paint(terminal)
            return self
        elif name in ("INSERT", "OVERSTRIKE", "ASSIGN", "RESET", "UPDATEBUFFER", "UNDO", "LEFT", "RIGHT",
                       "HOME", "END", "DELETE", "BACKSPACE", "TODECPOS", "WORDLEFT", "WORDRIGHT",
                       "DELEND", "DELWORDLEFT", "DELWORDRIGHT"):
            if self.editor is None:
                return None
            if name == "ASSIGN":
                self.editor.assign()
            elif name == "UNDO":
                self.editor.undo()
                self.type_out = False
            elif name in ("RESET", "UPDATEBUFFER"):
                self.editor.reset()
                self.type_out = False
            elif name in ("WORDLEFT", "WORDRIGHT", "DELWORDLEFT", "DELWORDRIGHT", "DELEND"):
                self.editor.word_edit(name)
                self.type_out = False
            else:
                key = args[0] if name in ("INSERT", "OVERSTRIKE") else "." if name == "TODECPOS" else name.lower()
                self.type_out = self.editor.edit(key, insert=name == "INSERT")
            self.editor.paint(terminal)
        else:
            if args:
                self.set(name, args[0])
            return self.get(name)

    def input_char(self, char, position):
        if self.logical:
            char = char.upper()
            if char not in "TNYF":
                return None
            if self.logical_mask == "Y":
                return "Y" if char in "TY" else "N"
            return "T" if char in "TY" else "F"
        if self.numeric:
            return char if char in "0123456789" or (position == 0 and char in "+-") else None
        if self.mask is not None:
            marker = self.mask[position]
            if marker == "9" and char not in "0123456789":
                return None
            if marker == "#" and char not in "0123456789 +-":
                return None
            if marker == "A" and not char.isalpha():
                return None
            if marker == "N" and not char.isalnum():
                return None
            if marker == "!":
                return upper_char(char)
        return upper_char(char) if self.uppercase else char


def upper_char(char):
    upper = char.upper()
    return upper if len(upper) == 1 and upper.encode("cp437", errors="ignore") else char


class Editor:
    def __init__(self, field, *, intensity=True):
        self.field = field
        self.intensity = intensity
        self.original = field.cell.value
        self.reset(self.original)

    def reset(self, value=CURRENT_VALUE):
        self.buffer = self.field.display_value(value)
        self.position = 0
        self.offset = 0
        self.changed = False
        self.clear_on_digit = self.field.numeric
        self.clear_on_type = self.field.clear_on_type and not self.field.numeric

    def start_numeric_edit(self):
        if not self.clear_on_digit:
            return
        point = self.field.decimal_slot
        if point is None:
            self.buffer = " " * self.field.width
        else:
            self.buffer = " " * point + "." + " " * self.field.decimals
        self.clear_on_digit = False

    def paint(self, screen):
        field = self.field
        column = field.editable[self.position] if field.editable else 0
        self.offset = max(0, min(self.offset, column), column - field.visible_width + 1)
        color = field.active_color if self.intensity else field.normal_color
        if not field.invisible:
            field.paint_caption(screen)
            screen.write(field.row, field.col, self.buffer[self.offset:self.offset + field.visible_width], color)
        screen.cursor(field.row, field.col + column - self.offset)

    def click(self, column, screen):
        editable = self.field.editable
        if not editable:
            return
        position = min(bisect_left(editable, column - self.field.col), len(editable) - 1)
        if position != self.position:
            self.position = position
            self.offset = 0
            self.clear_on_type = self.clear_on_digit = False
            self.field.type_out = False
            self.paint(screen)

    def close(self, screen):
        field = self.field
        if field.editor is self:
            field.editor = None
        if not field.invisible and (field.normal_color is not None or field.active_color is not None):
            cursor = screen.row, screen.col
            screen.write(field.row, field.col, field.display_value()[:field.visible_width], field.normal_color)
            screen.cursor(*cursor)

    def word_edit(self, action):
        if not self.field.editable:
            return
        text = "".join(self.buffer[i] for i in self.field.editable)
        start = end = self.position
        if action.endswith("LEFT"):
            start = len(text[:start].rstrip())
            while start and text[start - 1] != " ":
                start -= 1
        elif action == "DELEND":
            end = len(text)
        else:
            while end < len(text) and text[end] != " ":
                end += 1
            while end < len(text) and text[end] == " ":
                end += 1
        if action.startswith("DEL"):
            for _ in range(end - start):
                self.erase(start)
            self.position = start
        else:
            self.position = min(len(text) - 1, start if action == "WORDLEFT" else end)

    def erase(self, position):
        chars = list(self.buffer)
        editable = self.field.editable
        for current, following in zip(editable[position:], editable[position + 1:]):
            chars[current] = chars[following]
        chars[editable[-1]] = " "
        self.buffer = "".join(chars)
        self.changed = True
        self.clear_on_digit = False

    def edit(self, key, *, insert=False):
        if not self.field.editable:
            return False
        last = len(self.field.editable) - 1
        clear_on_type, self.clear_on_type = self.clear_on_type, False
        if key == "left":
            self.position = max(0, self.position - 1)
            self.clear_on_digit = False
        elif key == "right":
            self.position = min(last, self.position + 1)
            self.clear_on_digit = False
        elif key == "home":
            self.position = 0
        elif key == "end":
            text = "".join(self.buffer[index] for index in self.field.editable)
            self.position = min(last, len(text.rstrip(" ")))
            self.clear_on_digit = False
        elif key == "backspace" and self.position:
            self.position -= 1
            self.erase(self.position)
        elif key == "delete":
            self.erase(self.position)
        elif key in (".", ",") and self.field.decimal_slot is not None:
            self.start_numeric_edit()
            point = self.field.decimal_slot
            integer = self.buffer[:point].replace(" ", "")
            if any(char.isdigit() for char in integer):
                sign = integer[:1] if integer.startswith(("+", "-")) else ""
                digits = integer[len(sign):].lstrip("0") or "0"
                self.buffer = (sign + digits).rjust(point) + self.buffer[point:]
            self.position = point
        elif len(key) == 1 and (key.isprintable() or key == "\xa0"):
            position = self.field.editable[self.position]
            key = self.field.input_char(key, position)
            if key is None:
                return False
            if clear_on_type:
                editable = set(self.field.editable)
                self.buffer = "".join(" " if index in editable else char
                                      for index, char in enumerate(self.buffer))
            self.start_numeric_edit()
            full = self.position == last
            if insert:
                chars = list(self.buffer)
                editable = self.field.editable
                end = self.position
                while end < last and editable[end + 1] == editable[end] + 1:
                    end += 1
                for index in range(end, self.position, -1):
                    chars[editable[index]] = chars[editable[index - 1]]
                chars[position] = key
                self.buffer = "".join(chars)
            else:
                self.buffer = self.buffer[:position] + key + self.buffer[position + 1:]
            self.position = min(last, self.position + 1)
            self.changed = True
            return full
        return False

    def assign(self):
        field = self.field
        if field.numeric:
            text = self.buffer.replace(" ", "")
            value = Decimal(text) if any(char.isdigit() for char in text) else Decimal(0)
            field.cell.value = rounded_number(value, field.decimals) if field.decimals else int(value)
        elif field.logical:
            if self.buffer in ("T", "Y", "F", "N"):
                field.cell.value = self.buffer in ("T", "Y")
        elif field.date:
            value = field.dates.parse(self.buffer)
            if value.julian == 0 and any(self.buffer[index].isdigit() for index in field.editable):
                return False
            field.cell.value = value
        else:
            field.cell.value = self.buffer
        return True

    def undo(self):
        if self.field.assign_on_undo or self.changed or self.field.cell.value != self.original:
            self.field.cell.value = self.original
        self.reset()


@dataclass
class ReadNavigation:
    bumped_top: bool | None = None
    bumped_bottom: bool | None = None
    last_exit: int | None = None
    last_position: int | None = None
    read_var_slot: object = None
    next_get: int | None = None
    hit_code: int | None = None
    position: int | None = None

    def record_exit(self, position, direction):
        self.bumped_top = self.bumped_bottom = False
        self.last_position = position
        self.last_exit = direction


class Form:
    def __init__(self, terminal, evaluate, dates, key_binding=None, *, gui_validate=None):
        self.terminal = terminal
        self.evaluate = evaluate
        self.key_binding = key_binding
        self.gui_validate = gui_validate
        self.active_fields = None
        self.navigation = ReadNavigation()
        self.active_get = None
        self.read_name = ""
        self.read_procedure = self.read_line = None
        self.read_message_snapshot = None
        self.read_killed = None
        self.dates = dates
        self.gets = []
        self.updated = False
        self.confirm = False
        self.exit_at_ends = False
        self.escape = True
        self.insert = False
        self.scoreboard = True
        self.range_message = None
        self.bell = False
        self.intensity = True
        self.delimiters = False
        self.delimiter_chars = "::"
        self.message_row = 0
        self.message_center = False
        self.prompts = []
        self.wrap_menu = False

    def prompt(self, row, col, text, message=None):
        if not isinstance(text, str):
            raise ValueError("PROMPT requires character text")
        self.terminal.write(row, col, text)
        self.prompts.append((row, col, text, message))

    def show_prompt(self, prompt, color, *, active=False):
        row, col, title, message = prompt
        screen = self.terminal
        if active and 0 < self.message_row < screen.row_count:
            if message is not None and not isinstance(message, str):
                message = self.evaluate(message)
            message = message if isinstance(message, str) else ""
            message = message[:screen.column_count]
            message = message.center(screen.column_count) if self.message_center else message.ljust(screen.column_count)
            screen.write(self.message_row, 0, message)
        screen.write(row, col, title, color)

    def menu(self, initial, *, end_at_prompt=False, binding_arguments=()):
        prompts, self.prompts = self.prompts, []
        if not prompts:
            return 0
        screen = self.terminal
        count = len(prompts)
        selection = max(1, min(count, initial)) if type(initial) in NUMERIC_TYPES else 1
        position = int(selection) - 1
        self.show_prompt(prompts[position], screen.enhanced, active=True)
        try:
            for _, code in screen.events():
                binding = self.key_binding(code) if self.key_binding is not None else None
                if binding is not None:
                    self.evaluate(binding, *binding_arguments)
                    continue
                if code in (3, 13, 18):
                    return selection
                if code == 27:
                    return 0
                if code in (4, 5, 19, 24):
                    following = position + (1 if code in (4, 24) else -1)
                    following = following % count if self.wrap_menu else max(0, min(count - 1, following))
                elif code in (1, 6):
                    following = 0 if code == 1 else count - 1
                elif 32 <= code <= 255:
                    key = bytes((code,)).decode("cp437").casefold()
                    for index, (_, _, text, _) in enumerate(prompts, 1):
                        if text.lstrip().casefold().startswith(key):
                            self.show_prompt(prompts[position], screen.standard)
                            position = index - 1
                            self.show_prompt(prompts[position], screen.enhanced, active=True)
                            return index
                    continue
                else:
                    continue
                if following != position:
                    self.show_prompt(prompts[position], screen.standard)
                    position = following
                    selection = position + 1
                    self.show_prompt(prompts[position], screen.enhanced, active=True)
            return 0
        finally:
            if end_at_prompt:
                row, col, text, _ = prompts[position]
                screen.cursor(row, col + len(text))
            else:
                screen.cursor(screen.row_count - 2, 0)

    def edit(self, editor, key):
        if key == "insert":
            self.insert = not self.insert
            return False
        return editor.edit(key, insert=self.insert)

    def read_text(self, cell, row, col, say, prompt, *, secret=False):
        screen = self.terminal
        field_col = col + len(prompt)
        if not 0 <= row < screen.row_count or not 0 <= col < screen.column_count:
            return cell.value
        if not 0 < len(cell.value) <= screen.column_count - field_col:
            return cell.value
        field = Get(row, field_col, cell, None, None)
        editor = Editor(field)
        previous_cursor = screen.row, screen.col

        def paint(value, attribute):
            screen.write(row, field_col, "*" * len(value) if secret else value, attribute)

        if prompt:
            screen.write(row, col, prompt)
        try:
            while True:
                paint(editor.buffer, screen.enhanced)
                screen.cursor(row, field_col + editor.position)
                event = next(screen.events(), None)
                if event is None:
                    raise ValueError("GET input ended before Enter or Escape")
                key, code = event
                binding = self.key_binding(code) if self.key_binding is not None else None
                if binding is not None:
                    self.evaluate(binding)
                elif key == "esc" and self.escape:
                    break
                elif key in ("enter", *NEXT_FIELD, *PREVIOUS_FIELD) or (self.edit(editor, key) and not self.confirm):
                    editor.assign()
                    break
            paint(cell.value, screen.standard if say else screen.enhanced)
            return cell.value
        finally:
            screen.cursor(*previous_cursor)

    def add(self, fields, row, col, cell, picture, valid, when=None, name="", color=None, *,
            message=None, caption=None, send=None):
        normal = active = None
        if color is not None and not isinstance(color, str):
            raise ValueError("GET COLOR requires character text")
        if color is not None and send is None:
            colors = color.split(",")
            normal = color_attribute(colors[0]) if colors[0].strip() else None
            active = color_attribute(colors[1]) if len(colors) > 1 and colors[1].strip() else normal
        field_col = col + int(self.delimiters)
        subscripts = getattr(cell, "subscripts", ())
        field = Get(row, field_col, cell, picture, valid, when, copy(self.dates), name, normal, active,
                    subscript=[int(index) for index in subscripts] if subscripts else None, defer_value=send is not None)
        if send is not None:
            self.terminal.cursor(row, col)
            field.set("COLORSPEC", get_color_spec(self.terminal, color))
        if send is None and not 0 < field.visible_width <= self.terminal.column_count - field_col:
            raise ValueError("GET field must fit on one screen row")
        fields.append(field)
        if caption is not None:
            field.caption = self.evaluate(caption)
            field.cap_row = row
            label = self.evaluate(caption)
            field.cap_col = field.col - len(label.replace("&", "", 1)) - 1
        if message is not None:
            field.message = self.evaluate(message)
        if send is not None:
            self.evaluate(send, field)
        field.paint_caption(self.terminal)
        text = field.display_value()[:field.visible_width]
        if self.delimiters and send is not None:
            self.terminal.write(field.row, field.col - 1, self.delimiter_chars[0])
            self.terminal.write(field.row, field.col, text + self.delimiter_chars[1], field.normal_color)
        elif self.delimiters:
            self.terminal.write(row, col, self.delimiter_chars[0] + text + self.delimiter_chars[1], field.normal_color)
        else:
            self.terminal.write(field.row, field.col, text, field.normal_color)

    def add_listbox(self, fields, bounds, cell, items, valid, when, name, caption, color):
        field = ListBox(*bounds, cell, items, valid, when, name, caption, listbox_colors(self.terminal, color))
        control = ControlHandle(field, "LISTBOX", field.selection, field.values)
        get = self.add_control(fields, field, control, bounds)
        control.send("DISPLAY", (), self.terminal)
        return get

    def add_control(self, fields, field, control, bounds):
        row, col = bounds[:2]
        get = Get(row, col, field.cell, None, field.valid, field.when, dates=self.dates, name=field.name,
                  control=control, gui_field=field, defer_value=True)
        field.owner = get
        fields.append(get)
        return get

    def post_active_get(self, field):
        self.active_get = getattr(field, "owner", None) or field
        subscripts = getattr(field, "subscript", getattr(field.cell, "subscripts", ())) or ()
        self.read_name = field.name.upper() + "".join(f"[{int(index)}]" for index in subscripts)

    def eligible_field(self, fields, start, step, message):
        stop = len(fields) if step == 1 else -1
        for position in range(start, stop, step):
            field = fields[position]
            self.navigation.position = position + 1
            self.post_active_get(field)
            if self.gui_validate is not None and not isinstance(field, Get):
                get = field.owner
                if self.gui_validate(get, get.control, message, before=True):
                    return position
                if self.read_killed:
                    return None
                continue
            when = field.when
            if when is None:
                return position
            result = self.evaluate_validation(when, field)
            if type(result) is not bool:
                raise ValueError("GET WHEN must return a logical value")
            if result:
                return position
        return None

    def paint_insert_indicator(self):
        if self.scoreboard:
            screen = self.terminal
            row, col = screen.row, screen.col
            screen.write(0, max(0, screen.column_count - 20), "Ins" if self.insert else "   ")
            screen.cursor(row, col)

    @property
    def active_index(self):
        return self.navigation.position or 0

    def read(self, fields, *, save=False, insert_indicator=False, start=None, text_reader=None, message=None):
        previous = self.active_fields, self.navigation, self.read_killed, self.active_get
        self.active_fields = fields
        self.navigation = ReadNavigation(read_var_slot=self.navigation.read_var_slot, next_get=0, hit_code=0, position=0)
        self.read_killed = False
        try:
            if text_reader is None:
                self.read_fields(fields, save, insert_indicator, start, message)
            else:
                self.read_text_fields(fields, start, text_reader)
                if not save:
                    fields.clear()
        finally:
            if self.read_killed and not save:
                fields.clear()
            self.active_fields, self.navigation, self.read_killed, self.active_get = previous

    def kill_read(self, *values):
        previous = self.read_killed
        if values:
            self.read_killed = values[0]
        return previous

    def request_read_stop(self):
        self.read_killed = True

    def clear_read(self):
        self.active_fields = None
        self.navigation.position = 0
        self.request_read_stop()

    def move_text_get(self, position, direction, count):
        state = self.navigation
        if direction == GE_WHEN:
            direction = state.last_exit or GE_DOWN
        elif direction in (GE_ESCAPE, GE_WRITE):
            return 0, direction
        else:
            state.record_exit(position, direction)
        if direction in (GE_SHORTCUT, GE_MOUSEHIT):
            return state.next_get, direction
        if direction == GE_TOP:
            position, direction, state.bumped_top = 1, GE_DOWN, True
        elif direction == GE_BOTTOM:
            position, direction, state.bumped_bottom = count, GE_UP, True
        elif direction in (GE_DOWN, GE_ENTER):
            position += 1
        elif direction == GE_UP:
            position -= 1
        if position == 0 and not (self.exit_at_ends or state.bumped_bottom):
            position, direction, state.bumped_top = state.last_position, GE_DOWN, True
        elif position > count:
            if self.exit_at_ends or state.bumped_top or direction == GE_ENTER:
                position = 0
            else:
                position, direction, state.bumped_bottom = state.last_position, GE_UP, True
        state.last_exit = direction
        return position, direction

    def read_text_fields(self, fields, start, reader):
        self.updated = False
        screen = self.terminal
        cursor_style = screen.set_cursor_style(0)
        position = 0 if start is None else start + 1
        direction = GE_DOWN if start is None else GE_NOEXIT
        position, direction = self.move_text_get(position, direction, len(fields))
        try:
            while 1 <= position <= len(fields) and not self.read_killed:
                field = fields[position - 1]
                self.navigation.position = position
                self.post_active_get(field)
                if direction not in (GE_SHORTCUT, GE_MOUSEHIT):
                    field.exit_state = direction
                reader(field)
                position = self.navigation.position
                if self.active_fields is None or self.read_killed or not 1 <= position <= len(fields):
                    break
                position, direction = self.move_text_get(position, fields[position - 1].exit_state, len(fields))
        finally:
            screen.cursor(screen.row_count - 2, 0)
            screen.set_cursor_style(cursor_style)

    def read_fields(self, fields, save, insert_indicator, start, message):
        self.updated = False
        self.navigation.record_exit(0 if start is None else start + 1, GE_DOWN if start is None else GE_NOEXIT)
        has_listbox = any(isinstance(field, ListBox) for field in fields)
        position = self.eligible_field(fields, start or 0, 1, message)
        if self.active_fields is None or self.read_killed:
            return
        if position is None:
            if has_listbox:
                self.terminal.cursor(self.terminal.row_count - 2, 0)
            if not save:
                fields.clear()
            return
        self.navigation.position = position + 1
        screen = self.terminal

        def open_editor(field):
            if isinstance(field, ListBox):
                return ListBoxEditor(field, screen)
            if isinstance(field, Get):
                return field.open_editor(intensity=self.intensity)
            return ControlEditor(field, screen)

        if insert_indicator:
            self.paint_insert_indicator()
        editor = open_editor(fields[position])
        try:
            editor.paint(screen)
            for key, code in screen.events():
                if self.range_message:
                    self.clear_range_message()
                binding = self.key_binding(code) if self.key_binding is not None else None
                if binding is not None:
                    arguments = getattr(fields[position], "binding_arguments", ())
                    self.evaluate(binding, *arguments)
                    if self.active_fields is None or self.read_killed:
                        return
                    editor.paint(screen)
                    continue
                # Clipper READ interprets Ctrl-E and Ctrl-X as Up and Down,
                # including when KEYBOARD queued the numeric key codes.
                if code == KEY_CODES["up"]:
                    key = "up"
                elif code == KEY_CODES["down"]:
                    key = "down"
                listbox = isinstance(editor, (ListBoxEditor, ControlEditor))
                if key == "esc" and self.escape:
                    if listbox:
                        editor.assign()
                    else:
                        editor.undo()
                        editor.paint(screen)
                    break
                finish = code in FINISH_CONTROL_READ
                if listbox:
                    if key == "enter" and isinstance(editor, ControlEditor) and editor.field.kind == "PUSHBUTTON":
                        editor.activate()
                        if self.active_fields is None or self.read_killed:
                            return
                    if not finish and key not in ("tab", "backtab", "enter"):
                        editor.edit(code)
                        if self.active_fields is None or self.read_killed:
                            return
                        editor.paint(screen)
                        continue
                    self.updated = editor.assign() or self.updated
                    get = editor.field.owner
                    get.exit_state = (GE_WRITE if finish else GE_ENTER if key == "enter" else
                                      GE_UP if key == "backtab" else GE_DOWN)
                    valid = self.gui_validate(get, get.control, message, before=False, assigned=True)
                    if self.active_fields is None or self.read_killed:
                        return
                    if isinstance(editor, ListBoxEditor):
                        editor.position = get.control.selection
                    elif editor.field.browse is None:
                        editor.value = get.control.selection
                    if type(valid) is not bool:
                        raise ValueError("GET VALID must return a logical value")
                    if not valid:
                        editor.paint(screen)
                        continue
                else:
                    if not finish and key not in (*NEXT_FIELD, *PREVIOUS_FIELD, "enter"):
                        full = self.edit(editor, key)
                        if key == "insert" and insert_indicator:
                            self.paint_insert_indicator()
                        editor.paint(screen)
                        if full and self.bell:
                            screen.bell()
                        if not full or self.confirm:
                            continue
                        key = "enter"
                    valid = self.validate(editor)
                    if self.active_fields is None or self.read_killed:
                        return
                    if not valid:
                        continue
                if finish:
                    break
                step = -1 if key in PREVIOUS_FIELD else 1
                direction = GE_UP if step == -1 else GE_ENTER if key == "enter" else GE_DOWN
                self.navigation.record_exit(position + 1, direction)
                previous = self.active_get, self.read_name
                candidate = self.eligible_field(fields, position + step, step, message)
                if self.active_fields is None or self.read_killed:
                    return
                if candidate is not None:
                    position = candidate
                elif key == "enter" or self.exit_at_ends:
                    break
                else:
                    self.active_get, self.read_name = previous
                    self.navigation.bumped_top = step == -1
                    self.navigation.bumped_bottom = step == 1
                    self.navigation.last_exit = GE_DOWN if step == -1 else GE_UP
                    self.navigation.position = position + 1
                    if listbox:
                        continue
                self.navigation.position = position + 1
                editor.close(screen)
                editor = open_editor(fields[position])
                editor.paint(screen)
            else:
                raise ValueError("READ ended before Enter or Escape")
        finally:
            if self.range_message:
                self.clear_range_message()
            editor.close(screen)
            if has_listbox:
                screen.cursor(screen.row_count - 2, 0)
        if not save:
            fields.clear()

    def show_range_message(self, message):
        screen = self.terminal
        text = message[:screen.column_count - 1]
        column = min(60, screen.column_count - 1 - len(text))
        cursor = screen.row, screen.col
        screen.write(0, column, text)
        screen.cursor(*cursor)
        self.range_message = column, len(text)

    def clear_range_message(self):
        column, length = self.range_message
        screen = self.terminal
        cursor = screen.row, screen.col
        screen.write(0, column, " " * length)
        screen.cursor(*cursor)
        self.range_message = None

    def validate(self, editor):
        changed = editor.changed
        if changed:
            if not editor.assign():
                editor.position = 0
                editor.paint(self.terminal)
                return False
            self.updated = True
        editor.reset()
        editor.paint(self.terminal)
        if editor.field.valid is None:
            return True
        editor.changed = changed
        result = self.check_valid(editor.field)
        editor.reset()
        editor.changed = changed and not result
        editor.paint(self.terminal)
        return result

    def check_valid(self, field):
        if field.valid is None:
            return True
        result = self.evaluate_validation(field.valid, field)
        if type(result) is not bool:
            raise ValueError("GET VALID must return a logical value")
        return result

    def evaluate_validation(self, block, field, *arguments):
        previous = self.updated
        try:
            return self.evaluate(block, field, *arguments)
        finally:
            self.updated = previous

    def apply_get_key(self, field, code):
        screen = self.terminal
        if code in GET_KEY_EXITS:
            field.exit_state = GET_KEY_EXITS[code]
        elif code == KEY_CODES["esc"] and self.escape:
            field.send("UNDO", (), screen)
            field.exit_state = GE_ESCAPE
        elif code == KEY_CODES["insert"]:
            self.insert = not self.insert
            self.paint_insert_indicator()
        elif code in GET_KEY_METHODS:
            field.send(GET_KEY_METHODS[code], (), screen)
        elif 32 <= code <= 255 and field.editor is not None:
            char = bytes((code,)).decode("cp437")
            if field.numeric and char in ".,":
                field.send("TODECPOS", (), screen)
                return
            field.send("INSERT" if self.insert else "OVERSTRIKE", (char,), screen)
            if field.type_out:
                if self.bell:
                    screen.bell()
                if not self.confirm:
                    field.exit_state = GE_ENTER

    def do_get_set_key(self, block, field):
        editor = field.editor
        if editor is not None and editor.changed:
            editor.assign()
            self.updated = True
        previous = self.updated
        try:
            result = self.evaluate(block, self.read_procedure, self.read_line, self.read_name)
            self.paint_insert_indicator()
            if editor is not None and field.editor is editor:
                editor.buffer = field.display_value()
                editor.paint(self.terminal)
        finally:
            self.updated = previous
        if self.read_killed:
            field.exit_state = GE_ESCAPE
        return result if type(result) is bool else True

    def pre_validate_get(self, field, message):
        result = True
        if field.when is not None:
            result = self.evaluate_validation(field.when, field.owner or field, message)
            field.send("DISPLAY", (), self.terminal)
            self.paint_insert_indicator()
        if self.read_killed:
            field.exit_state = GE_ESCAPE
            return False
        if type(result) is bool:
            field.exit_state = GE_NOEXIT if result else GE_WHEN
        return result

    def post_validate_get(self, field, message):
        if field.exit_state == GE_ESCAPE:
            return True
        screen, editor = self.terminal, field.editor
        if editor is not None:
            changed = editor.changed
            if changed and not editor.assign():
                editor.position = 0
                editor.paint(screen)
                if field.date and self.scoreboard:
                    self.show_range_message("Invalid date")
                    try:
                        screen.peek_event(wait=True)
                    finally:
                        self.clear_range_message()
                    self.paint_insert_indicator()
                return False
            if changed:
                self.updated = True
            editor.reset()
            editor.changed = changed
            editor.paint(screen)
        else:
            field.send("DISPLAY", (), screen)
        if field.valid is None:
            return True
        if editor is not None:
            screen.cursor(field.row, field.col + len(editor.buffer))
        result = self.evaluate_validation(field.valid, field.owner or field, message)
        if editor is not None and field.editor is editor:
            changed = editor.changed
            editor.reset()
            editor.changed = changed
            editor.paint(screen)
            if changed:
                self.updated = True
        screen.cursor(field.row, field.col)
        self.paint_insert_indicator()
        if self.read_killed:
            field.exit_state = GE_ESCAPE
            return True
        return result
