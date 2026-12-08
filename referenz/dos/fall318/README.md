# Case 318 · CLIPPER.LIB · AltD and SET debug state

[Deutsch](README.de.md) · [CA-Clipper library coverage](../../../docs/referenz/ca-clipper.md)

The program is linked without a debugger. The initial value of `Set(_SET_DEBUG)` is false. `AltD()` returns `NIL`, and `Set(_SET_DEBUG, xAction)` returns the previous logical state. Both calls recognize numeric actions 0 and 1 after truncating fractions and taking the low 16 bits. Other tested values leave the state intact.

[Case 319](../fall319/README.md) checks which forms suspend execution with a debugger attached.

Run `python3 referenz/programm.py fall318` against the recording. Add `--dos` to rerun the original.
