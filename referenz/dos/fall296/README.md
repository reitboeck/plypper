# Case 296 · Bitmap and pixel options on text-mode GUI GETs

The same text-mode form runs in CA-Clipper 5.3 and Plypper. A CheckBox GET accepts `BITMAPS`, a PushButton GET accepts `SIZE X … Y …`, `CAPOFF X … Y …`, `BITMAP` and `BMPOFF X … Y …`, and a ListBox GET accepts `BITMAP` for its drop-down button. The values are available through the control's properties. Text-mode drawing and hit testing use character cells.

The comparison records defaults, the order in which the push button arguments are evaluated, property changes with decimal and negative values, and errors for invalid types. The regular ListBox keeps its default bitmap name when an application assigns another. The case covers the text-mode behavior of these clauses.

```sh
python3 referenz/programm.py fall296
python3 referenz/programm.py --dos fall296
```

[CheckBox GET](https://harbour.github.io/ng/c53g01c/ngb1c41.html) · [PushButton GET](https://harbour.github.io/ng/c53g01c/ngb5961.html) · [ListBox GET](https://harbour.github.io/ng/c53g01c/ngb388e.html)
