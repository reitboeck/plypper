# Fall 312 · GSETEXCL

`GSETEXCL(nOben,nLinks,nUnten,nRechts[,lPixel])` fügt einen Ausschlussbereich hinzu und liefert die neue Anzahl. Die Koordinaten beziehen sich standardmäßig auf Textzellen. Mit `LLM_COOR_GRAPH` sind es Pixel. Der Test umfasst überlappende Bereiche und vertauschte Eckpunkte.

Ohne Argumente liefert `GSETEXCL()` die Anzahl. Ein positiver Index liest einen Bereich aus. Im getesteten DOS-Original wiederholt das dritte Element den linken Wert. Null oder ein negativer Wert löscht die aktiven Bereiche. Vier neue Koordinaten für `GSETCLIP()` und ein Wechsel des Videomodus löschen sie ebenfalls. Die Abfrage `GSETCLIP()` liest den Ausschnitt, ohne die Bereiche zu löschen.

Flächen, Linien, Pixel, Bitmaps und `CLS` sparen geschützte Pixel aus. Bei `GWRITEAT()` muss die ganze Glyphenbreite in einen sichtbaren Abschnitt passen. Normale Textausgabe zeichnet eine ganze Textzelle, sobald ein Teil davon sichtbar ist. `RESTSCREEN()` restauriert im Vergleich auch ausgesparte Bereiche.

```sh
python3 referenz/programm.py fall312
python3 referenz/programm.py --dos fall312
```

[Light-Lib-Handbuch zu GSETEXCL](https://harbour.github.io/ng/c53g01c/ng5ad22.html)
