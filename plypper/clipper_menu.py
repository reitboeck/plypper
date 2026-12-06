"""Text-mode CA-Clipper menu objects and modal input."""

from dataclasses import dataclass, field

from .clipper_mouse import LEFT_CLICK, MOUSE_SELECTION_KEYS
from .get_controls import CAPTION_SHORTCUTS, RECTANGLE_BORDERS, caption_shortcut
from .numeric import NUMERIC_TYPES
from .terminal import KEY_CODES, color_attribute, color_text

DEFAULT_COLORS = "N/W,W/N,W+/W,W+/N,N+/W,W/N"
DEFAULT_BORDER = "┌─┐│┘─└│├─┤"
SEPARATOR = "─"
HTSEPARATOR = -4098
MOUSE_MOVE, LEFT_RELEASE = 1001, 1003


def label(caption):
    return caption.replace("&", "", 1)


@dataclass(eq=False)
class MenuItem:
    caption: str
    data: object
    shortcut: int = 0
    message: str = ""
    id: int = 0
    enabled: bool = True
    checked: bool = False
    style: str = "√\x10"
    cargo: object = None

    @property
    def is_popup(self):
        return isinstance(self.data, ClipperMenu) and not self.data.bar

    @property
    def selectable(self):
        return self.enabled and self.caption != SEPARATOR

    def send(self, name, args, screen):
        if name == "CLASSNAME":
            return "MENUITEM"
        if name == "ISPOPUP":
            return self.is_popup
        return self.get(name)

    def get(self, name):
        return getattr(self, ITEM_PROPERTIES[name])

    def set(self, name, value):
        setattr(self, ITEM_PROPERTIES[name], value)


ITEM_PROPERTIES = {name.upper(): name for name in (
    "caption", "data", "shortcut", "message", "id", "enabled", "checked", "style", "cargo",
)}


@dataclass(eq=False)
class ClipperMenu:
    top: int | None
    left: int | None
    bottom: int | None
    right: int | None
    bar: bool = False
    items: list = field(default_factory=list)
    colors: str = DEFAULT_COLORS
    border: str = DEFAULT_BORDER
    cargo: object = None
    current: int = 0
    width: int = 0
    saved: tuple | None = None

    def get(self, name):
        if name == "ITEMCOUNT":
            return len(self.items)
        if name == "CURRENT":
            return self.current
        if name == "WIDTH":
            return self.width if self.saved else self.content_width()
        if name == "ISOPEN":
            return self.saved is not None
        return getattr(self, MENU_PROPERTIES[name])

    def set(self, name, value):
        setattr(self, MENU_PROPERTIES[name], value)

    def item(self, position):
        if type(position) in NUMERIC_TYPES and 1 <= int(position) <= len(self.items):
            return self.items[int(position) - 1]
        return None

    def select(self, position):
        item = self.item(position)
        if position == 0 or item is not None and item.selectable:
            self.current = int(position)
        return self

    def selectable(self, positions):
        return next((position for position in positions if self.items[position - 1].selectable), 0)

    def accel(self, code):
        if self.bar:
            letter = CAPTION_SHORTCUTS.get(code)
        else:
            letter = bytes((code,)).decode("cp437").casefold() if 32 <= code <= 255 else None
        return next((i for i, item in enumerate(self.items, 1) if caption_shortcut(item.caption) == letter), 0)

    def shortcut(self, code):
        return next((i for i, item in enumerate(self.items, 1) if code and item.shortcut == code), 0)

    def content_width(self):
        return max((len(label(item.caption)) + 2 for item in self.items), default=0)

    def bar_items(self):
        col = self.left
        for position, item in enumerate(self.items, 1):
            width = len(label(item.caption)) + 2
            yield position, item, col, width
            col += width

    def hit_test(self, row, col):
        if self.bar:
            if row == self.top and self.left <= col <= self.right:
                return next((i for i, _, start, width in self.bar_items() if start <= col < start + width), 0)
            return 0
        if None in (self.top, self.left, self.bottom, self.right):
            return 0
        if not (self.top <= row <= self.bottom and self.left <= col <= self.right):
            return 0
        if self.border:
            on_row = -1 if row == self.top else 1 if row == self.bottom else 0
            on_col = -1 if col == self.left else 1 if col == self.right else 0
            if on_row or on_col:
                return RECTANGLE_BORDERS[on_row, on_col]
        position = row - self.top + int(not self.border)
        item = self.item(position)
        if item is None:
            return 0
        return HTSEPARATOR if item.caption == SEPARATOR else position

    def paint_item(self, screen, row, col, position, item, width, colors, *, limit):
        active = position == self.current
        body = colors[int(active)] if item.enabled else colors[4]
        prefix = item.style[0] if not self.bar and item.checked else " "
        suffix = item.style[1] if not self.bar and item.is_popup else " "
        text = prefix + label(item.caption)[:width - 2].ljust(width - 2) + suffix
        screen.write(row, col, text[:limit - col], body)
        marker = item.caption.find("&")
        if item.enabled and 0 <= marker < len(item.caption) - 1 and marker + 1 < min(width - 1, limit - col):
            screen.write(row, col + marker + 1, item.caption[marker + 1], colors[2 + int(active)])

    def display(self, screen):
        cursor = screen.row, screen.col
        colors = tuple(map(color_attribute, self.colors.split(",")))
        if self.bar:
            right = min(self.right + 1, screen.column_count)
            if 0 <= self.top < screen.row_count and 0 <= self.left < right:
                screen.write(self.top, self.left, " " * (right - self.left), colors[0])
                for i, item, col, width in self.bar_items():
                    if col >= right:
                        break
                    self.paint_item(screen, self.top, col, i, item, width, colors, limit=right)
                    if item.is_popup and not item.data.saved:
                        item.data.top = self.top + 1
                        item.data.left = col
        elif self.saved is not None:
            self.display_popup(screen, colors)
        screen.cursor(*cursor)
        return self

    def display_popup(self, screen, colors):
        top, left, bottom, right = self.top, self.left, self.bottom, self.right
        framed = bool(self.border)
        if framed:
            box = self.border
            screen.write(top, left, box[0] + box[1] * self.width + box[2], colors[5])
            screen.write(bottom, left, box[6] + box[5] * self.width + box[4], colors[5])
            for row in range(top + 1, bottom):
                screen.write(row, left, box[7], colors[5])
                screen.write(row, right, box[3], colors[5])
        col = left + int(framed)
        for i, item in enumerate(self.items, 1):
            row = top + i - int(not framed)
            if row > bottom - int(framed):
                break
            if item.caption == SEPARATOR:
                text = self.border[8] + self.border[9] * self.width + self.border[10] if framed else SEPARATOR * self.width
                screen.write(row, left, text, colors[5])
            else:
                self.paint_item(screen, row, col, i, item, self.width, colors, limit=col + self.width)

    def open(self, screen):
        if self.bar or self.saved is not None:
            return self
        frame = 2 if self.border else 0
        height = max(1, min(len(self.items) + frame, screen.row_count))
        width = min(max(2, self.content_width()) + frame, screen.column_count)
        self.top = max(0, min(self.top or 0, screen.row_count - height))
        self.left = max(0, min(self.left or 0, screen.column_count - width))
        self.bottom = self.top + height - 1
        self.right = self.left + width - 1
        self.width = width - frame
        bounds = self.top, self.left, self.bottom, self.right
        self.saved = bounds, screen.save(*bounds)
        return self.display(screen)

    def close(self, screen):
        if self.saved is not None:
            bounds, snapshot = self.saved
            self.saved = None
            cursor = screen.row, screen.col
            screen.restore_screen(*bounds, snapshot)
            screen.cursor(*cursor)
            self.select(0)
        return self

    def send(self, name, args, screen):
        position = args[0] if args else None
        if name == "CLASSNAME":
            return "TOPBARMENU" if self.bar else "POPUPMENU"
        if name == "ADDITEM":
            if isinstance(position, MenuItem):
                self.items.append(position)
            return self
        if name in ("DELITEM", "INSITEM", "SETITEM"):
            self.change_item(name, position, args)
            return self
        if name == "GETITEM":
            return self.item(position)
        if name == "GETFIRST":
            return self.selectable(range(1, len(self.items) + 1))
        if name == "GETLAST":
            return self.selectable(range(len(self.items), 0, -1))
        if name == "GETNEXT":
            return self.selectable(range(self.current + 1, len(self.items) + 1))
        if name == "GETPREV":
            return self.selectable(range(self.current - 1, 0, -1))
        if name == "GETACCEL":
            return self.accel(int(position)) if type(position) in NUMERIC_TYPES else 0
        if name == "GETSHORTCT":
            return self.shortcut(position)
        if name == "SELECT":
            return self.select(position)
        if name == "HITTEST" and len(args) == 2:
            return self.hit_test(*args)
        if name == "DISPLAY":
            return self.display(screen)
        if name == "OPEN":
            return self.open(screen)
        if name == "CLOSE":
            return self.close(screen)
        return self.get(name)

    def change_item(self, name, position, args):
        if type(position) not in NUMERIC_TYPES:
            return
        i = int(position) - 1
        if name == "DELITEM" and 0 <= i < len(self.items):
            del self.items[i]
            if self.current > len(self.items):
                self.select(0)
        elif len(args) > 1 and isinstance(args[1], MenuItem):
            if name == "INSITEM" and 0 <= i <= len(self.items):
                self.items.insert(i, args[1])
            elif name == "SETITEM" and 0 <= i < len(self.items):
                self.items[i] = args[1]


MENU_PROPERTIES = {"ROW": "top", "TOP": "top", "LEFT": "left", "BOTTOM": "bottom", "RIGHT": "right",
                   "COLORSPEC": "colors", "CARGO": "cargo", "BORDER": "border"}


def top_bar(row=None, left=None, right=None, *_):
    if all(type(value) in NUMERIC_TYPES for value in (row, left, right)):
        return ClipperMenu(int(row), int(left), None, int(right), bar=True)
    return None


def popup(top=None, left=None, bottom=None, right=None, *_):
    bounds = [int(value) if type(value) in NUMERIC_TYPES else None for value in (top, left, bottom, right)]
    return ClipperMenu(*bounds)


def menu_item(vm, caption=None, data=None, shortcut=None, message=None, id=None, *_):
    if not isinstance(caption, str):
        return None
    separator = caption == SEPARATOR
    if not separator and vm.valtype(data) != "B" and not (isinstance(data, ClipperMenu) and not data.bar):
        data = None
    return MenuItem(caption, None if separator else data, int(shortcut) if type(shortcut) in NUMERIC_TYPES else 0,
                    message if isinstance(message, str) else "", int(id) if type(id) in NUMERIC_TYPES else 0,
                    enabled=not separator)


def find_shortcut(menu, code, ancestors=(), *, from_current=False):
    if menu in ancestors:
        return None
    if not from_current:
        item = menu.item(menu.shortcut(code))
        if item is not None:
            return (menu, item) if item.selectable and not item.is_popup else None
    start = max(menu.current - 1, 0) if from_current else 0
    for item in menu.items[start:] + menu.items[:start]:
        if item.selectable and item.is_popup:
            result = find_shortcut(item.data, code, (*ancestors, menu))
            if result is not None:
                return result
    return None


def run_shortcut(vm, menu=None, code=None, *, quick=False):
    if not isinstance(menu, ClipperMenu):
        return None
    from_current = menu.bar and not quick
    if from_current and (item := menu.item(menu.shortcut(code))) is not None:
        # CA-Clipper sends ISPOPUP to the result of reading ENABLED on this route.
        if item.enabled:
            vm.signal_error("ISPOPUP", 1004, [item.enabled], description="No exported method", gencode=13)
        return None
    result = find_shortcut(menu, code, from_current=from_current)
    if result is None:
        return None
    parent, item = result
    parent.select(parent.items.index(item) + 1)
    vm.eval(item.data, item)
    return item.id


def menu_modal(vm, menu=None, position=None, msg_row=None, msg_left=None, msg_right=None, msg_color=None, *_):
    if not isinstance(menu, ClipperMenu):
        return 0
    previous = vm.menu_session
    session = MenuSession(vm, menu, msg_row, msg_left, msg_right, msg_color)
    vm.menu_session = session
    try:
        return session.run(position)
    finally:
        vm.menu_session = previous


def message_area(screen, row, left, right, color):
    if all(type(value) in NUMERIC_TYPES for value in (row, left, right)):
        row, left, right = int(row), int(left), int(right)
        if 0 <= row < screen.row_count and 0 <= left <= right < screen.column_count:
            attr = color_attribute(color) if isinstance(color, str) else screen.standard
            return row, left, right - left + 1, attr
    return None


def show_msg(vm, options=None, enabled=None, *_):
    if not isinstance(options, list) or len(options) < 5:
        return vm.signal_error("array access", 1132, [options], description="Bound error", gencode=2)
    if enabled is True and not isinstance(options[4], str):
        options[4] = color_text(vm.terminal.colors[0])
    if vm.menu_session is not None:
        area = message_area(vm.terminal, *options[1:5])
        menu = vm.menu_session.current
        item = menu.item(menu.current) if enabled is True and options[0] is True else None
        vm.menu_session.paint_message(area, item)
    elif enabled is True and options[0] is True:
        return vm.signal_error("CURRENT", 1004, [None], description="No exported method", gencode=13)
    return True


class MenuSession:
    def __init__(self, vm, menu, row, left, right, color):
        self.vm = vm
        self.screen = vm.terminal
        self.stack = [menu]
        self.message = message_area(self.screen, row, left, right, color)
        self.message_background = self.screen.standard
        self.left_down = False

    @property
    def current(self):
        return self.stack[-1]

    def show_message(self, item=None):
        self.paint_message(self.message, item)

    def paint_message(self, area, item):
        if area is not None:
            row, left, width, attr = area
            text = item.message[:width] if item is not None else ""
            padding = width - len(text)
            self.screen.write(row, left, " " * (padding // 2) + text + " " * ((padding + 1) // 2),
                              attr if text else self.message_background)

    def push(self, menu, item):
        child = item.data
        if child in self.stack:
            return
        if not menu.bar:
            child.top = menu.top + menu.current - int(not menu.border)
            child.left = menu.right
        child.select(child.selectable(range(1, len(child.items) + 1)))
        self.stack.append(child)
        child.open(self.screen)

    def pop_to(self, depth):
        while len(self.stack) > depth:
            self.stack.pop().close(self.screen)

    def choose(self):
        menu = self.current
        item = menu.item(menu.current)
        if item is None or not item.selectable:
            return 0
        if item.is_popup:
            self.push(menu, item)
            return 0
        self.show_message()
        if self.vm.valtype(item.data) == "B":
            self.vm.eval(item.data, item)
        if len(self.stack) > 1:
            self.pop_to(len(self.stack) - 1)
        elif menu.bar:
            menu.select(0).display(self.screen)
        return item.id

    def select_pointer(self, code):
        row, col = self.vm.clipper_mouse.read_position()
        for depth in range(len(self.stack), 0, -1):
            menu = self.stack[depth - 1]
            hit = menu.hit_test(row, col)
            if hit:
                break
        else:
            if code == LEFT_CLICK and len(self.stack) > 1:
                self.pop_to(len(self.stack) - 1)
            return 0
        item = menu.item(hit)
        if code == LEFT_RELEASE:
            if menu is self.current and hit == menu.current and item is not None and not item.is_popup:
                return self.choose()
            return 0
        if item is not None and item.selectable:
            if hit != menu.current or menu is self.current and code != MOUSE_MOVE:
                self.pop_to(depth)
                menu.select(hit).display(self.screen)
                if item.is_popup:
                    self.push(menu, item)
        return 0

    def move(self, previous, vertical):
        open_child = len(self.stack) > 1 and not vertical
        if open_child:
            self.pop_to(len(self.stack) - 1)
        menu = self.current
        if menu.bar == vertical:
            if not previous and vertical:
                item = menu.item(menu.current)
                if item is not None and item.is_popup:
                    self.push(menu, item)
            return
        count = len(menu.items)
        if previous:
            positions = (*range(menu.current - 1, 0, -1), *range(count, max(0, menu.current - 1), -1))
        else:
            positions = (*range(menu.current + 1, count + 1), *range(1, menu.current + 1))
        menu.select(menu.selectable(positions)).display(self.screen)
        item = menu.item(menu.current)
        if open_child and item is not None and item.is_popup:
            self.push(menu, item)

    def apply_key(self, code):
        menu = self.current
        root = self.stack[0]
        if code == KEY_CODES["esc"]:
            if len(self.stack) == 1:
                return -1
            self.pop_to(len(self.stack) - 1)
        elif code == KEY_CODES["enter"]:
            return self.choose()
        elif code in (KEY_CODES["left"], KEY_CODES["right"], KEY_CODES["up"], KEY_CODES["down"]):
            self.move(code in (KEY_CODES["left"], KEY_CODES["up"]), code in (KEY_CODES["up"], KEY_CODES["down"]))
        elif code in MOUSE_SELECTION_KEYS or code == LEFT_RELEASE or code == MOUSE_MOVE and self.left_down:
            self.left_down = code != LEFT_RELEASE
            return self.select_pointer(code)
        else:
            position = menu.accel(code)
            item = menu.item(position)
            if item is not None:
                if item.selectable:
                    menu.select(position).display(self.screen)
                    return self.choose()
            else:
                result = run_shortcut(self.vm, root, code)
                if result is not None:
                    return result
                position = root.accel(code)
                item = root.item(position)
                if item is not None and item.selectable:
                    self.pop_to(1)
                    root.select(position).display(self.screen)
                    return self.choose()
        return 0

    def initial_selection(self, root, position):
        if type(position) in NUMERIC_TYPES and position > 0:
            return int(position), None
        while root.items:
            code = self.vm.inkey(0, 130)
            if code in MOUSE_SELECTION_KEYS:
                position = root.hit_test(*self.vm.clipper_mouse.read_position())
                if position > 0:
                    return position, None
            else:
                position = root.accel(code)
                if position:
                    return position, None
                shortcut = run_shortcut(self.vm, root, code)
                return (0, shortcut) if shortcut is not None else (1, None)
        return 0, None

    def run(self, position):
        root = self.stack[0]
        screen = self.screen
        cursor = screen.row, screen.col
        style = screen.set_cursor_style(0)
        self.left_down = self.vm.clipper_mouse.button_down(1)
        keep_open = False
        try:
            root.select(position if type(position) in NUMERIC_TYPES else 0)
            if root.bar:
                root.display(screen)
            else:
                root.open(screen)
            position, shortcut = self.initial_selection(root, position)
            if shortcut is not None:
                return shortcut
            item = root.item(position)
            if item is None or not item.selectable:
                return 0
            root.select(position).display(screen)
            self.show_message(item)
            while True:
                code = self.vm.inkey(0)
                block = self.vm.set_key(code)
                if block is not None:
                    self.vm.eval(block, self.vm.current_routine, self.vm.input_site[1], "")
                    continue
                result = self.apply_key(code)
                if result:
                    keep_open = result != -1
                    return result
                self.show_message(self.current.item(self.current.current))
        finally:
            self.pop_to(1)
            if not root.bar and not keep_open:
                root.close(screen)
            self.show_message()
            screen.cursor(*cursor)
            screen.set_cursor_style(style)
