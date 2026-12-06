# Case 276 · CLIPPER.LIB · Mouse hits and navigation in TBrowse

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program checks hit codes for headings, separators, cells, footings, and positions outside a rectangular text-mode TBrowse. It records `MRowPos` and `MColPos` alongside the hit codes. [CA-Clipper TBrowse:HitTest() reference](https://www.itlnet.net/programming/program/reference/c53g01c/ng1603ee.html)

`TBMouse()` and the default left-click handler of `TBrowse:ApplyKey()` move to a hit cell. `TBApplyKey()` handles a click outside the active browse that targets a different GET. A mixed READ transfers focus from a checkbox to a browse cell. This changes the visible row and column while keeping the current DBF record until the next movement. The probe checks the resulting record and cell after pressing Down.

Run `python3 referenz/programm.py fall276` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
