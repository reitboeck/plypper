# Case 297 · Switching between text and VGA

CA-Clipper 5.3 Intl. linked with `LLIBG.LIB` and Plypper run the same program. `SET VIDEOMODE TO 18` switches to 640 × 480 pixels with a 30 × 80 text grid. An actual mode change clears the display in the tested DOS setup and retains the logical cursor. Selecting the active mode again preserves the displayed content. Returning to mode 3 selects 25 × 80 text cells.

The comparison records `Set(40)`, the text and physical dimensions, the cursor, and pixel colors reported by `GGetPixel()` before and after text output in VGA mode, including text on row 28. Plypper sends the VGA raster to the IDE text panel. It renders text with the project's CP437 font. Glyph pixels can differ from a DOS ROM font. The comparison uses shared glyphs and checks foreground, background and cleared pixels.

The case covers the mode transitions and pixel reads. VGA bitmap controls and the Light Lib graphical snapshot format remain open.

```sh
python3 referenz/programm.py fall297
python3 referenz/programm.py --dos fall297
```

[CA-Clipper 5.3 SET VIDEOMODE reference](https://harbour.github.io/ng/c53g01c/ngf2963.html) · [Case 298](../fall298/README.md)
