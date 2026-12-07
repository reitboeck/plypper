# Case 299 · VGA screen snapshots with SAVESCREEN()

CA-Clipper 5.3 Intl. linked with `LLIBG.LIB` and Plypper save the same partial region and the full VGA raster. The test compares the array metadata and the used bytes of each block for all 16 VGA colors. A half-block glyph also checks the bit order within a byte.

The array starts with rows, columns, maximum pixel lines per block, block count, image height in pixels, and block length. Strings of 20,488 bytes follow, ending with a separate `NIL` element. Each block starts with three 16-bit values for pixel width, pixel lines, and a zero value. Each scanline then holds four color planes in 8, 4, 2, 1 order. The comparison files contain the headers and populated planes. Plypper zero-fills unused bytes, which can retain previous memory contents under DOS.

`RESTSCREEN()` can move a region and clip it to the destination rectangle. The test also covers `SAVE SCREEN` and `RESTORE SCREEN` with the internal buffer and with a variable. Restoring the internal buffer also restores the saved cursor position. In text mode, a snapshot consists of character and attribute pairs.

```sh
python3 referenz/programm.py fall299
python3 referenz/programm.py --dos fall299
```

[CA-Clipper 5.3 guide to screen management](https://harbour.github.io/ng/c53g01c/ng5ad22.html) · [Case 300](../fall300/README.md)
