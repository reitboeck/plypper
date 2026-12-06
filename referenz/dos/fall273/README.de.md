# Fall 273 · CLIPPER.LIB · Mausposition, Begrenzung und Sichtbarkeit

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Der Test fragt `MPresent()`, `MLeftDown()` und `MRightDown()` ab und prüft die anfängliche Position und Sichtbarkeit. Er vergleicht den von `MSetCursor()` zurückgegebenen bisherigen Zustand und liest nach mehreren `MSetPos()`-Aufrufen die Zeigerposition mit `MRow()` und `MCol()`. Die Position des Textcursors wird separat erfasst.

Der Vergleich umfasst ganzzahlige, fehlende und ungültige Koordinaten, die Begrenzung auf den Bildschirm, einen mit `MSetBounds()` verkleinerten Bereich, vertauschte Eckpunkte und die Rückkehr zum gesamten Bildschirm. Plypper meldet die virtuelle Textmaus auch ohne Fenster. Ein eigener Unit-Test speist Mausereignisse ein und prüft die Positions- und Tastenabfragen. [CA-Clipper-Referenz zu MSetBounds()](https://www.itlnet.net/programming/program/Reference/c53g01c/ng76873.html)

Mit `python3 referenz/programm.py fall273` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
