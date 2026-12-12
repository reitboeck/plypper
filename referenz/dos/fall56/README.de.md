# Fall 56 – Suchzustände und Zeichenketten

[English](README.md)

Der Ablauf speichert und reaktiviert die laufende Token- und Dateisuche.
Er prüft die unmittelbar angrenzenden Trenner von `TOKEN()` sowie
`STRSWAP()` mit einem oder zwei Referenzparametern.

`SAVETOKEN()` liefert 15 Byte und `SAVEFSEEK()` 45 Byte. Die
Schnappschüsse enthalten in Clipper laufzeitgebundene Informationen.
Plypper verwendet eigene undurchsichtige Werte derselben Länge, die das
jeweilige Programm während desselben Laufs wiederherstellen kann. Eine
wiederhergestellte Dateisuche setzt denselben DOS-Suchcursor fort. Wurde
dieser Cursor bereits weitergeschaltet, beginnt er auch nach einer
zweiten Wiederherstellung an seiner aktuellen Position.

Der portable Prüflauf vergleicht den ersten und zweiten Treffer sowie die Metadaten nach dem Wiederherstellen anhand der Reihenfolge des Hostdateisystems. DOS liefert im aufgezeichneten Lauf `AA1.DAT` und dann `AA2.DAT`. Eine erneut wiederhergestellte Suche setzt den bereits weitergeschalteten Cursor fort und liefert am Ende eine leere Zeichenkette.

Der portable Lauf bestand auf macOS und in einer Windows-11-ARM64-VM (Build `26100.1742`, Python 3.13.12, NTFS). Alle 42 Ausgabezeilen, Compilerdiagnosen und der Programmstatus entsprachen den erwarteten Werten. Unter Windows lässt sich der Lauf mit `python -X utf8 referenz/programm.py fall56` starten.

Der frische DOS-Lauf mit CA-Clipper 5.3 Intl. und `CT.LIB` bestätigte die Suchschritte in der jeweiligen Reihenfolge. Der vollständige Vergleich mit `--dos` meldet vier Abweichungen bei `TOKENSEP()`. Bei `sep default`, `sep true`, `sep false` und `first before` lieferte die frisch gelinkte DOS-Version leere Zeichenketten. Plypper und die gespeicherte Referenz liefern dort Komma, Semikolon, Komma und Punkt.

```sh
python3 referenz/programm.py fall56
python3 referenz/programm.py --dos fall56
```
