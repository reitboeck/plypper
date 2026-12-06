# Case 252 · CLIPPER.LIB · National messages and responses

[Deutsch](README.de.md) · [CA-Clipper library coverage](../../../docs/referenz/ca-clipper.md)

The local CA-Clipper 5.3 `NATMSGS` module supplies the English messages. The test compares message numbers 1 through 13 byte for byte, including the spaces in the insert-mode indicator and the range prompt. It also checks missing arguments, explicit `NIL`, nonnumeric values, numeric truncation, and reduction to a 16-bit selector. Plypper returns an empty string for selectors outside the message table.

`IsAffirm()` and `IsNegative()` check the first character against the English `Y/N` prompt, case-insensitively. The test covers longer responses, leading spaces, embedded NUL, CP437 characters, and `SET EXACT ON`. `SET DATE GERMAN` changes the date format and leaves the linked message language in effect.

Run `python3 referenz/programm.py fall252` against the recording. Add `--dos` to rerun the original.
