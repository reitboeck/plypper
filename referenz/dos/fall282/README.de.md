# Fall 282 · CLIPPER.LIB · Mauszustand und Doppelklickschwelle

[English](README.md) · [Unterstützung für CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm vergleicht `MDblClk()` ohne Argument, mit gültigen Werten, mit Bruchteilen von Millisekunden und mit Werten außerhalb des unterstützten Bereichs. `MSaveState()` liefert eine interne Zeichenfolge. Nach Änderungen an Position, Sichtbarkeit und Begrenzung stellt `MRestState()` den gespeicherten Zustand wieder her. Mausbewegungen über beide Ecken hinaus prüfen die wiederhergestellte Begrenzung. Die Doppelklickschwelle ist eine eigene Einstellung.

Der DOS-Zustand gehört zum jeweiligen Maustreiber. Plypper verwendet ein eigenes Speicherformat. Der Vergleich prüft den beobachtbaren Zustand innerhalb der jeweiligen Laufzeit. Die Python-Tests prüfen zusätzlich zeitgesteuerte Doppelklicks beider Maustasten über `Inkey()` sowie die Abfrage ohne Verbrauch des Ereignisses über `NextKey()`.

`python3 referenz/programm.py fall282` vergleicht mit der Aufzeichnung. Mit `--dos` läuft ein frischer Vergleich mit CA-Clipper.
