# Case 328 · Flipper fonts, outlines and chart rasters

The case records all color indexes in each region in row order. The chart uses the polynomial data series from case 132 and covers the entire 320 × 200 screen.

| Region | Pixels differing | Finding |
| --- | ---: | --- |
| 8-pixel font | 0 / 714 | Baseline moved by one row. |
| 14-pixel font | 124 / 882 | Compare baseline placement and glyph shapes separately. |
| 16-pixel font | 100 / 966 | Compare baseline placement and glyph shapes separately. |
| Circles | 16 / 1,296 | Compare outline transitions at radii 4 and 11. |
| Ellipses | 8 / 1,274 | Compare outline transitions at radii 11 × 7. The 5 × 3 ellipse matches. |
| Chart | 1,952 / 64,000 | Isolate the frame and axis scaling, then compare the curve and markers. |

```sh
python3 referenz/programm.py fall328
python3 referenz/programm.py --dos fall328
```
