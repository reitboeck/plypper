# Fall 281 · CLIPPER.LIB · Menü-Tastenkürzel und Statusmeldungen

[English](README.md) · [Unterstützung für CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm vergleicht `IsShortCut()` und `IsQuick()` einschließlich der Reihenfolge der Aktionen, der Menüauswahl und der optional per Referenz übergebenen ID. Geprüft werden verschachtelte Menüs, doppelte Tastenkürzel bei einem gesperrten ersten Treffer, eine Aktion mit der ID null und der Fehler `BASE/1004` bei einem direkt einem freigegebenen Menüleisteneintrag zugewiesenen Tastenkürzel.

Ein `SET KEY`-Handler in `MenuModal()` ruft `ShowMsg()` auf und blendet den Statustext des aktiven Eintrags aus und wieder ein. Das Programm vergleicht Bildschirmzellen und Attribute mit vorgegebener Farbe und mit der aktuellen Standardfarbe.

`python3 referenz/programm.py fall281` vergleicht mit der Aufzeichnung. Mit `--dos` läuft ein frischer Vergleich mit CA-Clipper.
