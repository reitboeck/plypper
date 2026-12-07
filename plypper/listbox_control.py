"""Standalone text-mode ListBox objects."""

from decimal import Decimal

from .clipper_bitmap import bitmap_resource
from .clipper_video import CELL_WIDTH, VGA_CELL_HEIGHT
from .clipper_mouse import HTCAPTION, HTCLIENT, HTNOWHERE, LEFT_RELEASE, MOUSE_MOVE_AND_LEFT_RELEASE
from .get_controls import ControlHandle, RECTANGLE_BORDERS
from .listbox import ListBox, listbox_colors
from .numeric import FormattedNumber, NUMERIC_TYPES
from .scrollbar import (HTSCROLLBLOCKDEC, HTSCROLLBLOCKINC, HTSCROLLTHUMBDRAG, HTSCROLLUNITDEC, HTSCROLLUNITINC,
                        SCROLL_VERTICAL, ScrollBar)
from .terminal import KEY_CODES, color_attribute, color_text


HTDROPBUTTON = -4097
LISTBOX_PROPERTIES = {
    "TOP": "top", "LEFT": "left", "BOTTOM": "bottom", "RIGHT": "right", "CAPTION": "caption",
    "CAPROW": "cap_row", "CAPCOL": "cap_col", "CARGO": "cargo", "COLORSPEC": "colors", "BITMAP": "bitmap",
    "COLDBOX": "cold_box", "HOTBOX": "hot_box", "FBLOCK": "focus", "SBLOCK": "state",
}


class ListBoxControl(ControlHandle):
    kind = "LISTBOX"

    def __init__(self, vm, top, left, bottom, right, drop_down):
        self.vm = vm
        self.top, self.left, self.bottom, self.right = top, left, bottom, right
        self.cap_row, self.cap_col = top, left
        self.drop_down = drop_down
        self.items = []
        self.current = self.top_item = 0
        self.buffer = self.cargo = self.focus = self.state = None
        self.focused = False
        self.caption = self.message = ""
        self.bitmap = "dropbox.bmu"
        self.saved = None
        self.scroll_bar = None
        self.cold_box = "┌─┐│┘─└│"
        self.hot_box = "╔═╗║╝═╚║"
        screen = vm.terminal
        self.colors = ",".join(map(color_text, (*listbox_colors(screen, None), screen.standard)))

    @property
    def is_open(self):
        return not self.drop_down or self.saved is not None

    @property
    def frame(self):
        return self.hot_box if self.focused else self.cold_box

    @property
    def list_top(self):
        return self.top + int(self.drop_down)

    @property
    def height(self):
        return max(0, self.bottom - self.list_top + 1 - 2 * bool(self.frame))

    def get(self, name):
        if name in LISTBOX_PROPERTIES:
            return getattr(self, LISTBOX_PROPERTIES[name])
        if name == "BUFFER":
            return self.buffer
        if name == "VALUE":
            return self.current
        if name == "TOPITEM":
            return self.top_item
        if name == "ITEMCOUNT":
            return len(self.items)
        if name == "TYPEOUT":
            return not self.items
        if name == "DROPDOWN":
            return self.drop_down
        if name == "ISOPEN":
            return self.is_open
        if name == "VSCROLL":
            return self.scroll_bar
        return super().get(name)

    def set(self, name, value):
        if name == "MESSAGE":
            super().set(name, value)
            return
        if name == "VSCROLL":
            if value is None or isinstance(value, ScrollBar) and value.orient == SCROLL_VERTICAL:
                self.scroll_bar = value
            return
        if name == "TOPITEM":
            self.vm.signal_error("array access", 1068, [None, value])
            return
        attribute = LISTBOX_PROPERTIES[name]
        if name in ("TOP", "LEFT", "BOTTOM", "RIGHT", "CAPROW", "CAPCOL"):
            if type(value) not in NUMERIC_TYPES:
                return
            value = int(value)
        elif name in ("COLDBOX", "HOTBOX"):
            if not isinstance(value, str) or len(value) not in (0, 8, 9):
                return
        elif name == "COLORSPEC":
            if not isinstance(value, str) or len(value.split(",")) != 8:
                return
        elif name == "CAPTION" and not isinstance(value, str):
            return
        elif name == "BITMAP":
            if not self.drop_down or value is None:
                return
            if not isinstance(value, str):
                self.vm.signal_error("", 1001, [value], subsystem=self.kind)
                return
        setattr(self, attribute, value)

    def item(self, position):
        if type(position) in NUMERIC_TYPES and 1 <= int(position) <= len(self.items):
            return self.items[int(position) - 1]
        return None

    @staticmethod
    def data(item):
        return item[0] if item[1] is None else item[1]

    def send(self, name, args, screen):
        argument = args[0] if args else None
        if name == "DISPLAY":
            self.display(screen)
        elif name == "SELECT":
            return self.select(argument, screen)
        elif name == "OPEN":
            self.open(screen)
        elif name == "CLOSE":
            self.close(screen)
        elif name in ("NEXTITEM", "PREVITEM"):
            self.step(1 if name == "NEXTITEM" else -1, screen)
        elif name in ("SETFOCUS", "KILLFOCUS"):
            self.set_focus(name == "SETFOCUS", screen)
        elif name in ("FINDDATA", "FINDTEXT"):
            return self.find(*args[:4], data=name == "FINDDATA")
        elif name in ("GETITEM", "GETTEXT", "GETDATA"):
            item = self.item(argument)
            if item is None or name == "GETITEM":
                return item
            return item[0] if name == "GETTEXT" else item[1]
        elif name in ("ADDITEM", "INSITEM", "DELITEM", "SETITEM", "SETDATA", "SETTEXT"):
            self.change_item(name, args)
        elif name == "SCROLL":
            self.scroll(argument, screen)
        else:
            return super().send(name, args, screen)
        return self

    def change_item(self, name, args):
        position = len(self.items) + 1 if name == "ADDITEM" else args[0] if args else None
        if type(position) not in NUMERIC_TYPES:
            return
        position = int(position)
        if name in ("ADDITEM", "INSITEM"):
            text, data, *_ = [*(args if name == "ADDITEM" else args[1:]), None, None]
            if isinstance(text, str) and 1 <= position <= len(self.items) + 1:
                self.items.insert(position - 1, [text, data])
                self.top_item = self.top_item or 1
            return
        item = self.item(position)
        if item is None:
            return
        value = args[1] if len(args) > 1 else None
        if name == "DELITEM":
            del self.items[position - 1]
            if self.current > len(self.items):
                self.current = len(self.items)
                if self.items:
                    self.buffer = self.data(self.items[-1]) if isinstance(self.buffer, str) else self.current
                else:
                    self.top_item = 0
                    self.buffer = None
        elif name == "SETITEM" and isinstance(value, list) and len(value) == 2 and isinstance(value[0], str):
            self.items[position - 1] = value
        elif name == "SETTEXT" and isinstance(value, str):
            item[0] = value
        # The DOS SETDATA method leaves the pair as supplied by ADDITEM or SETITEM.

    def find(self, key=None, start=None, case_sensitive=None, exact=None, *, data):
        if type(start) not in NUMERIC_TYPES or not 1 <= int(start) <= len(self.items):
            start = 1
        exact = exact if type(exact) is bool else self.vm.exact
        for offset in range(len(self.items)):
            position = (int(start) - 1 + offset) % len(self.items)
            item = self.items[position]
            candidate = self.data(item) if data else item[0]
            if isinstance(candidate, str) and isinstance(key, str):
                left, right = (candidate, key) if case_sensitive is True else (candidate.casefold(), key.casefold())
                matched = left.rstrip(" ") == right.rstrip(" ") if exact else left.startswith(right)
            else:
                matched = self.vm.apply_binary("COMPARE", candidate, key)
            if matched:
                return position + 1
        return 0

    def select(self, value, screen):
        character = isinstance(value, str)
        if character:
            position = self.find(value, 1, True, True, data=True)
            if position == 0:
                return self.vm.signal_error("array access", 1132, [self.items, position], description="Bound error", gencode=2)
        elif type(value) in NUMERIC_TYPES:
            position = int(value)
        else:
            return self.current
        item = self.item(position)
        if item is None or (position == self.current and not character):
            return self.current
        self.current = position
        if isinstance(self.buffer, str) or (self.buffer is None and character):
            self.buffer = self.data(item)
        else:
            self.buffer = position
        first = max(1, min(self.top_item, position), position - self.height + 1)
        self.set_first_visible(first, screen)
        self.display(screen)
        self.evaluate(self.state)
        return self.current

    def step(self, direction, screen):
        if self.focused and self.item(self.current + direction) is not None:
            self.select(self.current + direction, screen)
            self.evaluate(self.state)

    @property
    def list_page(self):
        return max(0, self.bottom - self.list_top - 1)

    def set_scroll_current(self, position):
        bar = self.scroll_bar
        scrollable = len(self.items) - self.list_page
        current = position
        if scrollable > 0:
            current += Decimal((self.list_page - bar.bar_length) * (position - 1)) / scrollable
        bar.set("CURRENT", FormattedNumber(current, self.vm.decimal_places))

    def set_first_visible(self, position, screen):
        if position == self.top_item:
            return
        self.top_item = position
        if self.scroll_bar is not None:
            self.set_scroll_current(position)
            self.scroll_bar.update(screen, paint=self.is_open)

    def scroll(self, action, screen):
        if self.scroll_bar is None:
            return self.vm.signal_error("BARLENGTH", 1004, [None], description="No exported method", gencode=13)
        if action == HTSCROLLTHUMBDRAG:
            self.drag_thumb(screen)
            return
        page = self.list_page
        shift = {HTSCROLLUNITDEC: -1, HTSCROLLUNITINC: 1, HTSCROLLBLOCKDEC: -page, HTSCROLLBLOCKINC: page}.get(action)
        if shift is not None and self.items:
            limit = max(1, len(self.items) - page + 1)
            self.set_first_visible(min(limit, max(1, self.top_item + shift)), screen)
            self.display(screen)

    def drag_thumb(self, screen):
        bar = self.scroll_bar
        mouse = self.vm.clipper_mouse
        if not self.is_open or not self.items or not mouse.buttons & 1:
            return

        previous_row = mouse.position[0]
        page = bar.bar_length
        scrollable = len(self.items) - self.list_page
        while self.vm.inkey(0, MOUSE_MOVE_AND_LEFT_RELEASE) != LEFT_RELEASE:
            if page < 2 or scrollable <= 0:
                continue
            row = min(max(mouse.position[0], bar.start + 1), bar.end - 1)
            if row == previous_row:
                continue
            offset = bar.thumb_pos - 1 + row - previous_row
            previous_row = row
            # The drag scale reserves a page and both arrow rows in the configured total.
            target = 1 + Decimal(offset) * (bar.total - page - 2) / (page - 1)
            target = max(1, min(bar.total, target))
            # The DOS list advances by as many whole lines as fit between current and target.
            position = min(scrollable + 1, max(1, self.top_item + int(target - bar.current)))
            if position != self.top_item:
                self.top_item = position
                self.set_scroll_current(position)
                bar.position_thumb()
                self.display(screen)

    def evaluate(self, block):
        if self.vm.valtype(block) == "B":
            self.vm.eval(block)

    def set_focus(self, focused, screen):
        if focused == self.focused:
            return
        self.focused = focused
        if focused:
            self.display(screen)
        self.evaluate(self.focus)
        if not focused:
            self.display(screen)

    def display(self, screen):
        cursor = screen.row, screen.col
        colors = tuple(map(color_attribute, self.colors.split(",")))
        try:
            if self.drop_down:
                item = self.item(self.current)
                text = item[0] if item is not None else ""
                width = max(0, self.right - self.left)
                header_color = colors[3 if self.focused and not self.is_open else 1]
                surface = self.vm.clipper_video.surface
                if surface is not None:
                    self.display_vga_dropdown(surface.driver, text[:width], header_color, colors[4])
                else:
                    ListBox.write(screen, self.top, self.left, text[:width].ljust(width), header_color)
                    ListBox.write(screen, self.top, self.right, "\x1f", colors[7])
            if self.is_open:
                self.display_items(screen, colors)
                if self.scroll_bar is not None:
                    self.scroll_bar.display(screen)
            before, _, after = self.caption.partition("&")
            left = self.cap_col - 1
            ListBox.write(screen, self.cap_row, left, before + after, colors[5])
            if after:
                ListBox.write(screen, self.cap_row, left + len(before), after[0], colors[6])
        finally:
            screen.cursor(*cursor)

    def display_vga_dropdown(self, raster, text, color, border):
        x, y = self.left * CELL_WIDTH, self.top * VGA_CELL_HEIGHT
        right = self.right * CELL_WIDTH
        edge = border & 15
        raster.fill(x - 2, y - 1, right - x + 3, 1, edge)
        raster.fill(x - 2, y + VGA_CELL_HEIGHT, right - x + 3, 1, edge)
        highlighted = self.focused and not self.is_open
        if not highlighted:
            raster.fill(x - 3, y, 1, VGA_CELL_HEIGHT, 15)
            raster.fill(right + 1, y, 1, VGA_CELL_HEIGHT, 15)
        raster.fill(x - 2, y, 1, VGA_CELL_HEIGHT, edge)
        raster.fill(right, y, 1, VGA_CELL_HEIGHT, edge)
        raster.fill(x - 1, y, right - x + 1, VGA_CELL_HEIGHT, (color >> 4) & 7)
        if not highlighted:
            raster.fill(right - 1, y, 1, VGA_CELL_HEIGHT, 15)
        raster.text(x - 1, y, text, color & 15)
        bitmap = bitmap_resource(self.vm.program_path, self.bitmap)
        if bitmap is not None:
            raster.bitmap(right + 3, y, bitmap)

    def display_items(self, screen, colors):
        frame = self.frame
        border = int(bool(frame))
        if frame:
            screen.box_rectangle(self.list_top, self.left, self.bottom, self.right,
                                 frame[:8], frame[8:9] or None, colors[4])
        width = max(0, self.right - self.left + 1 - 2 * border)
        for offset in range(self.height):
            position = self.top_item + offset
            item = self.item(position)
            text = item[0] if item is not None else ""
            palette = 2 * self.focused + (position == self.current and item is not None)
            ListBox.write(screen, self.list_top + border + offset, self.left + border,
                          text[:width].ljust(width), colors[palette])

    def open(self, screen):
        if self.is_open:
            return
        bounds = (max(0, self.list_top), max(0, self.left),
                  min(self.bottom, screen.row_count - 1), min(self.right, screen.column_count - 1))
        if bounds[0] <= bounds[2] and bounds[1] <= bounds[3]:
            video = self.vm.clipper_video
            self.saved = bounds, screen.save(*bounds), video.capture(*bounds) if video.surface is not None else None
            self.display(screen)

    def close(self, screen):
        if self.saved is not None:
            bounds, contents, image = self.saved
            self.saved = None
            cursor = screen.row, screen.col
            screen.restore_screen(*bounds, contents)
            video = self.vm.clipper_video
            if image is not None and video.surface is not None:
                video.restore(*bounds, image)
            screen.cursor(*cursor)

    def hit_test(self, row, col):
        width = len(self.caption.replace("&", "", 1))
        if row == self.cap_row and self.cap_col <= col < self.cap_col + width:
            return HTCAPTION
        if not (self.top <= row <= self.bottom and self.left <= col <= self.right):
            return HTNOWHERE
        if not self.is_open:
            if row == self.top:
                return HTDROPBUTTON if col == self.right else HTCLIENT
            return HTNOWHERE
        if self.scroll_bar is not None and (hit := self.scroll_bar.hit_test(row, col)):
            return hit
        if self.frame:
            edge = ((row == self.bottom) - (row == self.list_top), (col == self.right) - (col == self.left))
            if edge in RECTANGLE_BORDERS:
                return RECTANGLE_BORDERS[edge]
        if row < self.list_top:
            return HTCLIENT
        position = self.top_item + row - self.list_top - bool(self.frame)
        return position if self.item(position) is not None else HTCLIENT

    def apply_key(self, code, screen):
        if code in (KEY_CODES["up"], KEY_CODES["down"]):
            self.step(1 if code == KEY_CODES["down"] else -1, screen)
            return 0
        if code == 32 and not self.is_open:
            self.open(screen)
            return 0
        if code != 32 and 32 <= code <= 255:
            text = bytes((code,)).decode("cp437")
            position = self.find(text, self.current + 1, False, False, data=False)
            if position:
                self.select(position, screen)
        return code

    def select_hit(self, hit, screen):
        if hit == HTDROPBUTTON:
            self.open(screen)
        elif HTSCROLLBLOCKINC <= hit <= HTSCROLLTHUMBDRAG:
            self.scroll(hit, screen)
        elif hit:
            if hit > 0:
                self.select(hit, screen)
            self.close(screen)


def listbox_control(vm, top=None, left=None, bottom=None, right=None, drop_down=None, *_):
    bounds = top, left, bottom, right
    if all(type(value) in NUMERIC_TYPES for value in bounds):
        return ListBoxControl(vm, *map(int, bounds), drop_down is True)
    return None
