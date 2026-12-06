# Case 283 · CLIPPER.LIB · Standalone CheckBox

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program constructs a text-mode check box with `CheckBox()` and checks its default properties, display, and hit areas. The body and caption can be positioned independently. Moving the body leaves the caption at its current coordinates until `CapRow` and `CapCol` are assigned.

The comparison records the screen cells and the states seen by `FBlock` and `SBlock` while setting, toggling, and clearing focus. A standalone check box is also attached to a `GetNew()` object and edited through `GUIReader()`. The test checks the resulting value and `Updated()`.

Run `python3 referenz/programm.py fall283` to compare against the recording. Add `--dos` for a fresh CA-Clipper comparison.
