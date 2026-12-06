# Fall 277 · CLIPPER.LIB · Mauspositionierung in Text-GETs

[English](README.md) · [Unterstützung für CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm vergleicht die mit `@ … GET … CAPTION` erzeugte Beschriftung, ihre Bildschirmzellen und die Hervorhebung der Tastenkombination. Es ändert auch `Get:CapRow` und `Get:CapCol`. Das Markierungszeichen `&` bleibt auf dem Bildschirm ausgeblendet und zählt zum Trefferbereich der Beschriftung. `Get:HitTest()` unterscheidet Beschriftung, sichtbares Feld und Positionen außerhalb.

Der Test setzt die Mauskoordinaten und ruft `GetApplyKe()` mit Klick- und Doppelklickcodes auf. Ein Klick auf ein festes `PICTURE`-Zeichen wählt die nächste bearbeitbare Position. Im scrollenden GET zählt der Abstand der Klickspalte vom Feldanfang. Klicks auf die aktive Beschriftung oder außerhalb des Felds lassen die Bearbeitungsposition unverändert. Ein `SET KEY`-Handler kann den Klick abfangen.

`python3 referenz/programm.py fall277` vergleicht mit der Aufzeichnung. Mit `--dos` läuft ein frischer Vergleich mit CA-Clipper.
