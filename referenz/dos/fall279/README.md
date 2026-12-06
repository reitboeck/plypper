# Case 279 · CLIPPER.LIB · TopBarMenu, PopUpMenu, and MenuItem

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program creates a menu bar with `TopBar()` and attaches a pull-down menu built with `PopUp()` and `MenuItem()`. It compares object defaults, item insertion and replacement, selection of enabled items, accelerator and shortcut lookup, and mouse hit codes for entries, borders, and separators.

The screen comparison checks the characters and attributes of normal, highlighted, and disabled entries, including the accelerator and check mark. Closing a pull-down restores the saved region. `BUTTON.CH` supplies the menu separator and hit constants.

Run `python3 referenz/programm.py fall279` to compare against the recording. Add `--dos` for a fresh CA-Clipper comparison.
