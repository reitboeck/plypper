# Case 313 · GFNTLOAD, GFNTSET, and GFNTERASE

`GFNTLOAD()` loads 8×16 FND fonts and monochrome Windows 2.0 and 3.0 FNT raster fonts. It returns a font array with metadata and a handle. `GFNTSET()` selects an FND font for VGA terminal text and returns its previous row bounds. The row numbering starts at one. `LLG_FNT_ROM` selects the built-in font. `GFNTERASE()` releases a loaded font.

`GWRITEAT()` accepts an FND or proportional FNT font directly and can measure its width without drawing. The comparison covers bold, italic, and the underline option. The underline option leaves the tested DOS raster font unchanged. The three font files are synthetic fixtures with simple bit patterns.

```sh
python3 referenz/programm.py fall313
python3 referenz/programm.py --dos fall313
```

[Light Lib GFNTLOAD reference](https://harbour.github.io/doc/clc53.html#gfntload) · [Microsoft FNT format description](https://ftp.zx.net.nz/pub/Patches/ftp.microsoft.com/MISC/KB/en-us/65/123.HTM)
