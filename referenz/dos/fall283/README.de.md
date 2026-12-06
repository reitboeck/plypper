# Fall 283 · CLIPPER.LIB · Eigenständige CheckBox

[English](README.md) · [Unterstützung für CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm erzeugt mit `CheckBox()` ein Kontrollkästchen im Textmodus und prüft Vorgabewerte, Anzeige und Trefferbereiche. Kästchen und Beschriftung können getrennt positioniert werden. Beim Verschieben des Kästchens behält die Beschriftung ihre Koordinaten, bis `CapRow` und `CapCol` gesetzt werden.

Der Vergleich erfasst die Bildschirmzellen und den von `FBlock` und `SBlock` beobachteten Zustand beim Auswählen, Umschalten und Wechseln des Fokus. Das eigenständige Steuerelement wird auch an ein mit `GetNew()` erzeugtes GET gebunden und über `GUIReader()` bearbeitet. Der Test prüft den übernommenen Wert und `Updated()`.

`python3 referenz/programm.py fall283` vergleicht mit der Aufzeichnung. Mit `--dos` läuft ein frischer Vergleich mit CA-Clipper.
