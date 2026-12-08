# Fall 310 · GWRITEAT

`GWRITEAT()` zeichnet im VGA-Modus transparenten Text an einer Pixelposition. Die Schrift ist acht Pixel breit pro Zeichen. Die Rückgabe zählt bis zum ersten Nullbyte und ist auch im Textmodus verfügbar. `LLG_MODE_NIL` liefert die Breite ohne Zeichenoperation und speichert den Modus für weitere Aufrufe. Die vier Rastermodi ändern nur die Vordergrundpixel.

DOS zeichnet eine Glyphenspalte, wenn das Zeichen in der Breite ganz in den Ausschnitt passt. In der Höhe schneidet es die Glyphenzeilen am Ausschnitt ab. Die Prüfung umfasst beide Richtungen, Text am physischen Rand, RGB-Farbe, ausgelassene Argumente und explizites `NIL`.

Plypper verwendet die mitgelieferte freie Modern-DOS-Schrift. In der Zeile `font shape` weichen neun Pixel des Buchstabens `A` vom DOS-VGA-ROM ab. `RESULT.TXT` und `PLYPPER.TXT` halten beide erwarteten Ausgaben fest. Alle übrigen Zeilen stimmen überein. [Fall 313](../fall313/README.de.md) prüft geladene FND- und FNT-Schriften sowie Schriftstile.

```sh
python3 referenz/programm.py fall310
python3 referenz/programm.py --dos fall310
```

[Light-Lib-Handbuch zu GWRITEAT](https://harbour.github.io/ng/c53g01c/ng5cee0.html) · [Fall 309](../fall309/README.de.md)
