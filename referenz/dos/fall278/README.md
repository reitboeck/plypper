# Case 278 · CLIPPER.LIB · Mouse and caption shortcuts in a text READ

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

In a `READ SAVE` with three text GETs, the current field's `VALID` blocks one click and the target field's `WHEN` blocks the next. A click on the target caption then transfers focus. The program records the hit code, target index, exit state, current GET, and committed values. A second READ with keyboard events only reaches the same target via Alt+G.

The program uses queued keys and `SET KEY` callbacks to pass mouse and shortcut codes to `GetApplyKey()` during the READ, with `NIL` in the menu argument.

Run `python3 referenz/programm.py fall278` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
