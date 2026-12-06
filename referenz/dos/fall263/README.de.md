# Fall 263 · CLIPPER.LIB · GET-Statusmeldungen anzeigen

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm setzt die Meldung eines Text-GETs mit `@ ... GET ... MESSAGE`. Es prüft, dass das GET bei der Auswertung des Meldungsausdrucks bereits in der GetList steht. Ein eigener Aufruf zeigt die `MESSAGE` eines Kontrollkästchens an.

`ShowGetMsg(oGet, aMeldung)` zentriert die Meldung in der Text-Statuszeile und kürzt sie bei Bedarf. Der Test vergleicht Rückgabewerte, Cursorposition, Zeichen und VGA-Attribute mit eigener und voreingestellter Farbe. Er prüft außerdem leere Meldungen, inaktive und fehlerhafte Meldungsarrays, ein fehlendes GET und die letzte Bildschirmspalte.

`EraseGetMsg()` setzt außerhalb von `ReadModal()` den Cursor an die letzte gespeicherte Bildschirmposition zurück. Die dargestellten Zeichen bleiben sichtbar. [Fall 264](../fall264/README.de.md) prüft das Wiederherstellen des Meldungsbereichs während eines READ.

Mit `python3 referenz/programm.py fall263` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
