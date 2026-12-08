# Case 310 · GWRITEAT

`GWRITEAT()` draws transparent text at a pixel position in VGA mode. The font has an eight-pixel advance per character. The return value counts up to the first null byte and is also available in text mode. `LLG_MODE_NIL` returns the width without drawing and saves the mode for later calls. The four raster operations affect only the foreground pixels.

DOS draws a glyph only when its full width fits within the clipping region. It clips rows of the glyph vertically. The test covers both directions, text at the physical edge, RGB color, omitted arguments, and explicit `NIL`.

Plypper uses the bundled Modern DOS font. In the `font shape` row, nine pixels of the letter `A` differ from the DOS VGA ROM. `RESULT.TXT` and `PLYPPER.TXT` retain the two expected outputs. The other rows match. [Case 313](../fall313/README.md) covers loaded FND and FNT fonts and font styles.

```sh
python3 referenz/programm.py fall310
python3 referenz/programm.py --dos fall310
```

[Light Lib GWRITEAT reference](https://harbour.github.io/ng/c53g01c/ng5cee0.html) · [Case 309](../fall309/README.md)
