# Case 301 · VGA dithering for 8-bit and 24-bit bitmaps

The same program draws uncompressed 8-bit and 24-bit bitmaps as checkbox images in CA-Clipper 5.3 Intl. with `LLIBG.LIB` and in Plypper. The comparison checks all populated plane bytes in three VGA screen snapshots. The synthetic fixtures include gray levels, colors across the RGB range, the last 16 entries of a full source palette, and rows with BMP alignment bytes.

The 8 × 8 dithering pattern follows the bitmap. For a large image, the phase restarts at the beginning of each 16 KiB block read by Light Lib. The 8-bit palette conversion reserves 16 internal slots for VGA colors. With a full source palette, the last 16 colors are mapped into the internal palette. The 24-bit conversion uses the BGR values in each row.

```sh
python3 referenz/programm.py fall301
python3 referenz/programm.py --dos fall301
```

[Light Lib bitmap display](https://harbour.github.io/doc/clc53.html#gbmpdisp) · [Case 302](../fall302/README.md)
