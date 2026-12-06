# Case 272 · CLIPPER.LIB · TBReader and the TBrowse key dictionary

[Deutsch](README.de.md) · [CA-Clipper library support](../../../docs/referenz/ca-clipper.md)

The program delegates from a custom GET reader to `TBReader()` and navigates a two-record DBF. `TBrowse:SetKey()` installs three local handlers. One consumes a key, one passes it to the GET system's SET KEY handler, and one leaves the browse with the Escape exit state. The probe also removes a handler, installs a default handler for unused keys, and calls `TBrowse:ApplyKey()` directly. [CA-Clipper reference for the TBrowse key dictionary](https://www.itlnet.net/programming/program/reference/c53g01c/ng160f9b.html)

The comparison checks the DBF record position, WHEN and VALID, the restored AutoLite setting, and the status row during and after READ. The test samples the record after the first navigation key. The DOS browse can execute a queued callback during an intermediate stabilization step. Plypper's built-in browse paints the visible area in one pass.

Run `python3 referenz/programm.py fall272` to compare against the recording. Add `--dos` to run a fresh CA-Clipper comparison.
