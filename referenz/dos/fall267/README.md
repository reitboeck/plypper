# Case 267 · CLIPPER.LIB · Validating checkbox and push-button GETs

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The probe calls `GUIPreValidate(oGet, oControl [, aMessage])` and `GUIPostValidate(oGet, oControl [, aMessage])` using the control obtained from `Get:Control`. It also calls the ten-character exports `GuiPreVali()` and `GuiPostVal()`.

A checkbox exercises accepted and rejected WHEN and VALID blocks, `ReadKill()` in both phases, Escape, and an invalid WHEN return. The probe checks the value sent to VALID, the control buffer after VALID changes the bound value, the updated flag, the exit state, and the cursor position.

An ordinary READ exercises the same validation through a checkbox, including re-entering the field after VALID rejects the first attempt. A separate call checks a push button with no VALID block.

Run `python3 referenz/programm.py fall267` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
