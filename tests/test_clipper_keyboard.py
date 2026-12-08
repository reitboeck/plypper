from decimal import Decimal
import unittest
from unittest.mock import patch

from plypper.compiler import FORMAT
from plypper.runtime import Runtime
from plypper.terminal import GraphicsPointer, Terminal


class ClipperKeyboardTests(unittest.TestCase):
    def setUp(self):
        self.terminal = Terminal()
        self.runtime = Runtime({"format": FORMAT, "version": 1, "entry": "MAIN", "routines": {}}, self.terminal)

    def test_negative_delay_and_single_nil_argument_use_blocking_input(self):
        for delay in (Decimal("-0.15"), None):
            with self.subTest(delay=delay):
                with patch.object(self.terminal, "events", return_value=iter([("q", 113)])) as events:
                    with patch.object(self.terminal, "poll_event", return_value=("x", 120)):
                        self.assertEqual(self.runtime.invoke("INKEY", [delay]), 113)
                events.assert_called_once_with()

    def test_timeout_expires_while_ignoring_mouse_events(self):
        self.terminal.injected_keys.extend((GraphicsPointer(0, 0, 1), ("x", 120)))
        with patch("plypper.runtime.monotonic", side_effect=[10, 11]):
            self.assertEqual(self.runtime.invoke("INKEY", [Decimal("0.3")]), 0)
        self.assertEqual(self.runtime.invoke("NEXTKEY", []), 120)
        self.assertEqual(self.runtime.invoke("LASTKEY", []), 0)
