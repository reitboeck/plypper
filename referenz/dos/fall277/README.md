# Case 277 · CLIPPER.LIB · Mouse positioning in text GETs

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program compares the caption created by `@ … GET … CAPTION`, its screen cells and accelerator attribute, and changes to `Get:CapRow` and `Get:CapCol`. The accelerator marker `&` is hidden on screen and counts toward the caption hit area. `Get:HitTest()` distinguishes the caption, the visible field, and a miss.

The probe sets the mouse coordinates and calls `GetApplyKe()` with click and double-click codes. A click on a fixed `PICTURE` character selects the next editable position. The scrolling GET uses the clicked column relative to the field origin. Clicks on the active caption or outside the field keep the edit position. A `SET KEY` handler can consume the click.

Run `python3 referenz/programm.py fall277` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
