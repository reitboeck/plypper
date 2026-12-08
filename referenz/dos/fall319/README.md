# Case 319 · CLIPPER.LIB · Stopping at AltD calls and the Alt+D key

[Deutsch](README.de.md) · [CA-Clipper library coverage](../../../docs/referenz/ca-clipper.md)

The DOS program is compiled with `/B` and linked with the real-mode debugger `CLDR.LIB`. The BIOS replay supplies Alt+D while disabled, Alt+D after `Set(_SET_DEBUG, 1)`, and F5 to resume each stop. The same key reaches the application when debugging is disabled. A standalone F5 also reaches the application while debugging is enabled. The F5 presses after `AltD()`, `AltD(NIL)`, `AltD("ignored")`, and `AltD(2)` resume the debugger, and the program reads the following application keys.

The Plypper replay compares the seven output lines and checks five debugger stops at their source lines. It also checks that a source breakpoint is skipped while `AltD(0)` is in effect. The IDE adapter test checks the stop and continuation of an `AltD()` call through Debug Adapter Protocol.

Run `python3 referenz/programm.py fall319` against the recording. Add `--dos` to rerun the original.
