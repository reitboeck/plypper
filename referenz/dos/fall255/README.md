# Case 255 · CLIPPER.LIB · GET and MENU state

[Deutsch](README.de.md) · [CA-Clipper library coverage](../../../docs/referenz/ca-clipper.md)

The test checks `GetActive()`, `ReadVar()`, `ReadUpdated()` and its ten-character spelling `ReadUpdate()`. It records the active GET and change flag during `WHEN`, `VALID`, and a `SET KEY` callback. Array GETs report their evaluated subscripts, including multidimensional references. The test also starts `ReadModal()` at a specified GET and checks `ReadVar()` inside `MENU TO`.

A nested READ restores the outer `GetActive()` value. `ReadVar()` retains the last GET name after READ. `MENU TO` restores the previous name after the menu ends. The `WHEN` and `VALID` callbacks preserve the surrounding change flag when a nested READ changes it. [CA-Clipper ReadVar reference](https://harbour.github.io/doc/clc53.html#readvar)

Run `python3 referenz/programm.py fall255` against the recording. Add `--dos` to rerun the original.
