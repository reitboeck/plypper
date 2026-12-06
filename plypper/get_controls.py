"""Text-mode controls hosted by READ."""

from dataclasses import dataclass

from .browse import TBrowse
from .numeric import NUMERIC_TYPES
from .terminal import KEY_CODES, color_attribute


@dataclass(frozen=True)
class RadioButton:
    row: int
    col: int
    caption: str
    value: object = None


BROWSE_KEYS = {KEY_CODES[key]: key.upper() for key in (
    "up", "down", "left", "right", "home", "end", "pageup", "pagedown",
)}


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
        if name == "SELECT" and args:
            self.selection = self.select_position(args[0])
        if name in ("SELECT", "DISPLAY"):
            if self.kind == "LISTBOX":
                self.field.scroll_to(self.selection)
            self.field.paint(screen, self.selection, focused=self.focused)
            return self
        if args:
            self.set(name, args[0])
        return self.get(name)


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
            self.buttons = [item if isinstance(item, RadioButton) else RadioButton(*item) for item in data]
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
                screen.write(button.row, button.col + 3, " " + button.caption.replace("&", "", 1), tint)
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
                    if button.caption.partition("&")[2][:1].casefold() == character:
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
            if field.state is not None:
                field.evaluate(field.state)

    def assign(self):
        value = self.value
        if self.field.kind == "PUSHBUTTON":
            value = False
        elif self.field.buttons:
            value = value + 1 if type(self.original) in NUMERIC_TYPES else self.field.buttons[value].value
        self.field.cell.value = value
        return value != self.original
