# Case 257 · CLIPPER.LIB · Creating text GET objects

[Deutsch](README.de.md) · [CA-Clipper library coverage](../../../docs/referenz/ca-clipper.md)

`GetNew()` creates a GET object with a variable binding, name, picture, and four-part color specification. The test checks that creation leaves the display, cursor, and binding block alone. It then verifies display, focus colors, editing, and assignment to the bound variable.

The fixture checks omitted coordinates and names, an unbound GET, default and explicit colors, and a numeric GET without a picture. The screen comparison includes both text and VGA attributes.

Run `python3 referenz/programm.py fall257` against the recording. Add `--dos` to rerun the original.
