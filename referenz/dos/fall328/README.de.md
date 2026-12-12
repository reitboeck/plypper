# Fall 328 · Flipper-Schriften, Konturen und Diagrammraster

Die Prüfausgabe besteht aus vollständigen, zeilenweise gespeicherten Farbindizes. Das Diagramm übernimmt die polynomische Datenreihe aus Fall 132 und deckt die ganze 320×200-Fläche ab.

| Ausschnitt | Abweichende Pixel | Befund |
| --- | ---: | --- |
| 8-Pixel-Schrift | 0 / 714 | Grundlinie um eine Zeile korrigiert. |
| 14-Pixel-Schrift | 124 / 882 | Grundlinie und Glyphen einzeln prüfen. |
| 16-Pixel-Schrift | 100 / 966 | Grundlinie und Glyphen einzeln prüfen. |
| Kreise | 16 / 1.296 | Kontur bei Radius 4 und 11 an den Übergängen zwischen Pixelzeilen abgleichen. |
| Ellipsen | 8 / 1.274 | Konturübergang bei Radien 11×7 abgleichen. Der Ausschnitt der 5×3-Ellipse stimmt überein. |
| Diagramm | 1.952 / 64.000 | Rahmen und Achsenskalierung isolieren, dann Kurve und Markierungen vergleichen. |

```sh
python3 referenz/programm.py fall328
python3 referenz/programm.py --dos fall328
```
