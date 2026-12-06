# Fall 255 · CLIPPER.LIB · Zustand von GET und MENU

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Der Test prüft `GetActive()`, `ReadVar()`, `ReadUpdated()` und die Kurzform `ReadUpdate()`. Er zeichnet das aktive GET und den Änderungsstatus in `WHEN`, `VALID` und einem `SET KEY`-Callback auf. Array-GETs melden ihre ausgewerteten Indizes auch bei mehrdimensionalen Arrays. Der Test startet `ReadModal()` außerdem bei einem bestimmten GET und prüft `ReadVar()` innerhalb von `MENU TO`.

Nach einem verschachtelten READ liefert `GetActive()` wieder das äußere GET. `ReadVar()` behält nach READ den letzten GET-Namen. `MENU TO` stellt beim Verlassen des Menüs den vorherigen Namen wieder her. `WHEN` und `VALID` stellen den Änderungsstatus des äußeren READ wieder her, wenn ein verschachteltes READ ihn ändert. [CA-Clipper-Referenz zu ReadVar](https://harbour.github.io/doc/clc53.html#readvar)

Mit `python3 referenz/programm.py fall255` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
