# Fall 308 · GPOLYGON

`GPOLYGON(aEckpunkte[,lFüllen,xKontur,xFüllung,nModus])` zeichnet eine geschlossene Kontur um die Eckpunkte `{{x1,y1},{x2,y2},...}`. Der Vergleich verwendet die tatsächliche Argumentreihenfolge aus CA-Clipper 5.3 unter DOS. Das Handbuch führt den Modus als drittes Argument. Der Test zeigt die Ausgabe beider Aufrufvarianten. [Light-Lib-Handbuch zu GPOLYGON](https://harbour.github.io/doc/clc53.html#gpolygon)

Die Fläche wird vor der Kontur gezeichnet. Der Vergleich prüft konkave und sich kreuzende Polygone, Clipping, die Rundung schräger Kanten, kurze und ungültige Eckpunktlisten, RGB-Farben und XOR. Ein ausgelassener Modus verwendet den letzten globalen Zeichenmodus. Ein expliziter Modus gilt für den einzelnen Polygonaufruf. `GMODE()` meldet danach weiterhin den vorherigen globalen Modus.

```sh
python3 referenz/programm.py fall308
python3 referenz/programm.py --dos fall308
```

[Fall 307](../fall307/README.de.md)
