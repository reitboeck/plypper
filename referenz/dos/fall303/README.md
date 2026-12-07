# Case 303 · GBMPLOAD and GBMPDISP

`GBMPLOAD(cFile)` loads a BMP or ICO from the program directory, a BML archive with the program's base name, or an explicit path. The array exposes its width and height at `LLG_BMP_X` and `LLG_BMP_Y`. The remaining elements carry internal bitmap data. Loading also works in text mode. A missing named file returns `NIL`.

`GBMPDISP(aImage,nX,nY)` draws the loaded image in VGA mode and returns `NIL`. The comparison covers ICO transparency, truncation of fractional coordinates, the absolute value of negative positions, and clipping at the screen edge. In the tested CA-Clipper 5.3 Intl. build, a filename as the first argument and a numeric fourth argument have no effect on the display. Plypper follows that behavior.

With no filename, `GBMPLOAD()` supplies a 16 × 16 default image. Plypper uses a neutral tile. The comparison checks its dimensions and border.

```sh
python3 referenz/programm.py fall303
python3 referenz/programm.py --dos fall303
```

[Light Lib GBMPLOAD reference](https://harbour.github.io/doc/clc53.html#gbmpload) · [Light Lib GBMPDISP reference](https://harbour.github.io/doc/clc53.html#gbmpdisp) · [Case 304](../fall304/README.md)
