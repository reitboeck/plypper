# Fall 280 · CLIPPER.LIB · READ MENU und MenuModal()

[English](README.md) · [Unterstützung für CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm navigiert mit `MenuModal()` in der Menüleiste und in verschachtelten Aufklappmenüs. Es führt Codeblöcke mit dem gewählten `MenuItem` aus und erhält die Eintrags-ID oder `-1` bei Escape. Der Vergleich prüft den Statustext sowie Bildschirm und Cursor nach dem Schließen des Menüs.

`READ SAVE MENU` und `ReadModal()` setzen die Bearbeitung des aktiven GET nach einer Menüaktion fort. Der Vergleich erfasst Puffer und Cursor beim Öffnen mit Alt+F oder per Klick auf die Menüleiste und bei einem Tastenkürzel für ein geschlossenes Menü. Das DOS-Programm übergibt die Alt- und Klickcodes über `SET KEY`-Handler. Ein Laufzeittest speist zusätzlich das Drücken und Loslassen der Maustaste in den normalen Eingabepfad des READ ein.

`python3 referenz/programm.py fall280` vergleicht mit der Aufzeichnung. Mit `--dos` läuft ein frischer Vergleich mit CA-Clipper.
