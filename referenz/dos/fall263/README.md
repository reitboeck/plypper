# Case 263 · CLIPPER.LIB · Showing GET status messages

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program sets a text GET's message with `@ ... GET ... MESSAGE`. It verifies that the GET is already in GetList when the message expression runs. A separate check shows a checkbox's `MESSAGE`.

`ShowGetMsg(oGet, aMessage)` draws the message centered in the text-mode status row and truncates it to the available width. The test compares return values, the cursor position, characters, and VGA attributes for explicit and default colors. It also checks blank messages, inactive and malformed descriptors, a missing GET, and the last screen column.

`EraseGetMsg()` outside `ReadModal()` restores the last saved screen cursor position. The displayed cells stay visible. [Case 264](../fall264/README.md) tests restoring the status area during a READ.

Run `python3 referenz/programm.py fall263` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
