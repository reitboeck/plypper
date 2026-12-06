# Case 261 · CLIPPER.LIB · Reading one text GET

[Deutsch](README.de.md) · [CA-Clipper library coverage](../../../docs/referenz/ca-clipper.md)

The program calls `GetReader()` directly on a text GET. It checks that a failed `VALID` resumes editing and that Escape restores the original value. A rejected `WHEN` and a field with no editable characters preserve the pending key. The test also checks the GET focus, cursor, exit state, `Updated()`, and cancellation through a `SET KEY` block.

Run `python3 referenz/programm.py fall261` against the recording. Add `--dos` to rerun the original.
