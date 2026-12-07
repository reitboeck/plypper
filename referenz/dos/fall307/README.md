# Case 307 · GFRAME

`GFRAME()` draws a 3-D frame in VGA pixel coordinates. Three arguments specify the background, light and dark edge colors. Each color can be a VGA palette index or an RGB array. `LLG_FILL`, `NIL`, and an omitted style fill the frame. `LLG_FRAME` draws the edges and leaves the area between the inner edges open.

The DOS comparison covers swapped corners, unequal and overlapping widths, zero widths, clipping, and all four drawing modes. The original applies the right width to the left inset and the left width to the right inset. `GMODE()` reports the last drawing mode. Two identical XOR calls restore the previous image.

```sh
python3 referenz/programm.py fall307
python3 referenz/programm.py --dos fall307
```

[Light Lib GFRAME reference](https://harbour.github.io/ng/c53g01c/ng5432e.html) · [Case 306](../fall306/README.md) · [Case 308](../fall308/README.md)
