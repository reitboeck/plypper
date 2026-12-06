# Case 286 · CLIPPER.LIB · Standalone RadioGroup

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program builds a group with `RadioGroup()` and adds, inserts, retrieves, and deletes `RadioButto()` objects. It compares hot and cold borders, captions, hit areas, accelerators, focus, navigation with wraparound, and the settings applied by `SetColor()` and `SetStyle()`.

The trace records `Value` and `Buffer` after selections by index and by data. The original retains those fields during insertion and deletion, even when the previous index is outside the shortened list. Separate `GUIReader()` runs check a numeric GET binding and a character GET binding.

Run `python3 referenz/programm.py fall286` to compare against the recording. Add `--dos` for a fresh CA-Clipper comparison.
