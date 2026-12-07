# Fall 296 · Bitmap- und Pixelklauseln von GUI-GETs im Textmodus

Dasselbe Textformular läuft in CA-Clipper 5.3 und Plypper. Ein CheckBox-GET nimmt `BITMAPS` an. Beim PushButton-GET sind es `SIZE X … Y …`, `CAPOFF X … Y …`, `BITMAP` und `BMPOFF X … Y …`. Ein ListBox-GET nimmt `BITMAP` für die Dropdown-Schaltfläche an. Die Werte lassen sich am jeweiligen Steuerelement auslesen. Für die Textanzeige und Maustreffer gelten weiterhin die Bildschirmzellen.

Verglichen werden die Vorgabewerte, die Auswertungsreihenfolge der PushButton-Argumente, Zuweisungen mit Dezimal- und Negativwerten sowie Fehler bei falschen Datentypen. Eine gewöhnliche ListBox behält bei einer Zuweisung ihren voreingestellten Bitmap-Namen. Der Fall deckt das Verhalten der Klauseln im Textmodus ab.

```sh
python3 referenz/programm.py fall296
python3 referenz/programm.py --dos fall296
```

[CheckBox-GET](https://harbour.github.io/ng/c53g01c/ngb1c41.html) · [PushButton-GET](https://harbour.github.io/ng/c53g01c/ngb5961.html) · [ListBox-GET](https://harbour.github.io/ng/c53g01c/ngb388e.html)
