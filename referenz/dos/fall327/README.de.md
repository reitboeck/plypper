# Fall 327 · Berichtsseiten, Gruppen und Etikettenmuster

Der Prüflauf vergleicht vier Dateien aus CA-Clipper 5.3 und Plypper byteweise. Der Bericht nutzt eine feste Datumsangabe, eine zusätzliche Kopfzeile, Seitenumbrüche und doppelte Zeilenabstände. Die Daten ergeben zwei Gruppierungsebenen mit Summen. Der zweite Bericht zeigt die Summen mit `PLAIN SUMMARY`. Das Etikettenlayout prüft drei Spalten, eine freie Zeile zwischen den Feldern, eine unvollständige letzte Reihe und zwei Musterreihen mit `SAMPLE`.

```sh
python3 referenz/programm.py fall112 fall327
python3 referenz/programm.py --dos fall112 fall327
```
