# Fall 276 · CLIPPER.LIB · Maustreffer und Navigation im TBrowse

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm prüft Treffercodes für Spaltenköpfe, Trennlinien, Datenzellen, Fußzeilen und Positionen außerhalb eines rechteckigen TBrowse im Textmodus. Zu jedem Treffer erfasst es `MRowPos` und `MColPos`. [CA-Clipper-Referenz zu TBrowse:HitTest()](https://www.itlnet.net/programming/program/reference/c53g01c/ng1603ee.html)

`TBMouse()` und die Standardbelegung für Linksklick in `TBrowse:ApplyKey()` wechseln zur getroffenen Zelle. `TBApplyKey()` verarbeitet einen Klick außerhalb des aktiven Browse, wenn er auf ein anderes GET trifft. Ein gemischter READ wechselt von einer Checkbox zu einer Browse-Zelle. Dabei ändern sich zunächst die sichtbare Zeile und Spalte, während der DBF-Datensatz bis zur nächsten Bewegung gleich bleibt. Der Test prüft den Datensatz und die Zelle nach Pfeil ab.

Mit `python3 referenz/programm.py fall276` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
