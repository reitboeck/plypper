# Case 253 · CLIPPER.LIB · File and NUL device modes

[Deutsch](README.de.md) · [CA-Clipper library coverage](../../../docs/referenz/ca-clipper.md)

The test checks `FSetDevMode()` and the ten-character spelling `FSetDevMod()` on a disk file, redirected standard output, and invalid or closed handles. These cases report mode `FD_BINARY` (1) and preserve `FError()`. It also compares the bytes in `PAYLOAD.BIN`, including NUL, CRLF, Ctrl+Z, and a CP437 byte.

`FOpen("NUL.BIN")` and `FCreate("NUL")` use the DOS null device. Reads return EOF, writes consume the supplied bytes, and the reported mode is `FD_TEXT` (2). A mode query preserves `FError()`. Passing a mode clears `FError()` for the device.

Run `python3 referenz/programm.py fall253` against the recording. Add `--dos` to rerun the original.
