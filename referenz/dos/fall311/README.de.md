# Fall 311 · GSETPAL

`GSETPAL()` gibt die aktuelle Palette zurück. Ein gültiger Index liefert den bisherigen RGB-Dreierwert. Ein Index mit RGB-Array oder drei einzelnen Komponenten ändert den Eintrag. Ein Array von RGB-Dreierwerten setzt die Einträge ab Index null. Der Rückgabewert lässt sich zum Wiederherstellen der Palette verwenden.

Im DOS-Vergleich bleiben von jeder Komponente die oberen sechs Bits des niederwertigen Bytes erhalten. Ein Wert von 63 wird als 60 zurückgelesen, 255 als 252. Der Test prüft ungültige Indizes, den Wechsel zwischen Text und VGA und den unveränderten Index eines bereits gezeichneten Pixels nach einer Farbänderung.

```sh
python3 referenz/programm.py fall311
python3 referenz/programm.py --dos fall311
```

[Light-Lib-Handbuch zu GSETPAL](https://harbour.github.io/doc/clc53.html#gsetpal)
