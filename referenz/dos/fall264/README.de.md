# Fall 264 · CLIPPER.LIB · Statuszeilen in eigenen GET-Readern wiederherstellen

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm startet zwei verschachtelte `ReadModal()`-Aufrufe mit eigenen Statuszeilen und Readern. Jeder Aufruf leert seinen Meldungsbereich in Standardfarbe und speichert die geleerten Zellen. Ohne eigene Meldungsfarbe erhält der Reader im Meldungsarray das erste Farbpaar aus SET COLOR.

`ShowGetMsg()` schreibt die Meldung des GETs in den Bereich. `EraseGetMsg()` und sein zehnstelliger Alias `EraseGetMs()` stellen die für den aktiven READ gespeicherten Zellen auch dann wieder her, wenn der Reader die Meldung inzwischen geleert und die Zeile überschrieben hat. Der Vergleich prüft die gespeicherte Cursorposition, einzelne VGA-Attribute, die benachbarten Zellen und den Meldungsbereich des äußeren READ nach der Rückkehr.

Die letzten beiden Durchläufe prüfen `READ SAVE MSG AT` mit eigener `MSG COLOR` und `READ MSG AT` mit Standardfarbe. Der Reader erhält dasselbe Meldungsarray wie bei `ReadModal()`. `READ SAVE` erhält die GetList, `READ` leert sie.

Mit `python3 referenz/programm.py fall264` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
