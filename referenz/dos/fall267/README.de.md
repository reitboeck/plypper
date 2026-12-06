# Fall 267 · CLIPPER.LIB · Checkbox- und Drucktasten-GETs validieren

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Der Test ruft `GUIPreValidate(oGet, oControl [, aMeldung])` und `GUIPostValidate(oGet, oControl [, aMeldung])` mit dem Steuerelement aus `Get:Control` auf. Er verwendet auch die zehnstelligen Exporte `GuiPreVali()` und `GuiPostVal()`.

Eine Checkbox prüft WHEN und VALID mit Zustimmung und Ablehnung, `ReadKill()` in beiden Phasen, Escape und einen ungültigen WHEN-Rückgabewert. Verglichen werden der an VALID übergebene Wert, der Puffer nach einer Änderung der gebundenen Variable durch VALID, der Änderungsstatus, der Abschlusscode und die Cursorposition.

Ein gewöhnlicher READ prüft dieselbe Validierung mit einer Checkbox. Wenn VALID den ersten Versuch ablehnt, bleibt das GET aktiv. Ein weiterer Aufruf prüft eine Drucktaste ohne VALID-Block.

Mit `python3 referenz/programm.py fall267` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
