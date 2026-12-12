# Fall 323 · Flipper-Statistik für Minimum und Maximum

Nach `AUTO_SCALE()` fragt das Programm Minimum, Maximum und Summe zweier Spalten ab. Spalte 0 enthält 10, 20 und 40. Spalte 1 enthält −2, 5 und 11.

Im geprüften DOS-Build liefern `RET_MIN()` und `RET_MAX()` dieselben Werte wie `RET_TOTAL()` (70 und 14). Plypper liefert gemäß Handbuch die Extrema (10/40 und −2/11). Der Prüflauf kontrolliert jede Ausgabe gegen ihren eigenen Sollwert.

```sh
python3 referenz/programm.py fall323
python3 referenz/programm.py --dos fall323
```
