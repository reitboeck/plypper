# Fall 259 · CLIPPER.LIB · Tasten auf ein Text-GET anwenden

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm ruft `GetApplyKey()` für ein bestehendes Text-GET auf. Es prüft Cursorbewegungen, Wortbefehle, Einfügen und Überschreiben, Rückgängig, Escape und ein CP437-Zeichen. Navigations- und Abschlusstasten setzen die Exitcodes aus `GETEXIT.CH`. `SET CONFIRM` bestimmt, ob das Ausfüllen der letzten Stelle `GE_ENTER` setzt.

Der Fall prüft nach jedem Schritt Bearbeitungspuffer, Position, Änderungsflag, Exitstatus und gebundenen Wert. Hinzu kommen die Kurzform `GetApplyKe()` und die DOS-Diagnose für einen ungültigen Empfänger. [CA-Clipper-Referenz zu GetApplyKey](https://harbour.github.io/ng/c53g01c/ng4fcb8.html)

Mit `python3 referenz/programm.py fall259` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
