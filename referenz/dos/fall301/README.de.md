# Fall 301 · VGA-Dithering für 8- und 24-Bit-Bitmaps

Dasselbe Programm zeichnet in CA-Clipper 5.3 Intl. mit `LLIBG.LIB` und in Plypper unkomprimierte 8- und 24-Bit-Bitmaps als Checkbox-Bilder. Der Vergleich prüft alle belegten Ebenenbytes in drei VGA-Bildschirmkopien. Die synthetischen Testbilder enthalten Grauwerte, Farben aus dem gesamten RGB-Bereich, die letzten 16 Einträge einer vollen Quellpalette sowie Zeilen mit BMP-Ausrichtungsbytes.

Das 8 × 8-Dithering ist an die Bitmap gebunden. Bei großen Bildern beginnt die Phase in jedem von Light Lib eingelesenen 16-KiB-Bildblock erneut am Blockanfang. Die 8-Bit-Palettenkonvertierung reserviert intern 16 Plätze für VGA-Farben. Bei einer vollen Quellpalette werden die letzten 16 Farben auf die interne Palette abgebildet. 24-Bit-Bilder werden aus den BGR-Werten jeder Zeile umgerechnet.

```sh
python3 referenz/programm.py fall301
python3 referenz/programm.py --dos fall301
```

[Light-Lib-Bitmap-Anzeige](https://harbour.github.io/doc/clc53.html#gbmpdisp) · [Fall 302](../fall302/README.de.md)
