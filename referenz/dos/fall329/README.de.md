# Fall 329 · Freie Blöcke und Wurzelwerte in DBFBLOB

Die Datei startet mit zwei direkt gespeicherten Werten. Nach Ersetzen, Leeren und erneutem Anlegen gibt DOS den Zeiger 1024 erneut aus. Beim Kürzen des Wurzelwerts verwendet es freien Platz und verkleinert die Datei. Plypper hängt neue Blöcke an. Beide Laufzeiten liefern nach erneutem Öffnen dieselben Inhalte. Die Zeilen protokollieren jeweils Dateigröße, die beiden direkten Zeiger und den Wurzelzeiger.

```sh
python3 referenz/dbfblob.py
python3 referenz/dbfblob.py --dos
```
