# Fall 304 · GSETCLIP und GPUTPIXEL

`GSETCLIP(nLinks,nOben,nRechts,nUnten)` setzt ein inklusives Rechteck in Pixelkoordinaten und gibt die vorherigen vier Werte zurück. Der Vergleich prüft die ursprüngliche Reihenfolge und Werte auch bei vertauschten oder außerhalb des Bildschirms liegenden Grenzen. Ein erneuter Aufruf ohne vier Zahlen liest die Grenzen ab. Der Wechsel zurück nach VGA setzt das Rechteck auf die Bildfläche zurück.

Das Rechteck begrenzt Bitmap-Ausgabe, `GPUTPIXEL()` und `CLS` pixelgenau. Überlappende VGA-Textzeichen zeichnet der geprüfte DOS-Treiber als ganze Glyphen. `GPUTPIXEL()` verwendet die Modi `LLG_MODE_SET`, `LLG_MODE_AND`, `LLG_MODE_OR` und `LLG_MODE_XOR`. Der letzte Zeichenmodus bleibt über Moduswechsel erhalten und ist über `GMODE()` abfragbar.

```sh
python3 referenz/programm.py fall304
python3 referenz/programm.py --dos fall304
```

[Light-Lib-Handbuch zu GSETCLIP](https://harbour.github.io/ng/c53g01c/ng59f75.html) · [Light-Lib-Handbuch zu GPUTPIXEL](https://harbour.github.io/doc/clc53.html#gputpixel) · [Fall 303](../fall303/README.de.md)
