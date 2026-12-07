# Fall 302 · Komprimierte Windows-Bitmaps mit RLE4 und RLE8

Plypper entpackt `BI_RLE4` und `BI_RLE8` in Windows-BMPs. Der Test prüft kodierte Läufe, Literale mit Ausrichtungsbytes, Zeilen- und Bildende sowie Deltas, die Pixel und Zeilen überspringen. Ausgelassene Pixel erhalten den Palettenindex 0. Die entpackte Bildfläche ist auf 16.777.216 Pixel begrenzt.

Der geprüfte DOS-Aufbau mit CA-Clipper 5.3 Intl. und `LLIBG.LIB` liest die RLE-Befehlsbytes der Testdateien als Pixeldaten. Die DOS-Ausgabe dafür steht in `RESULT.TXT`. Der Sollwert für Plypper übernimmt die Pixeldaten der jeweils unkomprimierten Datei aus demselben DOS-Lauf. Damit prüft der Lauf, dass `RAW4.BMP` und `RLE4.BMP` beziehungsweise `RAW8.BMP` und `RLE8.BMP` in Plypper dieselben Pixel ergeben.

```sh
python3 referenz/programm.py fall302
python3 referenz/programm.py --dos fall302
```

[Windows-Bitmapkomprimierung](https://learn.microsoft.com/de-de/windows/win32/gdi/bitmap-compression) · [Fall 301](../fall301/README.de.md)
