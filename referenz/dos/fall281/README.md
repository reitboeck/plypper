# Case 281 · CLIPPER.LIB · Menu shortcuts and status messages

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program compares `IsShortCut()` and `IsQuick()`, including the action order, menu selection, and optional ID passed by reference. It checks nested menus, duplicate shortcuts when the first item is disabled, an action with ID zero, and the `BASE/1004` error produced by a shortcut bound directly to an enabled top-bar item.

A `SET KEY` callback inside `MenuModal()` calls `ShowMsg()` to clear and redisplay the active item's status text. The program compares the cells and attributes with an explicit color and with the current standard color.

Run `python3 referenz/programm.py fall281` to compare against the recording. Add `--dos` for a fresh CA-Clipper comparison.
