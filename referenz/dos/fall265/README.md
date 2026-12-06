# Case 265 · CLIPPER.LIB · READ state through ReadStats()

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

`ReadStats(nSlot [, xNewValue])` returns the previous value of one of the 15 GET system slots. Passing a second argument also writes the slot, including when its value is NIL. The probe checks initialization, invalid indexes, and the shared state exposed by `ReadUpdated()`, `ReadFormat()`, `ReadKill()` and `GetActive()`.

| Slots | Values |
| --- | --- |
| 1–3 | Change flag, format block, and stop flag |
| 4–7 | Top and bottom bounce flags, previous exit code, and previous GET position |
| 8–9 | Active GET and the raw slot reserved for the read variable name. `ReadVar()` maintains its name separately. |
| 10–11 | Name and line of the procedure that started the READ |
| 12–14 | Target GET, hit code, and current GET position |
| 15 | Text-mode status row saved by the READ |

The custom text readers inspect these values after moving up at the first GET, during a SET KEY callback, and across a nested `ReadModal()`. Another check writes the shortcut target and leaves the GET with `GE_SHORTCUT`. The test also writes the saved status buffer and calls `EraseGetMsg()` to restore it.

Run `python3 referenz/programm.py fall265` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
