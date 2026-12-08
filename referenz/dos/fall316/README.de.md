# Fall 316 · CLIPPER.LIB · INKEY-Wartezeiten und Tastaturpuffer

[English](README.md) · [Stand der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm protokolliert `Inkey()`, `NextKey()` und `LastKey()` mit einer positiven Wartezeit und verschiedenen Ereignismasken. Bei leerem Puffer liefert die Wartezeit von 0,30 Sekunden nach einer messbaren Pause den Wert 0 und erhält `LastKey()`. Gepufferte Tasten sind auch mit Maske 0, einer reinen Mausmaske und einem unbekannten Maskenwert verfügbar. Die Form mit zwei Argumenten fragt bei einem fehlenden ersten Argument, `NIL` oder einer Zeichenfolge sofort ab.

`Set(_SET_TYPEAHEAD, nGroesse)` gibt die bisherige Puffergröße zurück und leert den Puffer auch bei unveränderter Größe. DOS übernimmt die unteren 16 Bits der angeforderten Größe und hebt Werte zwischen 1 und 49 auf 50 an. Die mit `KEYBOARD` eingespeiste Zeichenfolge mit 53 Zeichen lässt sich bei einer Puffergröße von 50 vollständig lesen.

`python3 referenz/programm.py fall316` vergleicht Plypper mit dem aufgezeichneten Ergebnis. Mit `--dos` startet zusätzlich das Original.
