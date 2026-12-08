# Case 312 · GSETEXCL

`GSETEXCL(nTop,nLeft,nBottom,nRight[,lPixels])` adds an exclusion region and returns the new count. Coordinates default to text cells. Use `LLM_COOR_GRAPH` for pixels. The test covers overlapping regions and reversed corners.

With no arguments, `GSETEXCL()` returns the count. A positive index reads a region. The tested DOS version repeats the left coordinate in the third element. Zero or a negative argument clears the regions. Setting four coordinates with `GSETCLIP()` or changing video mode also clears them. Calling `GSETCLIP()` without arguments reads the clipping bounds and preserves the regions.

Fills, lines, pixels, bitmaps, and `CLS` skip excluded pixels. `GWRITEAT()` fits the full glyph width into a visible segment. Standard text draws the entire cell when any part is visible. `RESTSCREEN()` also restores the excluded areas in the comparison.

```sh
python3 referenz/programm.py fall312
python3 referenz/programm.py --dos fall312
```

[Light Lib GSETEXCL reference](https://harbour.github.io/ng/c53g01c/ng5ad22.html)
