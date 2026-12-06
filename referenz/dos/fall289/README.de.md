# Fall 289 · CLIPPER.LIB · ScrollBar und das Scrollen einer ListBox

[English](README.md) · [Unterstützung für CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm vergleicht vertikale und horizontale `ScrollBar()`-Objekte, ihre Bildschirmzellen und Treffercodes, berechnete und explizite Schieberpositionen sowie den Zustandsblock in `Update()`. Die Konstanten in `BUTTON.CH` kennzeichnen Pfeile, Seitenbereiche und Schieber.

Bei einer über `ListBox:VScroll` angebundenen Leiste aktualisiert die Auswahl den ersten sichtbaren Eintrag. Zeilen- und Seitensprünge verschieben den Ausschnitt bei gleicher Auswahl. Der Test prüft direkte Aufrufe und über `GUIApplyKey()` übergebene Klickcodes. Das Ziehen des Schiebers prüft [Fall 290](../fall290/README.de.md).

`python3 referenz/programm.py fall289` vergleicht mit der Aufzeichnung. Mit `--dos` läuft ein frischer Vergleich mit CA-Clipper.
