# Case 304 · GSETCLIP and GPUTPIXEL

`GSETCLIP(nLeft,nTop,nRight,nBottom)` sets an inclusive rectangle in pixel coordinates and returns the previous four values. The test checks the original order and values when bounds are reversed or extend beyond the screen. A call without four numeric arguments reads the current bounds. Switching back to VGA resets the rectangle to the screen.

The rectangle clips bitmap output, `GPUTPIXEL()`, and `CLS` at pixel boundaries. In the tested DOS driver, VGA text glyphs that overlap the rectangle are drawn in full. `GPUTPIXEL()` uses the `LLG_MODE_SET`, `LLG_MODE_AND`, `LLG_MODE_OR`, and `LLG_MODE_XOR` modes. The last drawing mode survives video mode changes and is available through `GMODE()`.

```sh
python3 referenz/programm.py fall304
python3 referenz/programm.py --dos fall304
```

[Light Lib GSETCLIP reference](https://harbour.github.io/ng/c53g01c/ng59f75.html) · [Light Lib GPUTPIXEL reference](https://harbour.github.io/doc/clc53.html#gputpixel) · [Case 303](../fall303/README.md)
