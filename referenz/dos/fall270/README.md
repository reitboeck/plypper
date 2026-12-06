# Case 270 · CLIPPER.LIB · TBrowse GET exit keys and GET accelerators

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program calls `TBApplyKey(oGet, oBrowse, aGetList, nKey, NIL, aMessage)` and compares its GET exit states and the current database record. Tab, Shift+Tab, Enter, Ctrl+End, and Escape affect the GET. Arrow keys, Page Down, and Ctrl+Home leave the record position unchanged at this entry point. The probe also verifies that SET KEY can consume Tab.

For Alt shortcuts, both `TBApplyKey()` and `GUIApplyKey()` look for an ampersand-marked caption in the GetList, starting after the active field and wrapping at the end. The probe verifies validation of the current and target GET, an explicitly rejected target, and selection of the next GET through `ReadStats(12)`. The comparisons exercise keyboard input with no menu object.

Run `python3 referenz/programm.py fall270` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
