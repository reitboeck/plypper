# Fall 324 · Freie Nutzdatenblöcke in DBXStore

Der Test schaltet die Kompression aus und misst nach jedem Schließen die Dateigröße. Löschen und erneutes Einfügen einer kleineren Zeichenkette vergibt in beiden Systemen Kennung 1 erneut. Der DOS-Build nutzt den Platz der gelöschten Zeichenkette für das erneute Einfügen und mehrere Änderungen der Kennung 2. Die Datei bleibt bei 18.560 Byte. Plypper hängt die Nutzdaten an und endet bei 19.392 Byte. Nach erneutem Öffnen liefern beide Systeme dieselben Zeichenketten.

```sh
python3 referenz/dbxstore.py
python3 referenz/dbxstore.py --dos
```
