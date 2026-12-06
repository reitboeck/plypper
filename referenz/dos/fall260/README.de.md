# Fall 260 · CLIPPER.LIB · SET KEY-Block für ein GET ausführen

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

`GetDoSetKey()` weist offene Änderungen vor dem Blockaufruf zu. Der Block erhält READ-Prozedur, Quellzeile und den Namen aus `ReadVar()`. Der Fall prüft direkte Aufrufe außerhalb eines READ sowie Callbacks in `READ` und `ReadModal()`.

Danach wird der Bearbeitungspuffer aus der gebundenen Variablen aktualisiert. Cursorposition und Änderungsstatus bleiben erhalten. Bei logisch `.F.` setzt `GetApplyKey()` die normale Tastenverarbeitung fort. Nichtlogische Rückgaben gelten als `.T.`. Geprüft sind auch die Kurzform `GetDoSetKe()` und der Escape-Exitstatus beim Abbruch aus dem Callback.

Mit `python3 referenz/programm.py fall260` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
