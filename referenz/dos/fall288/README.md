# Case 288 · CLIPPER.LIB · Drop-down ListBox

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program compares the cells and hit codes of a drop-down list in its closed and open states. Choosing an item changes the header. Closing the list restores the cells beneath the expanded area. The DOS test sends click codes through `GUIApplyKey()` and checks numeric and character bindings through `GUIReader()`.

A Python regression test sends pointer press and release events through `READ` and checks that choosing an item closes the list and restores the underlying text.

Run `python3 referenz/programm.py fall288` to compare against the recording. Add `--dos` for a fresh CA-Clipper comparison.
