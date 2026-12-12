#!/usr/bin/env python3
"""Exercise the original CAD and Summer ’87 screen-driver demos."""

import argparse
from base64 import b64decode
import json
import os
from pathlib import Path
from shutil import copyfile, copytree
import subprocess
import sys
from tempfile import TemporaryDirectory

from abnahme import compare
from dos.lauf import LOCAL, PORTABLE, require_dos_pass, run_directory, run_dos
from pointer_replay import mouse_dos
from tastenlauf import key_bytes, timer_program

ROOT = Path(__file__).resolve().parents[1]


def pointer(x, y, buttons):
    return {"pointer": {"x": x, "y": y, "buttons": buttons}}


def run_panel(cli, env, work, bytecode, events):
    result = subprocess.run([*cli, "run", "--text-panel", bytecode], cwd=work, env=env, check=True,
                            input="".join(json.dumps(e) + "\n" for e in events), capture_output=True,
                            text=True, timeout=30)
    frames = [json.loads(line) for line in result.stdout.splitlines()]
    if result.stderr or not frames or "graphics" in frames[-1] or not any(
            len(set(b64decode(f["graphics"]["pixels"]))) > 3 for f in frames if "graphics" in f):
        raise SystemExit(f"{bytecode} did not complete its graphics session and return to text")
    return frames


def check(original, work):
    for directory, name in (("EXAMPLES", "C_DEMO.PRG"), ("LIBRARY", "CAD_CLIP.PRG")):
        copyfile(original / directory / name, work / name)
    fonts = work / "FLIPPER" / "FONTS"
    fonts.mkdir(parents=True)
    for name in ("RMN8_15.@", "SIM1_32.#", "PAINT1.@", "FIX4_08.@", "FIX5_08.@"):
        copyfile(original / "FONTS" / name, fonts / name)
    env = {**os.environ, "PYTHONPATH": str(ROOT)}
    cli = [sys.executable, "-m", "plypper"]
    subprocess.run([*cli, "compile", "C_DEMO.PRG", "CAD_CLIP.PRG", "-o", "demo.ply"],
                   cwd=work, env=env, check=True, timeout=30)
    # Choose Draw and Box, set the two corners, then Drawing > Save.
    events = ["enter", "enter", "f2", "f8", pointer(240, 150, 1), pointer(240, 150, 0),
              pointer(330, 260, 1), pointer(330, 260, 0), pointer(40, 5, 0), pointer(40, 5, 1),
              pointer(40, 5, 0), pointer(40, 75, 1), "D", "R", "A", "W", "enter",
              pointer(40, 75, 0), pointer(490, 3, 1), "Y", "esc"]
    run_panel(cli, env, work, "demo.ply", events)
    sys.path.insert(0, str(ROOT))
    from plypper.flipper_cad_file import read_drawing
    _, layers = read_drawing((work / "DRAW.CAD").read_bytes())
    box, = layers[1].groups[0].shapes
    if len(layers) != 4 or box.kind != 1 or box.description != "Box type" or len(box.anchors()) != 2:
        raise SystemExit("C_DEMO did not save its box and layers")
    print("C_DEMO saved a drawing with four layers and a box, and returned to text mode.")

    for name in ("G_EXAM28.PRG", "TEST1.DBF"):
        copyfile(original / "EXAMPLES" / name, work / name)
    subprocess.run([*cli, "compile", "G_EXAM28.PRG", "-o", "driver.ply"], cwd=work, env=env, check=True)
    frames = run_panel(cli, env, work, "driver.ply", GET_KEYS)
    if not any("Xhis is a get!!" in line for f in frames if "graphics" in f for line in f["lines"]):
        raise SystemExit("G_EXAM28 did not display the edited GET value")
    print("G_EXAM28 displayed the edited GET in graphics mode and returned to text mode.")


def cad_dos_steps(retrieve):
    steps = []

    def press(scancode):
        steps.extend((1, scancode, 0, -1, down) for down in (1, 0))

    def click(x, y):
        px, py = round(x * 100 / 640), round(y * 100 / 480)
        steps.extend((1, px, py, button, down) for button, down in ((0, 0), (1, 1), (1, 0)))

    def type_name(name):
        for letter in name:
            press(ord(letter) - ord("a") + 4)
        press(40)  # Return

    press(40)
    press(40)
    if retrieve:
        click(40, 5)
        click(40, 56)
        type_name("draw")
    else:
        press(59)  # F2 selects Draw.
        press(65)  # F8 selects the box in the original menu.
        click(240, 150)
        click(330, 260)
    click(40, 5)
    click(40, 75)
    type_name("round" if retrieve else "draw")
    return steps


def check_cad_dos(original, toolchain, emulator):
    from plypper.flipper_cad_file import read_drawing

    build = run_directory("flipper-cad-original")
    print(f"DOS-Lauf {build}", flush=True)
    source = (original / "EXAMPLES/C_DEMO.PRG").read_bytes()
    marker = b"                           OBJS_SAVE( M_filename )\r\n"
    if source.count(marker) != 1:
        raise SystemExit("Der erwartete Speichervorgang in C_DEMO wurde nicht gefunden.")
    # Close the test copy immediately after the example itself writes the file.
    capture = (b"                           IF File(M_filename)\r\n"
               b"                              TextMode()\r\n"
               b"                              QUIT\r\n"
               b"                           ENDIF\r\n")
    (build / "C_DEMO.PRG").write_bytes(source.replace(marker, marker + capture, 1))
    for filename in ("CAD_CLIP.PRG", "FLIP5.LIB", "CLIP50.LIB"):
        copyfile(original / "LIBRARY" / filename, build / filename)
    fonts = build / "FLIPPER/FONTS"
    fonts.mkdir(parents=True)
    for filename in ("RMN8_15.@", "SIM1_32.#", "PAINT1.@", "RMN8_15.OBJ", "PAINT1.OBJ"):
        copyfile(original / "FONTS" / filename, fonts / filename)
    (build / "DEMO.LNK").write_bytes(
        b"FILE C_DEMO.OBJ, CAD_CLIP.OBJ, FLIPPER\\FONTS\\PAINT1.OBJ, FLIPPER\\FONTS\\RMN8_15.OBJ\r\n"
        b"OUTPUT DEMO.EXE\r\nLIBRARY FLIP5,CLIP50,CLIPPER,EXTEND,LLIBCE\r\n")
    (build / "BUILD.BAT").write_bytes(
        b"@ECHO OFF\r\nSET PATH=C:\\BIN;C:\\ETC;Z:\\\r\nSET INCLUDE=C:\\INCLUDE\r\nSET LIB=D:\\;C:\\LIB\r\n"
        b"CLIPPER C_DEMO.PRG > COMPILE.LOG\r\nIF ERRORLEVEL 1 GOTO FAIL\r\n"
        b"CLIPPER CAD_CLIP.PRG /N >> COMPILE.LOG\r\nIF ERRORLEVEL 1 GOTO FAIL\r\n"
        b"BLINKER @DEMO.LNK > LINK.LOG\r\nIF ERRORLEVEL 1 GOTO FAIL\r\n"
        b"ECHO PASS> STATUS.TXT\r\nGOTO END\r\n:FAIL\r\nECHO FAIL> STATUS.TXT\r\n:END\r\n")
    run_dos(build, emulator, "BUILD.BAT", timeout=30, drive_c=toolchain, read_only=True)
    require_dos_pass(build)

    def replay(directory, previous=None):
        directory.mkdir()
        copyfile(build / "DEMO.EXE", directory / "DEMO.EXE")
        copyfile(original / "EXAMPLES/PRX_TBL.BIN", directory / "PRX_TBL.BIN")
        copytree(build / "FLIPPER", directory / "FLIPPER")
        if previous is not None:
            copyfile(previous, directory / "DRAW.CAD")
        (directory / "RUN.BAT").write_bytes(
            b"@ECHO OFF\r\nECHO  1> MOUSE.GO\r\nDEMO.EXE\r\n"
            b"IF ERRORLEVEL 1 GOTO FAIL\r\nECHO PASS> STATUS.TXT\r\n"
            b"GOTO END\r\n:FAIL\r\nECHO FAIL> STATUS.TXT\r\n:END\r\n")
        mouse_dos(directory, emulator, cad_dos_steps(previous is not None), batch="RUN.BAT",
                  drive_c=toolchain, absolute=True)
        require_dos_pass(directory)
        return directory / ("ROUNDCAD.CAD" if previous is not None else "DRAW.CAD")

    saved = replay(build / "save")
    loaded = replay(build / "retrieve", saved)
    _, layers = read_drawing(saved.read_bytes())
    box, = layers[1].groups[0].shapes
    compare("DOS CAD box", (len(layers), box.kind, box.description, len(box.anchors())), (4, 1, "Box type", 2))
    compare("DOS CAD after reopening and saving", loaded.read_bytes(), saved.read_bytes())
    print("C_DEMO in DOS: drew the box, saved it, and saved the reopened drawing byte for byte.")


GET_KEYS = ("g", "g", "X", "enter", "enter", "esc")


def check_summer87(original, compiler, blinker, emulator):
    work = run_directory("flipper-summer87-get")
    print(f"DOS-Lauf {work}", flush=True)
    source = (original / "EXAMPLES/G_EXAM28.PRG").read_bytes()
    marker = b"         READ\r\n"
    position = source.find(marker)
    if not source.find(b"CASE M_ans=2") < position < source.find(b"CASE M_ans=3"):
        raise SystemExit("Das erwartete READ im Grafik-GET wurde nicht gefunden.")
    # Record the mode and accepted value after the original GET has run.
    trace = (b'         R_test=FCreate("GET.TXT")\r\n'
             b'         FWrite(R_test,LTrim(Str(RET_BIOS()))+"/"+RTrim(M_TEXT)+Chr(13)+Chr(10))\r\n'
             b"         FClose(R_test)\r\n")
    (work / "G_EXAM28.PRG").write_bytes(source.replace(marker, marker + trace, 1))
    for filename in ("FLIP5.LIB", "SUMMER87.LIB"):
        copyfile(original / "LIBRARY" / filename, work / filename)
    for filename in ("CLIPPER.LIB", "EXTEND.LIB"):
        copyfile(compiler / filename, work / filename)
    copyfile(blinker, work / "BLINKER.EXE")
    copyfile(original / "EXAMPLES/TEST1.DBF", work / "TEST1.DBF")
    fonts = work / "FLIPPER/FONTS"
    fonts.mkdir(parents=True)
    for filename in ("FIX4_08.@", "FIX5_08.@"):
        copyfile(original / "FONTS" / filename, fonts / filename)
    (work / "KEYS.COM").write_bytes(timer_program((key_bytes(key)[0] for key in GET_KEYS), first_key_ticks=36))
    (work / "DEMO.LNK").write_bytes(
        b"FILE G_EXAM28.OBJ\r\nOUTPUT DEMO.EXE\r\nLIBRARY FLIP5,SUMMER87,CLIPPER,EXTEND\r\n")
    (work / "RUN.BAT").write_bytes(
        b"@ECHO OFF\r\nC:\\CLIPPER G_EXAM28.PRG > COMPILE.LOG\r\n"
        b"IF ERRORLEVEL 1 GOTO FAIL\r\nBLINKER @DEMO.LNK > LINK.LOG\r\n"
        b"IF ERRORLEVEL 1 GOTO FAIL\r\nKEYS.COM\r\nDEMO.EXE\r\n"
        b"IF ERRORLEVEL 1 GOTO FAIL\r\nIF NOT EXIST GET.TXT GOTO FAIL\r\n"
        b"ECHO PASS> STATUS.TXT\r\nGOTO END\r\n:FAIL\r\nECHO FAIL> STATUS.TXT\r\n:END\r\n")
    run_dos(work, emulator, timeout=30, drive_c=compiler, read_only=True)
    require_dos_pass(work)
    compare("Summer ’87 Graphics GET", (work / "GET.TXT").read_bytes(), b"18/Xhis is a get!!\r\n")
    print("G_EXAM28 in DOS: VGA mode 18, edited GET accepted, returned to text mode.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("original", type=Path, help="directory containing EXAMPLES, LIBRARY and FONTS")
    parser.add_argument("--dos", action="store_true", help="check the original DOS demos alongside Plypper")
    parser.add_argument("--emulator", type=Path, default=os.environ.get("DOSBOX_X", PORTABLE))
    parser.add_argument("--summer87-root", type=Path,
                        default=os.environ.get("CLIPPER87_ROOT", LOCAL / "summer87"))
    parser.add_argument("--clipper50-root", type=Path,
                        default=os.environ.get("FLIPPER_CLIPPER_ROOT", LOCAL / "superclass"))
    parser.add_argument("--blinker", type=Path,
                        default=Path(os.environ.get("FLIPPER_CLIPPER_ROOT", LOCAL / "superclass")) / "ETC/BLINKER.EXE")
    args = parser.parse_args()
    if args.dos:
        required = (args.blinker, args.clipper50_root / "BIN/CLIPPER.EXE", args.clipper50_root / "ETC/BLINKER.EXE",
                    *(args.summer87_root / name for name in ("CLIPPER.EXE", "CLIPPER.LIB", "EXTEND.LIB")))
        for path in required:
            if not path.is_file():
                parser.error(f"DOS toolchain file missing: {path}")
    with TemporaryDirectory(prefix="plypper-flipper-demo-") as directory:
        check(args.original.resolve(), Path(directory))
    if args.dos:
        check_summer87(args.original.resolve(), args.summer87_root.resolve(), args.blinker, args.emulator)
        check_cad_dos(args.original.resolve(), args.clipper50_root.resolve(), args.emulator)
