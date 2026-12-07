# Fall 303 · GBMPLOAD und GBMPDISP

`GBMPLOAD(cDatei)` lädt eine BMP- oder ICO-Datei aus dem Programmverzeichnis, aus der gleichnamigen BML-Datei oder über einen expliziten Pfad. Das Array enthält Breite und Höhe an den Positionen `LLG_BMP_X` und `LLG_BMP_Y`. Die übrigen Einträge sind interne Bitmap-Daten. Das Laden funktioniert auch im Textmodus. Fehlt eine benannte Datei, liefert der Aufruf `NIL`.

`GBMPDISP(aBild,nX,nY)` zeichnet das geladene Bild im VGA-Modus und liefert `NIL`. Der Vergleich prüft ICO-Transparenz, ganzzahlige Umwandlung der Koordinaten, den Betrag negativer Positionen und das Abschneiden am Bildschirmrand. Im geprüften CA-Clipper-5.3-Intl.-Build bleiben ein Dateiname als erstes Argument und ein numerisches viertes Argument ohne Wirkung auf die Anzeige. Plypper folgt diesem Verhalten.

Ohne Dateinamen liefert `GBMPLOAD()` ein Standardbild mit 16 × 16 Pixeln. Plypper verwendet dafür eine neutrale Kachel. Der Vergleich prüft deren Abmessungen und Rand.

```sh
python3 referenz/programm.py fall303
python3 referenz/programm.py --dos fall303
```

[Light-Lib-Handbuch zu GBMPLOAD](https://harbour.github.io/doc/clc53.html#gbmpload) · [Light-Lib-Handbuch zu GBMPDISP](https://harbour.github.io/doc/clc53.html#gbmpdisp) · [Fall 304](../fall304/README.de.md)
