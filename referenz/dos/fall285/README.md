# Case 285 · CLIPPER.LIB · Standalone RadioButto

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program creates an individual radio button with `RadioButto()` and checks constructor defaults, data, caption position, and accelerator handling. The body and caption both return the client hit code. With no explicit data, the caption supplies the value with its accelerator marker removed.

The screen comparison checks the body and caption colors, the selected mark, and the states seen by focus and state callbacks. `Select()` changes the button's buffer before the state callback. `Display()` or a focus change updates the visible mark.

Run `python3 referenz/programm.py fall285` to compare against the recording. Add `--dos` for a fresh CA-Clipper comparison.
