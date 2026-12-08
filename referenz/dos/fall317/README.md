# Case 317 · CLIPPER.LIB · INKEY with delayed BIOS keystrokes

[Deutsch](README.de.md) · [CA-Clipper library coverage](../../../docs/referenz/ca-clipper.md)

The DOS runner sends `q`, Right, `x`, `y`, and `Z` through the BIOS keyboard buffer on successive timer ticks. The first key arrives after the magnitude of the negative delay has elapsed. A single negative, `NIL`, or character argument waits for input. A physical key remains readable under a mouse-only mask. A positive timeout returns the next key when it arrives in time. `NextKey()` previews the key without changing `LastKey()`.

Plypper receives the same sequence through terminal input. The Python keyboard tests also check that the negative and one-argument `NIL` forms use blocking input.

Run `python3 referenz/programm.py fall317` against the recording. Add `--dos` to rerun the original.
