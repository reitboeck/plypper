#!/usr/bin/env python3
"""Compare field and standalone BLOB exchange with CA-Clipper."""

import argparse
import os
from pathlib import Path
from shutil import copyfile
import subprocess
import sys
from tempfile import TemporaryDirectory

from abnahme import ROOT as PROJECT, compare
from dbfndx import copy_files, original, port
from dos.omf import exports
from dos.lauf import LOCAL, PORTABLE, ROOT


PAYLOAD = b"HEADER" + bytes(range(256)) * 272 + b"END"
SHORT = bytes(range(255, -1, -1)) + b"\x00\x1a"
INPUTS = {"INPUT.BIN": PAYLOAD, "SHORT.BIN": SHORT, "ZERO.BIN": b""}
MEMO_LIBRARIES = ("DBFMEMO.LIB", "LLIBCE.LIB")
BLOB_LIBRARIES = ("DBFBLOB.LIB", *MEMO_LIBRARIES)
CASES = (
    ("fall215", ("ITEMS.DBF", "ITEMS.FPT", "BYCODE.NTX"), MEMO_LIBRARIES,
     {"OUTPUT.BIN": PAYLOAD, "COPY.BIN": SHORT, "APPEND.BIN": PAYLOAD[:-1] + SHORT, "EMPTY.BIN": b""}),
    ("fall216", ("RAW.DBV",), BLOB_LIBRARIES,
     {"OUTPUT.BIN": PAYLOAD, "SLICE.BIN": PAYLOAD[64999:65015]}),
)


def check_case(library_dir, emulator, fresh, specification):
    name, files, libraries, outputs = specification
    case = ROOT / name
    expected = case / "erwartet"

    def check(label, work):
        compare(label + " trace", (work / "RESULT.TXT").read_bytes(), (expected / "RESULT.TXT").read_bytes())
        for output, contents in outputs.items():
            compare(label + " " + output, (work / output).read_bytes(), contents)

    with TemporaryDirectory(prefix=f"plypper-{name}-") as directory:
        root = Path(directory)
        reader, writer = root / "reader", root / "writer"
        reader.mkdir()
        writer.mkdir()
        for filename, contents in INPUTS.items():
            (writer / filename).write_bytes(contents)
        if fresh:
            seed = original(library_dir, emulator, case, libraries=libraries, files=INPUTS, inputs=writer)
            check("DOS imports and exports", seed)
        else:
            seed = expected

        copy_files(seed, reader, files)
        port(case, reader, expected)
        check("Plypper exports DOS data", reader)
        for filename in files:
            compare(filename + " unchanged on read", (reader / filename).read_bytes(), (seed / filename).read_bytes())

        port(case, writer, expected)
        check("Plypper imports and exports", writer)
        if fresh:
            readback = original(library_dir, emulator, case, libraries=libraries, files=files, inputs=writer)
            check("DOS exports Plypper data", readback)
    print(f"Fall {name.removeprefix('fall')} bestanden.", flush=True)


def check_allocation(library_dir, emulator, fresh, name, libraries):
    case = ROOT / name
    expected = case / "erwartet"
    reference = original(library_dir, emulator, case, libraries=libraries) if fresh else expected
    compare(f"{name} DOS allocation", (reference / "RESULT.TXT").read_bytes(),
            (expected / "RESULT.TXT").read_bytes())
    with TemporaryDirectory(prefix=f"plypper-{name}-") as directory:
        work = Path(directory)
        port(case, work, reference)
        compare(f"{name} Plypper allocation", (work / "RESULT.TXT").read_bytes(),
                (expected / "PLYPPER.TXT").read_bytes())
    print(f"Fall {name.removeprefix('fall')} bestanden.", flush=True)


def interrupt_root_write(path, after_replace):
    from unittest.mock import patch

    from plypper.blob_values import decode_value, encode_value
    from plypper.database import Database

    area = Database()
    area.use("DBFBLOB", path, "RAW", False)
    memo = area.table.memo
    value = decode_value(*memo.entry(memo.root_pointer))
    value[1] = "after"
    area.append_blob(*encode_value(value), root=True)
    replace_file = Path.replace

    def stop_at_replace(source, target):
        if target != path:
            return replace_file(source, target)
        if after_replace:
            replace_file(source, target)
        os._exit(92)

    with patch.object(Path, "replace", stop_at_replace):
        area.flush()


def check_root_recovery(library_dir, emulator, fresh):
    case = ROOT / "fall216"
    expected = case / "erwartet"
    seed_files = ("RAW.DBV",)
    original_trace = (expected / "RESULT.TXT").read_bytes()
    updated_trace = original_trace.replace(b"root|bin/", b"root|after/")

    def verify_trace(label, directory, recorded):
        compare(label + " trace", (directory / "RESULT.TXT").read_bytes(), recorded)
        for name, payload in CASES[1][3].items():
            compare(label + " " + name, (directory / name).read_bytes(), payload)

    with TemporaryDirectory(prefix="plypper-dbfblob-recovery-") as directory:
        root = Path(directory).resolve()
        source = root / "Plypper"
        source.mkdir()
        (source / "INPUT.BIN").write_bytes(PAYLOAD)
        port(case, source, expected)
        dos_source = (original(library_dir, emulator, case, libraries=BLOB_LIBRARIES,
                               files=("INPUT.BIN",), inputs=source) if fresh else expected)
        for name, seed in (("plypper", source), ("dos", dos_source)):
            if fresh or name == "plypper":
                verify_trace(name + " seed", seed, original_trace)
            for after_replace in (False, True):
                work = root / f"{name}-{int(after_replace)}"
                work.mkdir()
                copy_files(seed, work, seed_files)
                path = work / "RAW.DBV"
                script = ("from dbfblob import interrupt_root_write; from pathlib import Path; import sys; "
                          "interrupt_root_write(Path(sys.argv[1]), sys.argv[2] == '1')")
                result = subprocess.run([sys.executable, "-c", script, str(path), str(int(after_replace))],
                                        cwd=work, capture_output=True, timeout=15,
                                        env={**os.environ, "PYTHONPATH": os.pathsep.join(map(str, (PROJECT, ROOT.parent)))})
                compare("interrupted DBV write", (result.returncode, result.stderr), (92, b""))
                compare("DBV reflects the final replacement",
                        path.read_bytes() != (seed / "RAW.DBV").read_bytes(), after_replace)
                trace = updated_trace if after_replace else original_trace
                port(case, work, expected)
                verify_trace(name + " recovered in Plypper", work, trace)
                if fresh:
                    readback = original(library_dir, emulator, case, libraries=BLOB_LIBRARIES, inputs=work, files=seed_files)
                    verify_trace(name + " recovered in DOS", readback, trace)
        check_damaged_free_pages(root, expected)
    print("DBFBLOB-Wiederanlauf vor und nach dem Dateitausch bestanden.", flush=True)


def check_damaged_free_pages(root, expected):
    sys.path.insert(0, str(PROJECT))
    from plypper.blob_values import encode_value
    from plypper.database import Database

    source = (expected / "RAW.DBV").read_bytes()
    for label, corruption in (("out-of-file", len(source) + 1), ("not-a-free-page", 1024)):
        work = root / label
        work.mkdir()
        path = work / "RAW.DBV"
        data = bytearray(source)
        data[524:528] = corruption.to_bytes(4, "little")
        path.write_bytes(data)
        port(ROOT / "fall216", work, expected)
        compare("readable payload with damaged free-page metadata",
                (work / "RESULT.TXT").read_bytes(), (expected / "RESULT.TXT").read_bytes())
        area = Database()
        area.use("DBFBLOB", path, "RAW", False)
        try:
            area.append_blob(*encode_value("invalid update"), root=True)
        except ValueError as error:
            compare("damaged directory diagnosis", "FlexFile free" in str(error), True)
        else:
            raise SystemExit("A DBV with invalid free-page metadata accepted a write")
        finally:
            area.close()
        compare("damaged DBV remains byte-identical", path.read_bytes(), bytes(data))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dos", action="store_true", help="repeat the original DOS comparisons")
    parser.add_argument("--emulator", type=Path, default=os.environ.get("DOSBOX_X", PORTABLE))
    args = parser.parse_args()
    library_dir = Path(os.environ.get("DBFBLOB_ROOT", LOCAL / "dbfblob")) / "LIB"
    if args.dos:
        compare("DBFBLOB exports", exports(library_dir / "DBFBLOB.LIB"),
                (ROOT / "fall215" / "erwartet" / "EXPORTS.TXT").read_text().splitlines())
    for specification in CASES:
        check_case(library_dir, args.emulator, args.dos, specification)
    check_allocation(library_dir, args.emulator, args.dos, "fall329", BLOB_LIBRARIES)
    check_allocation(library_dir, args.emulator, args.dos, "fall330", MEMO_LIBRARIES)
    check_root_recovery(library_dir, args.emulator, args.dos)


if __name__ == "__main__":
    main()
