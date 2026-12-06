# Fall 269 · CLIPPER.LIB · Tasten für GUI-GETs anwenden

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Der Test übergibt INKEY-Codes an `GUIApplyKey(oGet, oControl, aGetList, nTaste, NIL, aMeldung)` und verwendet den zehnstelligen Export `GUIApplyKe()`. Er vergleicht den Abschlusscode des GETs, die gebundene Variable, den Puffer des Steuerelements und den Änderungsstatus.

Geprüft werden die Leertaste an einer Checkbox, Eingabe- und Leertaste an einer Drucktaste, Pfeiltasten und Beschleunigertasten in Optionsgruppen sowie Pfeiltasten und Buchstabensuche in einer Auswahlliste. Der Test unterscheidet Steuerelemente mit und ohne Fokus, numerische und Zeichenvariablen sowie das Verhalten an den Listenenden. Ein SET-KEY-Block fängt eine Taste ab und reicht eine andere durch. Hinzu kommen Escape, Bild auf, Strg+Pos1 und Strg+Ende.

Mit `python3 referenz/programm.py fall269` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
