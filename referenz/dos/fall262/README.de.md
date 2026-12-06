# Fall 262 · CLIPPER.LIB · Benutzerdefinierte Reader für Text-GETs

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm setzt Reader-Blöcke über `Get:Reader` und delegiert die Bearbeitung an `GetReader()`. Es prüft das aktive GET, die GetList und das Meldungsarray im Blockaufruf. Der Test deckt Tab, ein übersprungenes `WHEN`, Strg+Pos1, `READ SAVE` und `ReadModal()` mit Startposition ab.

Ein weiterer Aufruf verwendet `ReadModal(aGetList, nStart, NIL, nZeile, nLinks, nRechts, cFarbe)` für `Get:Message` in einer Text-Statuszeile. Der Vergleich prüft Zeichen und VGA-Attribute während der Bearbeitung und nach dem Leeren des Meldungsbereichs.

Mit `python3 referenz/programm.py fall262` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
