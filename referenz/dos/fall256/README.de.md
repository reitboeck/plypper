# Fall 256 · CLIPPER.LIB · Formatblöcke für READ

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Der Test prüft `ReadFormat()` als Abfrage und als Setter, der den vorherigen Wert zurückgibt. Er deckt `SET FORMAT TO`, `CLOSE FORMAT`, explizites `NIL` und einen eigenen Formatblock ab. Der Formatblock läuft beim Einstieg in `READ` oder `ReadModal()`. Während des aktiven READ sehen die GET-Callbacks `NIL` als Format. Danach gilt wieder der vorherige Formatblock.

Der direkte Aufruf von `ReadModal()` liefert den logischen Änderungsstatus und behält die übergebene GetList. Auch bei einer leeren Liste führt er den Formatblock aus, liefert `.F.` und lässt `Updated()` unverändert. Geprüft sind Standard-Text-GETs mit optionaler Startposition. [CA-Clipper-Referenz zu ReadFormat](https://harbour.github.io/doc/clc53.html#readformat)

Mit `python3 referenz/programm.py fall256` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
