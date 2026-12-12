#!/usr/bin/env python3
"""Compare DBFNDX sort, seek, updates, and file exchange with CA-Clipper."""

import argparse
import os
from pathlib import Path
from shutil import copyfile
import subprocess
import sys
from tempfile import TemporaryDirectory

from abnahme import ROOT as PROJECT, compare, dos_status, plypper
from dos.omf import exports
from dos.lauf import LOCAL, PORTABLE, ROOT, copy_sources, diagnostics, require_dos_pass, run_directory, run_dos
from programm import dbf_layout


READ = ROOT / "fall209"
UPDATE = ROOT / "fall210"
RECOVERY = ROOT / "fall325"
RECOVERY_FILES = ("ITEMS.DBF", "BYCODE.NDX", "BYQTY.NDX", "ITEMS.DBT")
FILES = ("ITEMS.DBF", "BYCODE.NDX", "BYQTY.NDX", "BYDATE.NDX", "BYINIT.NDX", "BYWIDE.NDX")
MEMOS = ("NOTES.DBF", "NOTES.DBT", "MEMOKEY.NDX")
LIBRARIES = ("DBFNDX.LIB", "LLIBCE.LIB")


def copy_files(source, target, names):
    for name in names:
        copyfile(source / name, target / name)


def original(library_dir, emulator, case, *, source="CHECK.PRG", inputs=None, files=FILES, libraries=LIBRARIES):
    work = run_directory(case.name)
    print(f"DOS-Lauf {work}", flush=True)
    copy_files(library_dir, work, libraries)
    copy_sources(case, work, (source, "programm.lnk"))
    if source != "CHECK.PRG":
        (work / source).rename(work / "CHECK.PRG")
    copy_sources(ROOT, work, ("programm.bat",))
    if inputs is not None:
        copy_files(inputs, work, files)
    run_dos(work, emulator, "PROGRAMM.BAT", timeout=30)
    require_dos_pass(work)
    return work


def port(case, work, expected, *, source="CHECK.PRG", compile_log="COMPILE.LOG"):
    bytecode = work / "check.ply"
    result = plypper(work, "compile", "-w", "-o", bytecode, case / source)
    compare(case.name + " compiler status", result.returncode, 0)
    warnings = b"".join(diagnostics(expected / compile_log))
    if source != "CHECK.PRG":
        warnings = warnings.replace(b"CHECK.PRG(", source.encode("ascii") + b"(")
    compare(case.name + " compiler diagnostics", result.stderr, warnings)
    result = plypper(work, "run", bytecode)
    compare(case.name + " runtime status", result.returncode, dos_status(expected, "Program"))
    compare(case.name + " runtime diagnostics", result.stderr, b"")


def table_contents(path):
    kind, count, header, size, fields, body = dbf_layout(path)
    return kind, count, header, size, fields, body[:count * size]


def compare_items(label, work, expected):
    compare(label + " records", table_contents(work / "ITEMS.DBF"), table_contents(expected / "ITEMS.DBF"))
    compare(label + " order and seek", (work / "RESULT.TXT").read_bytes(), (expected / "RESULT.TXT").read_bytes())


def check_read(library_dir, emulator, fresh):
    expected = READ / "erwartet"
    seed = original(library_dir, emulator, READ) if fresh else expected
    compare_items("Original NDX", seed, expected)
    with TemporaryDirectory(prefix="plypper-fall209-") as directory:
        root = Path(directory)
        reader, writer = root / "reader", root / "writer"
        reader.mkdir()
        writer.mkdir()
        copy_files(seed, reader, FILES)
        port(READ, reader, expected)
        compare_items("Plypper reads DOS NDX" if fresh else "Plypper reads recorded DOS NDX", reader, expected)
        for name in FILES:
            compare(name + " unchanged on read", (reader / name).read_bytes(), (seed / name).read_bytes())

        port(READ, writer, expected)
        compare_items("Plypper creates NDX", writer, expected)
        if fresh:
            readback = original(library_dir, emulator, READ, inputs=writer)
            compare_items("DOS reads Plypper NDX", readback, expected)
    print("Fall 209 bestanden.", flush=True)
    return seed


def check_update(library_dir, emulator, fresh, seed):
    expected = UPDATE / "erwartet"
    dos_update = original(library_dir, emulator, UPDATE, inputs=seed) if fresh else expected
    compare_items("Original NDX updates", dos_update, expected)
    with TemporaryDirectory(prefix="plypper-fall210-") as directory:
        work = Path(directory)
        copy_files(seed, work, FILES)
        port(UPDATE, work, expected)
        compare_items("Plypper updates DOS NDX", work, expected)
        if fresh:
            actual = original(library_dir, emulator, READ, inputs=work)
            reference = original(library_dir, emulator, READ, inputs=dos_update)
            compare_items("DOS reads the updated indexes", actual, reference)
    print("Fall 210 bestanden.", flush=True)


def check_memos(library_dir, emulator, fresh):
    expected = UPDATE / "erwartet"

    def check(label, work):
        compare(label, (work / "RESULT.TXT").read_bytes(), (expected / "MEMO.TXT").read_bytes())

    with TemporaryDirectory(prefix="plypper-ndx-memo-") as directory:
        work = Path(directory)
        port(UPDATE, work, expected, source="MEMO.PRG", compile_log="MEMO.LOG")
        check("Plypper writes indexed DBT table", work)
        if fresh:
            readback = original(library_dir, emulator, UPDATE, source="MEMO.PRG", inputs=work, files=MEMOS)
            check("DOS reads Plypper DBT/NDX", readback)
            dos_memos = original(library_dir, emulator, UPDATE, source="MEMO.PRG")
            check("DOS creates DBT/NDX", dos_memos)
            copy_files(dos_memos, work, MEMOS)
            port(UPDATE, work, expected, source="MEMO.PRG", compile_log="MEMO.LOG")
            check("Plypper reads DOS DBT/NDX", work)
    print("DBT- und NDX-Dateiaustausch bestanden.", flush=True)


def interrupt_commit(work):
    from unittest.mock import patch

    from plypper.database import Database
    from plypper.storage import atomic_write

    dbf, code, quantity, _ = [work / name for name in RECOVERY_FILES]
    area = Database()
    area.use("DBFNDX", dbf, "ITEMS", False)
    area.set_indexes(code, quantity)
    area.go_top()
    area.field_put(1, "ZEBRA")
    area.field_put(2, 45)
    area.field_put(3, "Interrupted replacement")

    def fail_before_table(path, contents):
        if path == dbf:
            os._exit(91)
        atomic_write(path, contents)

    with patch("plypper.storage.atomic_write", side_effect=fail_before_table):
        area.flush()


def check_recovery(library_dir, emulator, fresh):
    expected = RECOVERY / "erwartet"
    expected_result = (expected / "RESULT.TXT").read_bytes()
    with TemporaryDirectory(prefix="plypper-ndx-recovery-") as directory:
        root = Path(directory).resolve()
        writer = root / "writer"
        writer.mkdir()
        port(RECOVERY, writer, expected)
        compare("Plypper creates DBF, DBT and two NDX indexes",
                (writer / "RESULT.TXT").read_bytes(), expected_result)
        seeds = {"Plypper": writer}
        if fresh:
            seeds["DOS"] = original(library_dir, emulator, RECOVERY)
        for label, seed in seeds.items():
            work = root / label
            work.mkdir()
            copy_files(seed, work, RECOVERY_FILES)
            program = "from dbfndx import interrupt_commit; from pathlib import Path; interrupt_commit(Path.cwd())"
            process = subprocess.run([sys.executable, "-c", program], cwd=work, capture_output=True, timeout=15,
                                     env={**os.environ, "PYTHONPATH": os.pathsep.join(map(str, (PROJECT, ROOT.parent)))})
            compare(f"{label}: interrupted commit status", (process.returncode, process.stderr), (91, b""))
            journal = work / ".ITEMS.DBF.plypper-journal"
            compare(f"{label}: pending journal", journal.is_file(), True)
            for name in RECOVERY_FILES[1:]:
                compare(f"{label}: {name} changed before interruption",
                        (work / name).read_bytes() != (seed / name).read_bytes(), True)
            port(RECOVERY, work, expected)
            compare(f"{label}: Plypper searches both recovered indexes and reads memos",
                    (work / "RESULT.TXT").read_bytes(), expected_result)
            compare(f"{label}: recovery removed journal", journal.exists(), False)
            for name in RECOVERY_FILES:
                compare(f"{label}: restored {name}", (work / name).read_bytes(), (seed / name).read_bytes())
            if fresh:
                readback = original(library_dir, emulator, RECOVERY, inputs=work, files=RECOVERY_FILES)
                compare(f"{label}: DOS searches both recovered indexes and reads memos",
                        (readback / "RESULT.TXT").read_bytes(), expected_result)
    print("Fall 325 bestanden.", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dos", action="store_true", help="repeat the original DOS comparisons")
    parser.add_argument("--emulator", type=Path, default=os.environ.get("DOSBOX_X", PORTABLE))
    args = parser.parse_args()
    library_dir = Path(os.environ.get("DBFNDX_ROOT", LOCAL / "dbfndx")) / "LIB"
    if args.dos:
        compare("DBFNDX exports", exports(library_dir / "DBFNDX.LIB"),
                (READ / "erwartet" / "EXPORTS.TXT").read_text().splitlines())
    seed = check_read(library_dir, args.emulator, args.dos)
    check_update(library_dir, args.emulator, args.dos, seed)
    check_memos(library_dir, args.emulator, args.dos)
    check_recovery(library_dir, args.emulator, args.dos)


if __name__ == "__main__":
    main()
