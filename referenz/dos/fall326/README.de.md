# Fall 326 · Datensatzauswahl beim Indexaufbau

Der Prüflauf vergleicht Schlüssel und Datensatznummern für `NEXT`, `RECORD`, `REST`, `WHILE`, `ALL` und `USECURRENT` in NTX und CDX. Bei NTX beginnt ein alleiniges `WHILE` am Schlüssel von Datensatz 1. Mit zusätzlichem `REST` beginnt es am aktuellen Datensatz. NTX baut mit `USECURRENT` im geprüften Ablauf einen vollständigen Index auf, auch wenn der vorherige Index nur einen Teil der Datensätze enthält. CDX übernimmt in diesem Fall die Datensatzauswahl des vorherigen Indexes. CDX erhält mit `ADDITIVE` den anderen Index und beginnt mit `CUSTOM` einen leeren, manuell befüllbaren Tag. NTX ersetzt bei `ADDITIVE` im Vergleich den vorherigen Index.

`SET OPTIMIZE` ändert die gelesene Einstellung. Die Reihenfolge und der Inhalt der Schlüssel sind mit und ohne `NOOPTIMIZE` gleich. Die beiden Filterläufe geben dieselben Datensätze und den Optimierungsgrad 2 zurück. Plypper führt den Filter zeilenweise aus.

```sh
python3 referenz/programm.py fall113 fall239 fall326
python3 referenz/programm.py --dos fall113 fall239 fall326
```
