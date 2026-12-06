# Fall 261 · CLIPPER.LIB · Ein einzelnes Text-GET lesen

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm ruft `GetReader()` direkt für ein Text-GET auf. Es prüft, dass ein abgelehntes `VALID` zur Bearbeitung zurückkehrt und Escape den ursprünglichen Wert wiederherstellt. Ein abgelehntes `WHEN` und ein Feld ohne editierbare Zeichen lassen die wartende Taste im Puffer. Der Test prüft außerdem GET-Fokus, Cursor, Exitstatus, `Updated()` und den Abbruch aus einem `SET KEY`-Block.

Mit `python3 referenz/programm.py fall261` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
