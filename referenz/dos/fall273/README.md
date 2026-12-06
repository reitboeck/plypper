# Case 273 · CLIPPER.LIB · Mouse position, bounds and visibility

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The probe queries `MPresent()`, `MLeftDown()` and `MRightDown()` and checks the initial position and visibility. It then verifies the previous-state return value of `MSetCursor()` and reads the pointer position through `MRow()` and `MCol()` after several `MSetPos()` calls. The text cursor is logged separately.

The comparison covers integer positions, omitted or invalid coordinates, clipping to the screen, a smaller rectangle set by `MSetBounds()`, reversed bounds, and resetting to the full screen. Plypper reports the virtual text-mode mouse in headless mode as well. A separate unit test injects mouse events and checks the position and button state reported through the same functions. [CA-Clipper reference for MSetBounds()](https://www.itlnet.net/programming/program/Reference/c53g01c/ng76873.html)

Run `python3 referenz/programm.py fall273` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
