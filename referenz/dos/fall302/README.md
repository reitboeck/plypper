# Case 302 · Compressed Windows bitmaps with RLE4 and RLE8

Plypper decodes Windows BMPs stored as `BI_RLE4` or `BI_RLE8`. The test covers encoded runs, word-aligned literal runs, end-of-line and end-of-bitmap markers, and deltas that skip pixels and rows. Skipped pixels use palette index 0. The decompressed image is limited to 16,777,216 pixels.

The tested CA-Clipper 5.3 Intl. setup with `LLIBG.LIB` interprets the RLE command bytes in the fixtures as pixel data. The DOS output is recorded in `RESULT.TXT`. The Plypper expectation takes the pixels from the corresponding uncompressed files in the same DOS run. This checks that `RAW4.BMP` and `RLE4.BMP` render identically in Plypper, as do `RAW8.BMP` and `RLE8.BMP`.

```sh
python3 referenz/programm.py fall302
python3 referenz/programm.py --dos fall302
```

[Windows bitmap compression](https://learn.microsoft.com/en-us/windows/win32/gdi/bitmap-compression) · [Case 301](../fall301/README.md)
