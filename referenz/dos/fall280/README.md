# Case 280 · CLIPPER.LIB · READ MENU and MenuModal()

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program uses `MenuModal()` to navigate the bar and nested pull-downs, execute code blocks with the selected `MenuItem`, and return the item ID or `-1` on Escape. It compares the status text and the screen and cursor after the menu closes.

`READ SAVE MENU` and `ReadModal()` continue editing the active GET after a menu action. The trace compares the GET buffer and cursor when opening the menu with Alt+F, clicking the menu bar, and running a shortcut with the pull-down closed. The DOS program supplies the Alt and click codes through `SET KEY` callbacks. A separate runtime test supplies pointer press and release events through the normal READ input path.

Run `python3 referenz/programm.py fall280` to compare against the recording. Add `--dos` for a fresh CA-Clipper comparison.
