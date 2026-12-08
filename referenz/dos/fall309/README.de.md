# Fall 309 · GELLIPSE

`GELLIPSE()` zeichnet Kreise, Ellipsen und Sektoren in VGA-Pixelkoordinaten. Die Winkel laufen vom rechten Rand gegen den Uhrzeigersinn. Der Vergleich prüft Vollformen, Sektoren über den Winkelnullpunkt, große Öffnungswinkel und gleiche Winkel. Bei gleichem Anfangs- und Endwinkel oberhalb von null zeichnet DOS eine radiale Linie. Kleine Radien unter zwei Pixeln liefern keine Ausgabe. Negative Radien werden als Beträge verwendet.

Die Prüfung liest auch 3D-Seitenflächen, Umrisse, Clipping und die Pixel nach wiederholtem XOR. Ein ausgelassenes Stilargument wählt den Umriss, explizites `NIL` wählt die Füllung. Bei den geprüften vollständigen Ellipsen mit `LLG_FILL` und ohne Tiefe verwendet DOS die Füllfarbe bis zum Rand.

```sh
python3 referenz/programm.py fall309
python3 referenz/programm.py --dos fall309
```

[Light-Lib-Handbuch zu GELLIPSE](https://harbour.github.io/doc/clc53.html#gellipse) · [Fall 310](../fall310/README.de.md)
