# Fall 285 · CLIPPER.LIB · Eigenständiger RadioButto

[English](README.md) · [Unterstützung für CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm erzeugt mit `RadioButto()` ein einzelnes Optionsfeld und prüft Vorgabewerte, Daten, Beschriftungsposition und Tastenkürzel. Optionsfeld und Beschriftung liefern denselben Treffercode. Ohne explizite Daten liefert das Feld die Beschriftung ohne das Markierungszeichen für das Tastenkürzel.

Der Bildschirmvergleich erfasst Farben, Auswahlmarkierung und den von Fokus- und Zustandsblöcken beobachteten Zustand. `Select()` ändert den Puffer vor dem Zustandsblock. `Display()` oder ein Fokuswechsel zeichnet die neue Auswahl.

`python3 referenz/programm.py fall285` vergleicht mit der Aufzeichnung. Mit `--dos` läuft ein frischer Vergleich mit CA-Clipper.
