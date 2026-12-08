# Fall 315 · Aufrufstapel mit /B

Der DOS-Lauf übersetzt beide PRGs aus Fall 314 zusätzlich mit `/B`. Der Schalter fügt Debug-Informationen hinzu. Die Ausgabe aller drei Aufrufabfragen bleibt bytegleich zum DOS-Lauf ohne `/B`. Insbesondere liefert `ProcFile()` weiterhin eine leere Zeichenfolge. [Fall 314 mit Testquellen](../fall314/README.de.md)

```sh
python3 referenz/programm.py fall315
python3 referenz/programm.py --dos fall315
```
