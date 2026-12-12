# Fall 322 · CA-Clipper · Präprozessor-Ausgaben und Fehler

[English](README.md) · [Befehlsreferenz](../../../docs/referenz/clipper-befehle.de.md)

`CHECK.PRG` prüft `#stdout` in einem aktiven Zweig sowie ignorierte `#stdout`- und `#error`-Direktiven in einem übersprungenen Zweig. Die Ausgabe behält Anführungszeichen und Makronamen bei und umfasst eine fortgesetzte Zeile und eine Leerzeile.

`ERROR.PRG` sammelt drei Fehler `C2074`, darunter einen aus `MSG.CH` und einen aus einer fortgesetzten Zeile. CA-Clipper 5.3 Intl. meldet Compilerstatus 2. Plypper liefert den gleichen Status, schreibt Meldungstext auf stdout und Diagnosen auf stderr. Das JSON-Format trennt die Ströme ebenfalls.

```sh
python3 referenz/programm.py fall322
python3 -m unittest discover -s tests -p test_project_cli.py
python3 referenz/programm.py --dos fall322
```
