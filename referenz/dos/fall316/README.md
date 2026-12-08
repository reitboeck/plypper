# Case 316 · CLIPPER.LIB · INKEY timeouts and typeahead settings

[Deutsch](README.de.md) · [CA-Clipper library coverage](../../../docs/referenz/ca-clipper.md)

The program records `Inkey()`, `NextKey()`, and `LastKey()` with a positive timeout and several event masks. With an empty buffer and a 0.30-second timeout, `Inkey()` returns 0 after a measurable wait and preserves `LastKey()`. Buffered keystrokes are available under zero, mouse-only, and unknown masks. The two-argument form with an omitted, `NIL`, or character delay polls immediately.

`Set(_SET_TYPEAHEAD, nSize)` returns the previous buffer setting and clears the pending keys, including when the size is unchanged. DOS takes the low 16 bits of the requested size and raises nonzero sizes below 50 to 50. The 53-character `KEYBOARD` string is read in full with a typeahead setting of 50.

Run `python3 referenz/programm.py fall316` against the recording. Add `--dos` to rerun the original.
