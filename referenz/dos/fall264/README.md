# Case 264 · CLIPPER.LIB · Restoring status rows in custom GET readers

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program starts two nested `ReadModal()` calls with separate status rows and custom readers. Each call clears its row in the standard color and saves the cleared cells. If no status color was supplied, the reader receives the first SET COLOR pair in its message descriptor.

`ShowGetMsg()` writes the current GET message into that area. `EraseGetMsg()` and its ten-character alias `EraseGetMs()` restore the saved cells for the active READ, even after the reader clears the message property and overwrites the row. The comparison checks the saved cursor position, individual VGA attributes, neighboring cells and restoration of the outer READ's state.

The last two runs exercise `READ SAVE MSG AT` with an explicit `MSG COLOR` and `READ MSG AT` with the default color. They verify the reader receives the same descriptor as with `ReadModal()` and that only `READ SAVE` retains the GetList.

Run `python3 referenz/programm.py fall264` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
