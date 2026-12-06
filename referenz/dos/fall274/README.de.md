# Fall 274 · CLIPPER.LIB · Mauszuordnung in der GetList

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das DOS-Programm setzt den Zeiger mit `MSetPos()` und übergibt die Codes für Linksklick und Doppelklick direkt an `GUIApplyKey()`. Es prüft die Treffercodes für Checkbox und Beschriftung, Listeneinträge und Rahmen sowie ein Text-GET. Protokolliert werden die Auswahl, der Abschlusscode des GETs sowie Ziel und Treffer aus `ReadStats(12)` und `ReadStats(13)`. Ein abgelehntes Ziel zeigt, wie WHEN den Wechsel verhindert.

Während eines `READ SAVE` mit aktivierten Mausereignissen gibt ein SET-KEY-Block einen Klick auf den dritten Listeneintrag weiter. Der Reader wechselt zur Liste, wählt den angeklickten Eintrag und bearbeitet anschließend die übrigen GETs. Der Vergleich verwendet numerische Ereigniscodes und ist unabhängig vom Timing des Host-Zeigers.

Mit `python3 referenz/programm.py fall274` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
