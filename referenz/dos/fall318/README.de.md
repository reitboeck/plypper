# Fall 318 · CLIPPER.LIB · AltD und Debugger-Option

[English](README.md) · [Stand der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm ist ohne Debugger gelinkt. Der Startwert von `Set(_SET_DEBUG)` ist falsch. `AltD()` gibt `NIL` zurück und `Set(_SET_DEBUG, xAktion)` den bisherigen logischen Wert. Beide Aufrufe schneiden Nachkommastellen ab, übernehmen die unteren 16 Bits und erkennen die Aktionen 0 und 1. Die übrigen geprüften Argumente lassen den Wert bestehen.

[Fall 319](../fall319/README.de.md) prüft, welche Aufrufe bei aktivem Debugger anhalten.

`python3 referenz/programm.py fall318` vergleicht Plypper mit dem aufgezeichneten Ergebnis. Mit `--dos` startet zusätzlich das Original.
