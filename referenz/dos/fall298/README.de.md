# Fall 298 · GMODE und die Einstellung SET VIDEOMODE

Das Original startet in einem Textraster von 80 × 50 Zeichen und kehrt nach dem VGA-Wechsel zu 80 × 25 zurück. Der Vergleich prüft die von `Set(40,nModus)` zurückgegebenen Einstellungen, die elf Elemente von `GMode()` und die Konstanten aus `LLIBG.CH` für Pixelgröße, Zeichengröße und aktiven Modus.

`GMode(nModus)` liefert die bisherige Treiberinformation und schaltet den aktiven Treibermodus um. `Set(40)` meldet die zuletzt angenommene Einstellung. Der Fall prüft außerdem nicht unterstützte Moduswerte und Pixelkoordinaten außerhalb des VGA-Bildschirms.

```sh
python3 referenz/programm.py fall298
python3 referenz/programm.py --dos fall298
```

[CA-Clipper-5.3-Referenz für GMODE](https://harbour.github.io/ng/c53g01c/ng56062.html) · [Fall 297](../fall297/README.de.md)
