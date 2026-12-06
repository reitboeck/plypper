# Case 269 · CLIPPER.LIB · Applying keys to GUI GETs

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The probe passes INKEY codes to `GUIApplyKey(oGet, oControl, aGetList, nKey, NIL, aMessage)` using its ten-character export `GUIApplyKe()`. It records the GET exit state, the bound value, the control buffer, and the update flag.

The checks cover space on a checkbox, Enter and space on a push button, arrow keys and item captions in radio groups, and arrow keys and prefix search in a list box. They distinguish focused and unfocused controls, numeric and character bindings, and the behavior at the ends of the choices. A SET KEY callback verifies that a consumed key leaves the control untouched and a passed-through key reaches it. The probe also tests Escape, Page Up, Ctrl+Home, and Ctrl+End.

Run `python3 referenz/programm.py fall269` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
