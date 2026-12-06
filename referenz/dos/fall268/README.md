# Case 268 · CLIPPER.LIB · Validating selection and TBrowse GETs

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The probe selects the second item through `Get:Control:Select()` on list boxes and radio groups. It records the bound variable, the one-based `Value`, and the `Buffer` before and after `GUIPostValidate()`. A numeric binding receives the selection index. A character binding receives the item's value. One comparison verifies that the assignment distinguishes strings with trailing spaces.

A TBrowse GET exposes the original TBrowse object through `Get:Control`. Postvalidation runs the VALID block and keeps the bound variable and the updated flag unchanged.

Run `python3 referenz/programm.py fall268` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
