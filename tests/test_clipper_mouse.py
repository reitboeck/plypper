import unittest

from plypper.compiler import FORMAT
from plypper.runtime import Runtime
from plypper.terminal import GraphicsPointer, Terminal


class ClipperMouseTests(unittest.TestCase):
    def test_inkey_updates_clipper_mouse_with_an_explicit_event_mask(self):
        terminal = Terminal()
        runtime = Runtime({"format": FORMAT, "version": 1, "entry": "MAIN", "routines": {}}, terminal)
        runtime.invoke("MSETBOUNDS", [2, 3, 10, 12])
        terminal.injected_keys.append(GraphicsPointer(24 * 8, 6 * 8, 1))

        self.assertEqual(runtime.invoke("INKEY", [0, 2]), 1002)
        self.assertEqual(runtime.invoke("LASTKEY", []), 1002)
        self.assertEqual(runtime.invoke("MROW", []), 6)
        self.assertEqual(runtime.invoke("MCOL", []), 12)
        self.assertTrue(runtime.invoke("MLEFTDOWN", []))
        self.assertFalse(runtime.invoke("MRIGHTDOWN", []))

        terminal.injected_keys.append(GraphicsPointer(5 * 8, 8 * 8, 0))
        self.assertEqual(runtime.invoke("INKEY", [0, 4]), 1003)
        self.assertFalse(runtime.invoke("MLEFTDOWN", []))
