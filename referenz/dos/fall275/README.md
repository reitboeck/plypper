# Case 275 · CLIPPER.LIB · RadioGroup and PushButton clicks

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The probe checks the radio group's frame, the areas of its radio buttons, and the space between buttons. It then applies click and double-click codes through `GUIApplyKey()` and compares the selected item, bound variable, exit state, and target GET.

The push-button checks cover its hit area, direct clicks with and without focus, and transfer from a radio group to the button during `READ SAVE`. The state block sees the button's buffer set while it runs, and the buffer clears when the action finishes. The DOS test provides buffered keyboard input for the original push button's wait loop. It exercises the state transitions with synthetic input.

Run `python3 referenz/programm.py fall275` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
