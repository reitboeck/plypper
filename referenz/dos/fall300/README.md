# Case 300 · Bitmap controls in VGA mode

The comparison reads CheckBox, PushButton, and drop-down ListBox pixels with `GGETPIXEL()`. It checks both checkbox states, missing files, default bitmaps, the push button's focused and pressed states, and its size and `BMPOFF` and `CAPOFF` offsets. The drop-down bitmap is checked before, during, and after opening. A 16 × 16 color ICO fixture checks transparency over a blue background.

`ON.BMP`, `OFF.BMP`, `ICON.ICO`, and `CHECK.BML` are synthetic fixtures. Plypper loads resources from the same-named BML file and from the program directory with case-insensitive lookup. In the tested DOS setup, the `ON.BMP` entry in `CHECK.BML` takes precedence over the separate file of the same name.

This case checks uncompressed 4-bit bitmaps and the displayed 4-bit icon byte for byte. The follow-up cases check 8-bit and 24-bit bitmap dithering, RLE4, and RLE8. [Case 301](../fall301/README.md) · [Case 302](../fall302/README.md)

```sh
python3 referenz/programm.py fall300
python3 referenz/programm.py --dos fall300
```

[CheckBox GET](https://harbour.github.io/ng/c53g01c/ngb1c41.html) · [PushButton GET](https://harbour.github.io/ng/c53g01c/ngb5961.html) · [ListBox GET](https://harbour.github.io/ng/c53g01c/ngb388e.html)
