# Case 274 · CLIPPER.LIB · Mouse hits in a GET list

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The DOS program places the mouse with `MSetPos()` and passes left-click and double-click codes directly to `GUIApplyKey()`. It checks hit codes for a checkbox and its caption, list items and borders, and a text GET. It records the current selection, the GET exit state, and the target and hit code exposed by `ReadStats(12)` and `ReadStats(13)`. A rejected target shows that WHEN can prevent the transfer.

During a `READ SAVE` with mouse events enabled, a SET KEY block posts a click on the third list item. The reader moves to the target, selects the clicked item, and continues through the remaining GETs. The comparison uses numeric event codes and does not depend on host pointer timing.

Run `python3 referenz/programm.py fall274` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
