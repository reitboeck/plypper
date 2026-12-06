# Fall 288 · CLIPPER.LIB · Aufklappbare ListBox

[English](README.md) · [Unterstützung für CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm vergleicht Bildschirmzellen und Treffercodes der geöffneten und geschlossenen Liste. Eine Auswahl aktualisiert die Kopfzeile. Beim Schließen wird der Bildschirmbereich unter der aufgeklappten Liste wiederhergestellt. Der DOS-Test übergibt die Klickcodes über `GUIApplyKey()` und prüft numerische und zeichenbasierte Bindungen über `GUIReader()`.

Ein Python-Regressionstest übergibt das Drücken und Loslassen der Maustaste an `READ`. Nach dem Klick auf einen Eintrag prüft er, ob die Liste geschlossen und der darunterliegende Text wiederhergestellt wurde.

`python3 referenz/programm.py fall288` vergleicht mit der Aufzeichnung. Mit `--dos` läuft ein frischer Vergleich mit CA-Clipper.
