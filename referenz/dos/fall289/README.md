# Case 289 · CLIPPER.LIB · ScrollBar and ListBox scrolling

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program compares vertical and horizontal `ScrollBar()` objects, their screen cells and hit codes, calculated and explicit thumb positions, and the callback during `Update()`. The `BUTTON.CH` constants identify arrows, page areas, and the thumb.

With a vertical scroll bar attached to `ListBox:VScroll`, selection updates the first visible item. Line and page scrolling change the viewport while retaining the selected item. The test exercises direct calls and click codes passed through `GUIApplyKey()`. Thumb dragging is covered by [Case 290](../fall290/README.md).

Run `python3 referenz/programm.py fall289` to compare against the recording. Add `--dos` for a fresh CA-Clipper comparison.
