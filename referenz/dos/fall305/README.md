# Case 305 · GLINE

`GLINE(nX1,nY1,nX2,nY2[,nColor,nMode])` draws a line in VGA pixel coordinates. The comparison reads pixels in both directions for shallow and steep lines. It covers axis-aligned lines, negative coordinates, and the bottom-right screen edge. `GSETCLIP()` hides pixels outside the bounds and preserves the original line's pixel pattern.

For sloped lines the DOS driver applies the drawing operation twice to the starting pixel, leaving that pixel unchanged in XOR mode. `GMODE()` returns the last color and mode across a switch to text mode and back to VGA. The test distinguishes omitted arguments from explicit `NIL`.

```sh
python3 referenz/programm.py fall305
python3 referenz/programm.py --dos fall305
```

[Light Lib GLINE reference](https://harbour.github.io/doc/clc53.html#gline) · [Case 304](../fall304/README.md) · [Case 306](../fall306/README.md)
