# Case 271 · CLIPPER.LIB · GUIReader in a mixed GET list

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program wraps a checkbox's default `Get:Reader`. It delegates once through the saved block and once by calling `GUIReader()` directly. A mixed `READ SAVE MSG AT` checks the active GET, a rejected VALID condition, a checkbox skipped by WHEN, text input in the next GET, and the characters and VGA attributes in the status row. An Escape run verifies that the reader clears focus and restores the status area.

A second form checks numeric list box and radio group bindings after an arrow key and before and after the reader exits. Plypper keeps the existing [Case 93](../fall93/README.md) behavior for a plain READ containing a list box with the default readers. This case uses a status area to exercise the reader behavior of the current DOS run.

Run `python3 referenz/programm.py fall271` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
