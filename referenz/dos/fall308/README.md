# Case 308 · GPOLYGON

`GPOLYGON(aVertices[,lFill,xOutline,xFill,nMode])` draws a closed outline through the vertices `{{x1,y1},{x2,y2},...}`. The comparison uses the argument order observed in CA-Clipper 5.3 under DOS. The manual lists the mode as the third argument. The test records the output of both calling conventions. [Light Lib GPOLYGON reference](https://harbour.github.io/doc/clc53.html#gpolygon)

The function draws the fill before the outline. The comparison covers concave and self-intersecting polygons, clipping, slope rounding, short and invalid vertex lists, RGB colors, and XOR. An omitted mode reuses the last global drawing mode. An explicit mode applies to that polygon call. `GMODE()` still reports the previous global mode afterward.

```sh
python3 referenz/programm.py fall308
python3 referenz/programm.py --dos fall308
```

[Case 307](../fall307/README.md)
