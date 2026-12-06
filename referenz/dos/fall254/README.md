# Case 254 · CLIPPER.LIB · Console device modes

[Deutsch](README.de.md) · [CA-Clipper library coverage](../../../docs/referenz/ca-clipper.md)

The program queries and switches the DOS console between `FD_RAW` (1) and `FD_COOKED` (2). The return value is the previous mode. Omitting the mode queries the current setting. Supplying `NIL`, a nonnumeric value, or a numeric selector other than 1 after 16-bit conversion selects cooked mode. The test checks the default handle, word conversion, aliases, and the effect on `FError()`.

The host comparison uses the IDE text panel and verifies the console mode state. The POSIX pseudoterminal test checks bytes written through an open terminal handle in both modes and verifies restoration of the host terminal flags.

Run `python3 referenz/programm.py fall254` against the recording. Add `--dos` to rerun the original.
