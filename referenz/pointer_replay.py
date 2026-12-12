"""Feed phase-gated SDL2 mouse events to DOSBox-X and the same events to Plypper."""

import json
import os
from pathlib import Path
from shlex import split
import subprocess
import sys
from time import monotonic, sleep

from dos.lauf import ROOT, run_dos


def phase_files(work):
    for name in ("MOUSE.GO", "MOUSE.OK"):
        (work / name).write_bytes(b" 0")


def mouse_dos(work, emulator, steps, *, batch="PROGRAMM.BAT", drive_c=None, absolute=False):
    phase_files(work)
    if sys.platform == "darwin":
        shim, load_option, link_args = work / "replay.dylib", "DYLD_INSERT_LIBRARIES", ["-dynamiclib"]
    elif sys.platform.startswith("linux"):
        shim, load_option, link_args = work / "replay.so", "LD_PRELOAD", ["-shared", "-fPIC", "-ldl"]
    else:
        raise SystemExit("The fresh mouse comparison uses an SDL2 build on macOS or Linux.")
    source = ROOT / "replay_sdl.c"
    try:
        headers = split(subprocess.check_output(["sdl2-config", "--cflags"], text=True))
        subprocess.run(["cc", *headers, str(source), "-o", str(shim), "-pthread", *link_args],
                       check=True, timeout=15)
    except FileNotFoundError as error:
        raise SystemExit("The fresh mouse comparison requires cc and sdl2-config.") from error
    sequence = work / "steps.txt"
    sequence.write_text("".join(f"{phase} {x} {y} {button} {down}\n" for phase, x, y, button, down in steps))
    environment = {
        **os.environ, load_option: str(shim), "SDL_VIDEODRIVER": "dummy",
        "DOS_POINTER_GO": str(work / "MOUSE.GO"), "DOS_POINTER_ACK": str(work / "MOUSE.OK"),
        "DOS_POINTER_STEPS": str(sequence),
    }
    if absolute:
        environment.update(DOS_POINTER_ABSOLUTE="1", DOS_POINTER_INTERVAL="350000")
    run_dos(work, emulator, batch, timeout=30, drive_c=drive_c, read_only=True, environment=environment,
            extra_args=("-set", "sdl middle_unlock=none", "-set", "keyboard auxdevice=3button"))

def read_steps(case):
    # Phase, horizontal and vertical percentages, SDL button (0 for motion), pressed state.
    return [tuple(map(int, line.split())) for line in (case / "pointer-steps.txt").read_text().splitlines()]


def mouse_port(work, bytecode, steps):
    phase_files(work)
    return subprocess.run([sys.executable, str(Path(__file__).resolve()), str(bytecode.resolve()), json.dumps(steps)],
                          cwd=work, capture_output=True, timeout=30)


def replay_port(bytecode, steps):
    sys.path.insert(0, str(ROOT.parent.parent))
    from plypper.runtime import Runtime
    from plypper.terminal import GraphicsPointer, Terminal

    class ReplayTerminal(Terminal):
        next_step = 0
        phase = 0
        ready_at = 0
        buttons = 0

        def poll_text_pointer(self):
            if self.next_step == len(steps) or monotonic() < self.ready_at:
                return
            phase, x, y, button, down = steps[self.next_step]
            stamp = f"{phase:2d}".encode("ascii")
            if self.phase != phase:
                if Path("MOUSE.GO").read_bytes() == stamp:
                    self.phase = phase
                    self.ready_at = monotonic() + 0.06
                return
            if button:
                mask = {1: 1, 2: 4, 3: 2}[button]
                if down:
                    self.buttons |= mask
                else:
                    self.buttons &= ~mask
            col = (self.column_count - 1) * x // 100
            row = (self.row_count - 1) * y // 100
            pointer = GraphicsPointer(col * 8, row * 8, self.buttons)
            if self.clipper_pointer_handler(pointer):
                self.injected_keys.append(pointer)
            self.next_step += 1
            self.ready_at = monotonic() + 0.06
            if self.next_step == len(steps) or steps[self.next_step][0] != phase:
                Path("MOUSE.OK").write_bytes(stamp)

        def poll_event(self):
            self.poll_text_pointer()
            return super().poll_event()

        def events(self):
            while True:
                event = self.poll_event()
                if event is not None:
                    yield event
                else:
                    sleep(0.005)

    return Runtime(json.loads(bytecode.read_bytes()), ReplayTerminal(), program_path=bytecode).run()


if __name__ == "__main__":
    raise SystemExit(replay_port(Path(sys.argv[1]), json.loads(sys.argv[2])))
