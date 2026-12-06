"""Mouse state for the CA-Clipper text-mode runtime."""

from struct import Struct

from .numeric import NUMERIC_TYPES


LEFT_CLICK = 1002
LEFT_RELEASE = 1003
MOUSE_MOVE_AND_LEFT_RELEASE = 1 | 4
LEFT_DOUBLE_CLICK = 1006
RIGHT_DOUBLE_CLICK = 1007
MOUSE_EVENT_MASK = 31
MOUSE_SELECTION_KEYS = frozenset((LEFT_CLICK, LEFT_DOUBLE_CLICK))
HTNOWHERE, HTCAPTION, HTCLIENT = 0, -1025, -2049
HTCELL, HTHEADING, HTFOOTING, HTHEADSEP, HTFOOTSEP = -5121, -5122, -5123, -5124, -5125
MOUSE_STATE = Struct("<4s6H?")
MOUSE_STATE_TAG = b"PLYM"


def whole_number(value):
    return type(value) in NUMERIC_TYPES and int(value) == value


class ClipperMouse:
    def __init__(self, terminal):
        self.terminal = terminal
        self.grid = terminal.row_count, terminal.column_count
        self.bounds = self.screen_bounds()
        self.position = self.grid[0] // 2, self.grid[1] // 2
        self.visible = False
        self.buttons = 0
        self.double_click_ms = 168
        self.last_click = {}

    def screen_bounds(self):
        return 0, 0, self.grid[0] - 1, self.grid[1] - 1

    def check_grid(self):
        grid = self.terminal.row_count, self.terminal.column_count
        if self.grid != grid:
            self.grid = grid
            self.bounds = self.screen_bounds()
            self.move(*self.position)

    def move(self, row, col):
        top, left, bottom, right = self.bounds
        self.position = min(max(row, top), bottom), min(max(col, left), right)

    def set_position(self, row=None, col=None, *_):
        self.check_grid()
        if whole_number(row) and whole_number(col):
            self.move(int(row), int(col))

    def set_bounds(self, *values):
        self.check_grid()
        if not values:
            self.bounds = self.screen_bounds()
        elif len(values) >= 4 and all(whole_number(value) for value in values[:4]):
            top, left, bottom, right = map(int, values[:4])
            _, _, last_row, last_column = self.screen_bounds()
            top, bottom = sorted((top, bottom))
            left, right = sorted((left, right))
            self.bounds = (min(max(top, 0), last_row), min(max(left, 0), last_column),
                           min(max(bottom, 0), last_row), min(max(right, 0), last_column))
        self.move(*self.position)

    def set_cursor(self, visible=None, *_):
        previous = self.visible
        if type(visible) is bool:
            self.visible = visible
            self.terminal.text_pointer_visibility(visible)
        return previous

    def double_click_speed(self, speed=None, *_):
        if type(speed) in NUMERIC_TYPES and 0 <= speed <= 32767:
            self.double_click_ms = int(speed)
        return self.double_click_ms

    def save_state(self, *_):
        row, col = self.read_position()
        return MOUSE_STATE.pack(MOUSE_STATE_TAG, *self.bounds, row, col, self.visible).decode("cp437")

    def restore_state(self, state=None, *_):
        if not isinstance(state, str) or len(state) != MOUSE_STATE.size:
            return
        try:
            data = state.encode("cp437")
        except UnicodeEncodeError:
            return
        tag, top, left, bottom, right, row, col, visible = MOUSE_STATE.unpack(data)
        if tag == MOUSE_STATE_TAG:
            self.set_bounds(top, left, bottom, right)
            self.set_position(row, col)
            self.set_cursor(visible)

    def is_double_click(self, button, pointer):
        previous = self.last_click.get(button)
        return (self.double_click_ms > 0 and previous is not None
                and (previous.x, previous.y) == (pointer.x, pointer.y)
                and 0 <= pointer.received_at - previous.received_at <= self.double_click_ms / 1000)

    def record_clicks(self, pointer, previous):
        pressed = pointer.buttons & ~(previous.buttons if previous is not None else 0)
        for button in (1, 2):
            if pressed & button:
                if self.is_double_click(button, pointer):
                    del self.last_click[button]
                else:
                    self.last_click[button] = pointer

    def read_position(self):
        self.terminal.poll_text_pointer()
        self.check_grid()
        return self.position

    def button_down(self, button):
        self.terminal.poll_text_pointer()
        return bool(self.buttons & button)

    def record_pointer(self, pointer):
        self.check_grid()
        self.move(pointer.y // 8, pointer.x // 8)
        self.buttons = pointer.buttons


CLIPPER_MOUSE_FUNCTIONS = {
    "MPRESENT": lambda vm, *_: True,
    "MROW": lambda vm, *_: vm.clipper_mouse.read_position()[0],
    "MCOL": lambda vm, *_: vm.clipper_mouse.read_position()[1],
    "MSETPOS": lambda vm, *args: vm.clipper_mouse.set_position(*args),
    "MSETBOUNDS": lambda vm, *args: vm.clipper_mouse.set_bounds(*args),
    "MSETCURSOR": lambda vm, *args: vm.clipper_mouse.set_cursor(*args),
    "MLEFTDOWN": lambda vm, *_: vm.clipper_mouse.button_down(1),
    "MRIGHTDOWN": lambda vm, *_: vm.clipper_mouse.button_down(2),
    "MDBLCLK": lambda vm, *args: vm.clipper_mouse.double_click_speed(*args),
    "MSAVESTATE": lambda vm, *args: vm.clipper_mouse.save_state(*args),
    "MRESTSTATE": lambda vm, *args: vm.clipper_mouse.restore_state(*args),
}
