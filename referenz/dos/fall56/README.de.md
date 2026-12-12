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

```sh
python3 referenz/programm.py fall56
python3 referenz/programm.py --dos fall56
```
