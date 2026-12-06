# Case 266 · CLIPPER.LIB · READ format and stop services

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

`__SetFormat()`, also exported as `__SetForma()`, installs a format code block. A missing argument or a non-block value clears it. The comparison checks that the block runs before READ and becomes available again when READ returns.

A SET KEY callback calls `__KillRead()` while editing the first of two GETs. The probe checks the exit code, the assigned text, the updated flag, the retained GetList and a second READ of the same fields. It also checks the state during ordinary WHEN and VALID blocks and the cursor position for an empty GetList.

Run `python3 referenz/programm.py fall266` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
