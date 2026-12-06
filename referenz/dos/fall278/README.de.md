# Fall 278 · CLIPPER.LIB · Maus und beschriftete Tastenkürzel im Text-READ

[English](README.md) · [Unterstützung für CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

In einem `READ SAVE` mit drei Text-GETs verhindert `VALID` des aktiven Felds den ersten Wechsel und `WHEN` des Zielfelds den zweiten. Ein Klick auf die Beschriftung des Zielfelds wechselt anschließend den Fokus. Das Programm protokolliert Treffercode, Zielindex, Exitstatus, aktives GET und die übernommenen Werte. Ein zweiter READ mit reinen Tastaturereignissen erreicht dasselbe Ziel über Alt+G.

Das Programm übergibt die Maus- und Tastencodes während des READ über vorgemerkte Tasten und `SET KEY`-Handler an `GetApplyKey()`. Als Menüargument übergibt es `NIL`.

`python3 referenz/programm.py fall278` vergleicht mit der Aufzeichnung. Mit `--dos` läuft ein frischer Vergleich mit CA-Clipper.
