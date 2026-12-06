from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from plypper.compiler import FORMAT, compile_module, link
from plypper.runtime import BUILTIN_NAMES, Runtime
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

    def test_double_click_uses_event_time_and_preserves_a_peek(self):
        terminal = Terminal()
        runtime = Runtime({"format": FORMAT, "version": 1, "entry": "MAIN", "routines": {}}, terminal)
        runtime.event_mask = 30
        runtime.invoke("MDBLCLK", [200])
        terminal.injected_keys.extend((
            GraphicsPointer(32, 48, 1, received_at=1.00),
            GraphicsPointer(32, 48, 0, received_at=1.03),
            GraphicsPointer(32, 48, 1, received_at=1.10),
            GraphicsPointer(32, 48, 0, received_at=1.13),
            GraphicsPointer(32, 48, 1, received_at=1.18),
            GraphicsPointer(32, 48, 0, received_at=1.20),
            GraphicsPointer(32, 48, 1, received_at=1.41),
        ))
        self.assertEqual(runtime.invoke("INKEY", [0]), 1002)
        self.assertEqual(runtime.invoke("INKEY", [0]), 1003)
        self.assertEqual(runtime.invoke("NEXTKEY", []), 1006)
        self.assertEqual(runtime.invoke("NEXTKEY", []), 1006)
        self.assertEqual(runtime.invoke("LASTKEY", []), 1003)
        self.assertEqual(runtime.invoke("INKEY", [0]), 1006)
        self.assertEqual(runtime.invoke("LASTKEY", []), 1006)
        self.assertEqual([runtime.invoke("INKEY", [0]) for _ in range(4)], [1003, 1002, 1003, 1002])

    def test_right_double_click_and_zero_threshold(self):
        terminal = Terminal()
        runtime = Runtime({"format": FORMAT, "version": 1, "entry": "MAIN", "routines": {}}, terminal)
        runtime.event_mask = 24
        for threshold, codes in ((168, [1004, 1005, 1007, 1005]), (0, [1004, 1005, 1004, 1005])):
            runtime.invoke("MDBLCLK", [threshold])
            terminal.injected_keys.extend((
                GraphicsPointer(32, 48, 2, received_at=1.00),
                GraphicsPointer(32, 48, 0, received_at=1.03),
                GraphicsPointer(32, 48, 2, received_at=1.10),
                GraphicsPointer(32, 48, 0, received_at=1.13),
            ))
            self.assertEqual([runtime.invoke("INKEY", [0]) for _ in codes], codes)

    def test_read_dispatches_pointer_events_to_text_gets(self):
        terminal = Terminal()
        terminal.injected_keys.extend((
            GraphicsPointer(13 * 8, 3 * 8, 1),
            GraphicsPointer(13 * 8, 3 * 8, 0),
            ("X", 88),
            GraphicsPointer(7 * 8, 4 * 8, 1),
            GraphicsPointer(7 * 8, 4 * 8, 0),
            ("Y", 89),
            ("enter", 13),
            ("enter", 13),
        ))
        with TemporaryDirectory() as directory:
            source = Path(directory) / "main.prg"
            source.write_text(
                'FUNCTION Main()\n'
                'LOCAL GetList := {}, cFirst := "abcdef", cOther := "123"\n'
                'SET EVENTMASK TO 130\n'
                'SET CONFIRM ON\n'
                '@ 3,10 GET cFirst\n'
                '@ 4,12 GET cOther CAPTION "&Goto" MESSAGE "Status"\n'
                'READ SAVE\n'
                'RETURN {cFirst,cOther,GetList[2]:Message}\n',
                encoding="ascii",
            )
            program = link(compile_module(source, (), [], ()), BUILTIN_NAMES)
        runtime = Runtime(program, terminal)
        self.assertEqual(runtime.invoke("MAIN", []), ["abcXef", "Y23", "Status"])

    def test_read_menu_routes_pointer_events_and_resumes_editing(self):
        terminal = Terminal()
        terminal.injected_keys.extend((
            ("z", 122),
            GraphicsPointer(8 * 8, 1 * 8, 1),
            GraphicsPointer(8 * 8, 1 * 8, 0),
            ("down", 24),
            GraphicsPointer(8 * 8, 3 * 8, 1),
            GraphicsPointer(8 * 8, 3 * 8, 0),
            ("y", 121),
            ("enter", 13),
            ("esc", 27),
        ))
        with TemporaryDirectory() as directory:
            source = Path(directory) / "main.prg"
            source.write_text(
                'FUNCTION Main()\n'
                'LOCAL GetList := {}, cText := "abc", nAction := 0\n'
                'LOCAL oBar := TopBar(1,6,40), oMenu := PopUp()\n'
                'oBar:AddItem(MenuItem("&File",oMenu))\n'
                'oMenu:AddItem(MenuItem("&Open",{|o| nAction := o:ID},,,7))\n'
                'oBar:Display()\n'
                'SET EVENTMASK TO 134\n'
                'SET CONFIRM ON\n'
                '@ 12,12 GET cText\n'
                'READ MENU oBar\n'
                'RETURN {cText,nAction,oMenu:IsOpen()}\n',
                encoding="ascii",
            )
            program = link(compile_module(source, (), [], ()), BUILTIN_NAMES)
        runtime = Runtime(program, terminal)
        self.assertEqual(runtime.invoke("MAIN", []), ["zyc", 7, False])

    def test_read_transfers_pointer_focus_between_standalone_buttons(self):
        terminal = Terminal()
        terminal.injected_keys.extend((
            GraphicsPointer(12 * 8, 4 * 8, 1, received_at=1.0),
            GraphicsPointer(12 * 8, 4 * 8, 0, received_at=1.1),
            GraphicsPointer(9 * 8, 6 * 8, 1, received_at=1.3),
            GraphicsPointer(9 * 8, 6 * 8, 0, received_at=1.4),
            ("esc", 27),
        ))
        with TemporaryDirectory() as directory:
            source = Path(directory) / "main.prg"
            source.write_text(
                'FUNCTION Main()\n'
                'LOCAL GetList := {}, lChecked := .F., lPushed := .F., nActions := 0, lPressedDuringAction := .F.\n'
                'LOCAL oCheck := CheckBox(4,8,"&Check"), oPush := PushButton(6,8,"&Go")\n'
                'LOCAL oFirst := GetNew(4,8,{|v| IIf(v == NIL,lChecked,lChecked := v)},"lChecked")\n'
                'LOCAL oSecond := GetNew(6,8,{|v| IIf(v == NIL,lPushed,lPushed := v)},"lPushed")\n'
                'oFirst:Control := oCheck\n'
                'oSecond:Control := oPush\n'
                'oFirst:Reader := {|g,a,m,s| GUIReader(g,a,m,s)}\n'
                'oSecond:Reader := {|g,a,m,s| GUIReader(g,a,m,s)}\n'
                'oPush:SBlock := {|| nActions++, lPressedDuringAction := oPush:Buffer}\n'
                'AAdd(GetList,oFirst)\n'
                'AAdd(GetList,oSecond)\n'
                'oCheck:Display()\n'
                'oPush:Display()\n'
                'SET EVENTMASK TO 134\n'
                'READ SAVE\n'
                'RETURN {lChecked,nActions,lPressedDuringAction,oPush:Buffer,oPush:HasFocus}\n',
                encoding="ascii",
            )
            program = link(compile_module(source, (), [], ()), BUILTIN_NAMES)
        runtime = Runtime(program, terminal)
        self.assertEqual(runtime.invoke("MAIN", []), [True, 1, True, False, False])

    def test_read_opens_and_closes_a_dropdown_with_pointer_events(self):
        terminal = Terminal()
        terminal.injected_keys.extend((
            GraphicsPointer(22 * 8, 4 * 8, 1, received_at=1.0),
            GraphicsPointer(22 * 8, 4 * 8, 0, received_at=1.1),
            GraphicsPointer(11 * 8, 7 * 8, 1, received_at=1.3),
            GraphicsPointer(11 * 8, 7 * 8, 0, received_at=1.4),
            ("enter", 13),
        ))
        with TemporaryDirectory() as directory:
            source = Path(directory) / "main.prg"
            source.write_text(
                'FUNCTION Main()\n'
                'LOCAL GetList := {}, nValue := 1, oList := ListBox(4,10,9,22,.T.)\n'
                'LOCAL oGet := GetNew(4,10,{|v| IIf(v == NIL,nValue,nValue := v)},"nValue")\n'
                'oList:AddItem("Alpha","A")\n'
                'oList:AddItem("Beta","B")\n'
                'oGet:Control := oList\n'
                'oGet:Reader := {|g,a,m,s| GUIReader(g,a,m,s)}\n'
                'AAdd(GetList,oGet)\n'
                '@ 7,10 SAY "under list"\n'
                'SET EVENTMASK TO 134\n'
                'READ SAVE\n'
                'RETURN {nValue,oList:Value,oList:IsOpen,oList:HasFocus}\n',
                encoding="ascii",
            )
            program = link(compile_module(source, (), [], ()), BUILTIN_NAMES)
        runtime = Runtime(program, terminal)
        self.assertEqual(runtime.invoke("MAIN", []), [2, 2, False, False])
        self.assertEqual(terminal.save(7, 10, 7, 19)[::2], "under list")

    def test_read_drags_list_thumb_with_a_press_only_mouse_mask(self):
        terminal = Terminal()
        terminal.injected_keys.extend((
            GraphicsPointer(20 * 8, 5 * 8, 1, received_at=1.0),
            GraphicsPointer(20 * 8, 6 * 8, 1, received_at=1.1),
            GraphicsPointer(43 * 8, 9 * 8, 1, received_at=1.2),
            GraphicsPointer(43 * 8, 9 * 8, 0, received_at=1.3),
            ("enter", 13),
        ))
        with TemporaryDirectory() as directory:
            source = Path(directory) / "main.prg"
            source.write_text(
                'FUNCTION Main()\n'
                'LOCAL GetList := {}, nChoice := 2, oList := ListBox(4,5,11,20), n\n'
                'LOCAL oBar := ScrollBar(4,11,20)\n'
                'LOCAL oGet := GetNew(4,5,{|v| IIf(v == NIL,nChoice,nChoice := v)},"nChoice")\n'
                'oList:VScroll := oBar\n'
                'FOR n := 1 TO 22\n'
                '   oList:AddItem("Line "+Str(n,2))\n'
                'NEXT\n'
                'oBar:Total := 17\n'
                'oGet:Control := oList\n'
                'oGet:Reader := {|g,a,m,s| GUIReader(g,a,m,s)}\n'
                'AAdd(GetList,oGet)\n'
                'SET EVENTMASK TO 130\n'
                'READ SAVE\n'
                'oList:Scroll(-3073)\n'
                'RETURN {nChoice,oList:Value,oList:Buffer,oList:TopItem,oBar:Current,oBar:ThumbPos,MLeftDown()}\n',
                encoding="ascii",
            )
            program = link(compile_module(source, (), [], ()), BUILTIN_NAMES)
        runtime = Runtime(program, terminal)
        self.assertEqual(runtime.invoke("MAIN", []), [2, 2, 2, 8, 8, 3, False])
        self.assertEqual(runtime.event_mask, 130)
        self.assertEqual(terminal.save(5, 6, 5, 12)[::2], "Line  8")
