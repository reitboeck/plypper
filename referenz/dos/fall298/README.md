# Case 298 · GMODE and the SET VIDEOMODE setting

The original starts in 80 × 50 text. After a VGA round trip it returns to 80 × 25. The test compares the previous settings returned by `Set(40,nMode)`, the eleven elements of `GMode()`, and the `LLIBG.CH` selectors for pixel dimensions, character size and the active mode.

`GMode(nMode)` returns the previous driver information and changes the active driver mode. `Set(40)` reports the last accepted setting. The comparison also checks unsupported mode values and pixel coordinates outside the VGA screen.

```sh
python3 referenz/programm.py fall298
python3 referenz/programm.py --dos fall298
```

[CA-Clipper 5.3 GMODE reference](https://harbour.github.io/ng/c53g01c/ng56062.html) · [Case 297](../fall297/README.md)
