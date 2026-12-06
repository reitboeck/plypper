# Case 284 · CLIPPER.LIB · Standalone PushButton

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program constructs a text-mode button with `PushButton()` and compares its defaults, normal and focused display, and hit areas. It checks both the one-line delimiter style and the three-line border style, including the accelerator and the screen cell attributes.

`Select()` triggers the state block while the focused button's buffer is true and then releases the button. With a numeric key argument, repeated key events and the first different event are consumed before the callback runs. The program also compares Enter, Space, and Escape for a standalone button attached to a GET with `GUIReader()`, plus a click code passed to `GUIApplyKey()`.

The Python regression test sends press and release events through `READ`. It checks that clicking the check-box caption toggles its value and that clicking the push button transfers focus and triggers its state block once.

Run `python3 referenz/programm.py fall284` to compare against the recording. Add `--dos` for a fresh CA-Clipper comparison.
