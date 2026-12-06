# Fall 279 · CLIPPER.LIB · TopBarMenu, PopUpMenu und MenuItem

[English](README.md) · [Unterstützung für CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm erzeugt mit `TopBar()` eine Menüleiste und hängt ein mit `PopUp()` und `MenuItem()` aufgebautes Aufklappmenü daran. Es vergleicht Objektvorgaben, Einfügen und Ersetzen von Einträgen, die Auswahl freigegebener Einträge, Tastenkürzel und Maustreffer für Einträge, Rahmen und Trennlinien.

Der Bildschirmvergleich erfasst Zeichen und Attribute normaler, ausgewählter und gesperrter Einträge einschließlich Tastenkürzel und Häkchen. Beim Schließen eines Aufklappmenüs wird der gespeicherte Bildschirmbereich wiederhergestellt. `BUTTON.CH` enthält die Konstanten für Trennlinien und Treffercodes.

`python3 referenz/programm.py fall279` vergleicht mit der Aufzeichnung. Mit `--dos` läuft ein frischer Vergleich mit CA-Clipper.
