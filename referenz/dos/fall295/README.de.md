# Fall 295 · SEND bei einem Text-GET

Dasselbe Formular läuft in CA-Clipper 5.3 und Plypper. `SEND` führt vor der ersten Anzeige eine Nachricht am GET-Objekt aus. Der Fall prüft `VarPut()`, Änderungen an `Picture` und `Col` sowie einen ausdrücklichen Aufruf von `ColorDisp()`. Geprüft sind auch `@ … SAY … GET`, die Feldtrennzeichen und `COLOR` zusammen mit einer eigenen `SEND`-Klausel.

Der Vergleich erfasst die GET-Eigenschaften, die Bildschirmzeichen samt Farbattributen und die gebundenen Werte nach der Tastatureingabe mit `READ SAVE`. Ein längerer Text aus `VarPut()` bestimmt die anfängliche Breite des GET-Felds.

```sh
python3 referenz/programm.py fall295
python3 referenz/programm.py --dos fall295
```

[CA-Clipper-5.3-Befehlsreferenz für GET](https://harbour.github.io/ng/c53g01c/ngacf16.html) · [SEND bei GUI-GETs](../fall293/README.de.md)
