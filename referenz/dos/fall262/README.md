# Case 262 · CLIPPER.LIB · Custom text GET readers

[Deutsch](README.de.md) · [CA-Clipper library coverage](../../../docs/referenz/ca-clipper.md)

The program installs reader blocks through `Get:Reader` and delegates editing to `GetReader()`. It checks the active GET, list, and message descriptor passed to the block. The test covers Tab, a skipped `WHEN`, Ctrl+Home, `READ SAVE`, and `ReadModal()` with a starting position.

A separate run calls `ReadModal(aGetList, nStart, NIL, nRow, nLeft, nRight, cColor)` to display `Get:Message` in a text status row. The comparison checks the text and VGA attributes during editing and after the message area is cleared.

Run `python3 referenz/programm.py fall262` against the recording. Add `--dos` to rerun the original.
