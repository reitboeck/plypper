# Fall 305 · GLINE

`GLINE(nX1,nY1,nX2,nY2[,nFarbe,nModus])` zeichnet eine Linie in VGA-Pixelkoordinaten. Der Vergleich liest die Pixel beider Zeichenrichtungen bei flachen und steilen Linien aus. Er prüft Achsen, negative Koordinaten und den rechten unteren Bildschirmrand. `GSETCLIP()` blendet die außerhalb liegenden Pixel aus und erhält das Pixelmuster der ursprünglichen Linie.

Bei schrägen Linien verarbeitet der DOS-Treiber den Startpixel zweimal. Im XOR-Modus bleibt dieser Pixel daher unverändert. `GMODE()` liefert die zuletzt gesetzte Farbe und den Modus auch nach dem Wechsel über den Textmodus zurück nach VGA. Der Test unterscheidet ausgelassene Argumente von explizitem `NIL`.

```sh
python3 referenz/programm.py fall305
python3 referenz/programm.py --dos fall305
```

[Light-Lib-Handbuch zu GLINE](https://harbour.github.io/doc/clc53.html#gline) · [Fall 304](../fall304/README.de.md) · [Fall 306](../fall306/README.de.md)
