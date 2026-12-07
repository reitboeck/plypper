# Fall 306 · GRECT

`GRECT(nX1,nY1,nX2,nY2[,lFüllen,nFarbe,nModus])` zeichnet ein Rechteck mit beiden Eckpunkten. `LLG_FILL` füllt die Fläche. `LLG_FRAME`, ein ausgelassenes fünftes Argument und `NIL` wählen den Rahmen. Der DOS-Vergleich umfasst vertauschte Eckpunkte, den VGA-Ausschnitt, alle vier Zeichenmodi und die Wiederverwendung des letzten Farbwerts und Zeichenmodus.

Im XOR-Modus heben sich die übereinander gezeichneten Kanten eines einzeiligen Rahmens auf. Beim einspaltigen Rahmen bleiben nur die Endpunkte sichtbar. Ein mit `LLG_FILL` gezeichnetes Ein-Pixel-Rechteck ändert den Pixel einmal.

```sh
python3 referenz/programm.py fall306
python3 referenz/programm.py --dos fall306
```

[Light-Lib-Handbuch zu GRECT](https://harbour.github.io/ng/c53g01c/ng59216.html) · [Fall 305](../fall305/README.de.md)
