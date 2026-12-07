# Fall 299 · VGA-Bildschirmkopien mit SAVESCREEN()

CA-Clipper 5.3 Intl. mit `LLIBG.LIB` und Plypper sichern denselben Ausschnitt und das gesamte VGA-Raster. Der Test vergleicht die Array-Metadaten und die verwendeten Bytes jedes Blocks für alle 16 VGA-Farben. Eine Halbblock-Glyphe prüft zusätzlich die Bitreihenfolge innerhalb eines Bytes.

Das Array beginnt mit Zeilen, Spalten, maximalen Pixelzeilen pro Block, Blockanzahl, Bildhöhe in Pixeln und Blocklänge. Es folgen die Zeichenketten mit je 20.488 Bytes und ein abschließendes `NIL`. Jeder Block beginnt mit drei 16-Bit-Werten für Pixelbreite, Pixelzeilen und einem Nullwert. Für jede Pixelzeile folgen die vier Farbebenen in der Reihenfolge 8, 4, 2, 1. Die Vergleichsdateien enthalten die Blockköpfe und belegten Farbebenen. Plypper füllt die unbelegten Bytes mit Nullen, da sie im DOS-Original Speicherreste enthalten können.

`RESTSCREEN()` kann einen Ausschnitt verschieben und auf das Zielrechteck begrenzen. Der Test prüft auch `SAVE SCREEN` und `RESTORE SCREEN` mit internem Puffer und mit einer Variablen. Beim internen Puffer wird die gespeicherte Cursorposition wiederhergestellt. Im Textmodus besteht die Bildschirmkopie aus Zeichen- und Attributpaaren.

```sh
python3 referenz/programm.py fall299
python3 referenz/programm.py --dos fall299
```

[CA-Clipper-5.3-Handbuch zur Bildschirmverwaltung](https://harbour.github.io/ng/c53g01c/ng5ad22.html) · [Fall 300](../fall300/README.de.md)
