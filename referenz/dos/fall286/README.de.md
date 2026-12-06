# Fall 286 · CLIPPER.LIB · Eigenständige RadioGroup

[English](README.md) · [Unterstützung für CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm erzeugt mit `RadioGroup()` eine Gruppe und fügt `RadioButto()`-Objekte hinzu, liest sie aus und löscht sie. Der Vergleich erfasst die Rahmen mit und ohne Fokus, Beschriftungen, Maustreffer, Tastenkürzel, das Umspringen am Listenende und die Wirkung von `SetColor()` und `SetStyle()`.

Der Vergleich protokolliert `Value` und `Buffer` bei der Auswahl nach Index und Datenwert. Das Original behält die beiden Werte beim Einfügen und Löschen bei, auch wenn der bisherige Index außerhalb der gekürzten Liste liegt. Zwei Läufe mit `GUIReader()` prüfen die Bindung an ein numerisches GET und an ein Zeichen-GET.

`python3 referenz/programm.py fall286` vergleicht mit der Aufzeichnung. Mit `--dos` läuft ein frischer Vergleich mit CA-Clipper.
