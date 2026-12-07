# Case 306 · GRECT

`GRECT(nX1,nY1,nX2,nY2[,lFill,nColor,nMode])` draws a rectangle including both corners. `LLG_FILL` fills the area. `LLG_FRAME`, an omitted fifth argument, and `NIL` select the frame. The DOS comparison covers reversed corners, VGA clipping, all four drawing modes, and reuse of the last color and drawing mode.

In XOR mode the overlapping edges of a one-row frame cancel each other. A single-column frame leaves only its endpoints visible. A one-pixel rectangle drawn with `LLG_FILL` changes the pixel once.

```sh
python3 referenz/programm.py fall306
python3 referenz/programm.py --dos fall306
```

[Light Lib GRECT reference](https://harbour.github.io/ng/c53g01c/ng59216.html) · [Case 305](../fall305/README.md)
