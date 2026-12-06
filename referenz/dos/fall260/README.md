# Case 260 · CLIPPER.LIB · Executing a SET KEY block for a GET

[Deutsch](README.de.md) · [CA-Clipper library coverage](../../../docs/referenz/ca-clipper.md)

`GetDoSetKey()` assigns pending edits before calling the block. The callback receives the READ procedure, source line, and `ReadVar()` name. The case checks direct calls outside a READ and callbacks during both `READ` and `ReadModal()`.

The field buffer is refreshed from the bound variable afterward, and the cursor position and change flag are preserved. A logical `.F.` lets `GetApplyKey()` continue with its normal key handling. Other nonlogical returns are treated like `.T.`. The test also checks the shortened name `GetDoSetKe()` and the escape state when a callback ends the READ.

Run `python3 referenz/programm.py fall260` against the recording. Add `--dos` to rerun the original.
