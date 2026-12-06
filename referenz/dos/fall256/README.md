# Case 256 · CLIPPER.LIB · READ format blocks

[Deutsch](README.de.md) · [CA-Clipper library coverage](../../../docs/referenz/ca-clipper.md)

The test checks `ReadFormat()` both as an accessor and as a setter that returns the previous value. It exercises `SET FORMAT TO`, `CLOSE FORMAT`, explicit `NIL`, and a user-defined format block. The format runs at entry to `READ` or `ReadModal()`. The GET callbacks see `NIL` for the format during an active read, and the previous format is restored afterward.

Direct `ReadModal()` returns the logical change flag and keeps the supplied GetList. With an empty list, it still evaluates the format, returns `.F.`, and preserves `Updated()`. The covered direct profile uses standard text GETs and an optional starting position. [CA-Clipper ReadFormat reference](https://harbour.github.io/doc/clc53.html#readformat)

Run `python3 referenz/programm.py fall256` against the recording. Add `--dos` to rerun the original.
