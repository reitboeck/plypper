# Case 259 · CLIPPER.LIB · Applying keys to a text GET

[Deutsch](README.de.md) · [CA-Clipper library coverage](../../../docs/referenz/ca-clipper.md)

The program calls `GetApplyKey()` on an existing text GET. It checks cursor movement, word commands, insert and overstrike, the undo key, escape, and a CP437 character. Navigation and completion keys set the exit states defined in `GETEXIT.CH`. `SET CONFIRM` determines whether filling the last character position sets `GE_ENTER`.

The fixture checks the edit buffer, position, change flag, exit state, and bound value after each operation. It also checks the ten-character spelling `GetApplyKe()` and the DOS diagnostic for an invalid receiver. [CA-Clipper GetApplyKey reference](https://harbour.github.io/ng/c53g01c/ng4fcb8.html)

Run `python3 referenz/programm.py fall259` against the recording. Add `--dos` to rerun the original.
