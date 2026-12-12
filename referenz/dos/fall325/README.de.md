# Fall 325 · DBFNDX-Wiederanlauf mit zwei geöffneten Indizes

Das Programm sucht über einen Text- und einen Zahlenindex und liest die zugehörigen DBT-Memos. Der Prüflauf ändert auf einer Kopie einen Schlüssel in beiden Indizes und das Memo. Ein eigener Prozess endet mit Status 91 nach dem Schreiben von NDX und DBT und vor dem Schreiben der DBF. Beim Öffnen stellt Plypper alle vier Dateien bytegleich wieder her. DOS liest anschließend dieselben Daten. Der Lauf verwendet jeweils eine in DOS und eine in Plypper erstellte Datei als Ausgangspunkt.

```sh
python3 referenz/dbfndx.py
python3 referenz/dbfndx.py --dos
```
