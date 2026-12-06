# Fall 268 · CLIPPER.LIB · Auswahllisten, Optionsgruppen und TBrowse-GETs validieren

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Der Test wählt mit `Get:Control:Select()` den zweiten Eintrag in Auswahllisten und Optionsgruppen. Er vergleicht die gebundene Variable, den bei 1 beginnenden Index `Value` und `Buffer` vor und nach `GUIPostValidate()`. Eine numerische Variable erhält den Index. Eine Zeichenvariable erhält den Wert des gewählten Eintrags. Ein Vergleich prüft, dass beim Zuweisen auch nachgestellte Leerzeichen berücksichtigt werden.

Bei einem TBrowse-GET liefert `Get:Control` das ursprüngliche TBrowse-Objekt. Die Nachprüfung führt den VALID-Block aus und behält die gebundene Variable und den Änderungsstatus bei.

Mit `python3 referenz/programm.py fall268` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
