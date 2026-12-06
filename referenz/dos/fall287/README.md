# Case 287 · CLIPPER.LIB · Standalone ListBox

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program constructs a visible list with `ListBox()`, adds text and data, and compares lookup, insertion, deletion, and replacement. It checks case-sensitive, prefix, and exact lookup, including wraparound. The trace records how selection affects `Value`, `Buffer`, and the first visible item in numeric and character modes.

The screen comparison checks focus colors, the caption, hit codes, and focus and state callbacks. In the tested DOS call, `SetData()` leaves the data in place. `SetItem()` replaces the text/data pair.

Run `python3 referenz/programm.py fall287` to compare against the recording. Add `--dos` for a fresh CA-Clipper comparison.
