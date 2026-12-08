"""Procedure activation metadata for ordinary and older Plypper bytecode."""

from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from plypper.compiler import compile_module, link
from plypper.runtime import BUILTIN_NAMES, Runtime


class ClipperProcedureTest(unittest.TestCase):
    def test_macro_only_line_query_and_bytecode_without_line_metadata(self):
        with TemporaryDirectory() as work:
            path = Path(work) / "check.prg"
            path.write_text('FUNCTION Main()\nLOCAL expression := "ProcLine()"\nRETURN &expression\n')
            program = link(compile_module(path, (), [], False), BUILTIN_NAMES)
            runtime = Runtime(program)
            self.assertEqual(runtime.invoke("MAIN", []), 3)
            self.assertEqual(runtime.activations, [])

            program["routines"]["MAIN"].pop("error_lines")
            runtime = Runtime(program)
            self.assertEqual(runtime.invoke("MAIN", []), 0)
            self.assertEqual(runtime.activations, [])
