# Case 282 · CLIPPER.LIB · Mouse state and double-click threshold

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program compares `MDblClk()` with omitted arguments, valid values, fractional milliseconds, and values beyond the supported range. `MSaveState()` returns an opaque character string. After changing the pointer position, visibility, and bounds, `MRestState()` restores them. The program checks the restored bounds by moving the pointer past both corners. The double-click threshold is a separate setting.

The DOS state payload belongs to its mouse driver. Plypper uses its own snapshot format. The comparison checks the observable state within each runtime. The Python tests additionally check timed left and right double-click events through `Inkey()` and verify that `NextKey()` leaves the event pending.

Run `python3 referenz/programm.py fall282` to compare against the recording. Add `--dos` for a fresh CA-Clipper comparison.
