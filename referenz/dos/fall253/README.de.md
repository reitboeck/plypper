# Fall 253 · CLIPPER.LIB · Datei- und NUL-Gerätemodus

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Der Test prüft `FSetDevMode()` und die zehnstellige Schreibweise `FSetDevMod()` bei einer Datei, umgeleiteter Standardausgabe sowie ungültigen oder geschlossenen Handles. In diesen Fällen meldet die Funktion `FD_BINARY` (1) und lässt `FError()` unverändert. Der Test vergleicht außerdem die Bytes in `PAYLOAD.BIN`, einschließlich NUL, CRLF, Ctrl+Z und eines CP437-Zeichens.

`FOpen("NUL.BIN")` und `FCreate("NUL")` verwenden das DOS-Nullgerät. Beim Lesen kommt sofort das Dateiende. Schreiben verbraucht die übergebenen Bytes. Der gemeldete Modus lautet `FD_TEXT` (2). Eine Modusabfrage lässt `FError()` unverändert. Ein übergebener Modus setzt `FError()` für das Gerät zurück.

Mit `python3 referenz/programm.py fall253` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
