"""Compare the debugger stops and application keys with the Clipper run."""

from pathlib import Path
import sys


sys.path.insert(0, str(Path(__file__).resolve().parents[3]))

from plypper.compiler import compile_module, link
from plypper.debugger import Debugger
from plypper.runtime import BUILTIN_NAMES, Runtime
from plypper.terminal import KEY_CODES, Terminal


def replay():
    source = Path(__file__).with_name("CHECK.PRG")
    program = link(compile_module(source, (), [], ()), BUILTIN_NAMES, debug=True)
    terminal = Terminal()
    for key in ("alt-d", "alt-d", "w", "f5", "n", "c", "t", "q"):
        code = ord(key) if len(key) == 1 else KEY_CODES[key]
        terminal.injected_keys.append((key, code))

    stops = []

    def on_stop(reason):
        frame = debugger.stack_trace(0, 1)["stackFrames"][0]
        stops.append((reason, frame["line"]))
        debugger.resume("continue")

    debugger = Debugger(program, on_stop)
    # The source breakpoint on the disabled call is skipped.
    debugger.set_breakpoints(source, [{"line": 5}])
    status = Runtime(program, terminal, debugger=debugger).run()
    expected = [("breakpoint", line) for line in (8, 10, 12, 14, 16)]
    if stops != expected:
        raise SystemExit(f"Expected debugger stops {expected}, got {stops}")
    return status


if __name__ == "__main__":
    raise SystemExit(replay())
