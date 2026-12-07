# Fall 297 · Wechsel zwischen Text und VGA

CA-Clipper 5.3 Intl. mit `LLIBG.LIB` und Plypper führen dasselbe Programm aus. `SET VIDEOMODE TO 18` schaltet auf 640 × 480 Pixel mit einem Raster von 30 × 80 Zeichen um. Im geprüften DOS-Aufbau leert ein tatsächlicher Moduswechsel die Anzeige und erhält die logische Cursorposition. Eine erneute Wahl des aktiven Modus lässt den Bildschirminhalt stehen. Modus 3 stellt das Textraster mit 25 × 80 Zeichen her.

Verglichen werden `Set(40)`, logische und physische Bildschirmgröße, die Cursorposition und die mit `GGetPixel()` gelesenen Farben vor und nach der Textausgabe im VGA-Modus, einschließlich einer Ausgabe in Zeile 28. Plypper liefert das VGA-Pixelraster an das IDE-Textpanel. Die Textausgabe nutzt die vorhandene CP437-Schrift. Einzelne Glyphenpixel können von einer DOS-ROM-Schrift abweichen. Die Vergleichspunkte prüfen gemeinsame Glyphen sowie Vordergrund-, Hintergrund- und gelöschte Pixel.

Der Fall deckt Moduswechsel und Pixelabfragen ab. Grafische Bitmap-Steuerelemente und das Light-Lib-Format für grafische Bildschirmkopien sind offen.

```sh
python3 referenz/programm.py fall297
python3 referenz/programm.py --dos fall297
```

[CA-Clipper-5.3-Referenz für SET VIDEOMODE](https://harbour.github.io/ng/c53g01c/ngf2963.html) · [Fall 298](../fall298/README.de.md)
