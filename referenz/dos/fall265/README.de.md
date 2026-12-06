# Fall 265 · CLIPPER.LIB · READ-Zustand mit ReadStats()

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

`ReadStats(nEintrag [, xNeuerWert])` liefert den bisherigen Wert eines der 15 GET-Systemeinträge. Ein zweites Argument setzt den Eintrag auch dann, wenn sein Wert NIL ist. Der Test prüft die Anfangswerte, ungültige Indizes und den gemeinsamen Zustand mit `ReadUpdated()`, `ReadFormat()`, `ReadKill()` und `GetActive()`.

| Einträge | Werte |
| --- | --- |
| 1–3 | Änderungsstatus, Formatblock und Abbruchstatus |
| 4–7 | Umkehr am oberen und unteren Listenende, vorheriger Abschlusscode und vorherige GET-Position |
| 8–9 | Aktives GET und der für den Variablennamen reservierte Eintrag. `ReadVar()` führt seinen Namen separat. |
| 10–11 | Name und Zeile der Prozedur, die den READ gestartet hat |
| 12–14 | Ziel-GET, Trefferkennung und aktuelle GET-Position |
| 15 | Die vom READ gespeicherte Text-Statuszeile |

Eigene Text-Reader prüfen diese Werte nach einem Pfeil nach oben im ersten GET, in einem SET-KEY-Block und über einen verschachtelten `ReadModal()`-Aufruf hinweg. Ein weiterer Reader setzt das Ziel-GET und springt mit `GE_SHORTCUT` dorthin. Der Test setzt außerdem den gespeicherten Meldungsbereich und stellt ihn mit `EraseGetMsg()` wieder her.

Mit `python3 referenz/programm.py fall265` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
