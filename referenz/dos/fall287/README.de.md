# Fall 287 · CLIPPER.LIB · Eigenständige ListBox

[English](README.md) · [Unterstützung für CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm erzeugt mit `ListBox()` eine sichtbare Liste mit Text und Datenwerten. Es vergleicht Suchen, Einfügen, Löschen und Ersetzen. Die Suche prüft Groß- und Kleinschreibung, Präfixe, genaue Treffer und den Umbruch zum Listenanfang. Beim Auswählen protokolliert der Test `Value`, `Buffer` und den ersten sichtbaren Eintrag im numerischen und im Zeichenmodus.

Der Bildschirmvergleich erfasst Fokusfarben, Beschriftung, Treffercodes sowie Fokus- und Zustandsblöcke. Der geprüfte DOS-Aufruf von `SetData()` belässt den vorhandenen Datenwert. `SetItem()` ersetzt das Paar aus Text und Daten.

`python3 referenz/programm.py fall287` vergleicht mit der Aufzeichnung. Mit `--dos` läuft ein frischer Vergleich mit CA-Clipper.
