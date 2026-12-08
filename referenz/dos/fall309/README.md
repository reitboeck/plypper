# Case 309 · GELLIPSE

`GELLIPSE()` draws circles, ellipses, and sectors in VGA pixel coordinates. Angles increase counterclockwise from the right edge. The comparison covers whole shapes, sectors that cross zero, wide sectors, and equal angles. An equal start and end angle above zero draws a radial line. Radii below two pixels produce no drawing. Negative radii are treated as absolute values.

The test reads the 3-D sides, outlines, clipping, and pixels after repeated XOR. An omitted style selects the outline, while explicit `NIL` selects the fill. For the tested whole ellipses with `LLG_FILL` and zero depth, DOS draws the fill color up to the edge.

```sh
python3 referenz/programm.py fall309
python3 referenz/programm.py --dos fall309
```

[Light Lib GELLIPSE reference](https://harbour.github.io/doc/clc53.html#gellipse) · [Case 310](../fall310/README.md)
