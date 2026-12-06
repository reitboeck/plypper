# Case 258 · CLIPPER.LIB · Direct GET prevalidation and postvalidation

[Deutsch](README.de.md) · [CA-Clipper library coverage](../../../docs/referenz/ca-clipper.md)

The program calls `GetPreValidate()` and `GetPostValidate()` directly after initializing the READ abort flag. It covers both the full and ten-character names, the optional message argument, `WHEN` rejection, and the change flag around callbacks. `GetPostValidate()` assigns the edited value before `VALID`. Escape skips assignment and the callback. `ReadKill()` and `CLEAR GETS` set the GET exit state to `GE_ESCAPE`.

For an invalid date, the routine preserves the edit buffer and the bound date. With the scoreboard enabled, the acknowledgement key stays in the buffer. The fixture also compares diagnostic codes for invalid GET objects and a nonlogical `WHEN` result. The tests use standard text GETs. [CA-Clipper GetPostValidate reference](https://harbour.github.io/ng/c53g01c/ng512fb.html)

Run `python3 referenz/programm.py fall258` against the recording. Add `--dos` to rerun the original.
