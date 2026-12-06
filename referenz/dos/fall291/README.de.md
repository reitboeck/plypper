# Fall 291 · ListBox-GET-Klauseln im Textmodus

Dasselbe Programm mit `@ … GET … LISTBOX` läuft in CA-Clipper 5.3 und Plypper. Mit `DROPDOWN` sind anfangs nur der ausgewählte Eintrag und die Schaltfläche sichtbar. `SCROLLBAR` hängt eine vertikale Leiste an, deren `Total` der Zahl der Einträge entspricht. Auch eine kurze Liste kann ausdrücklich eine Leiste anfordern. Eine lange Liste ohne die Klausel behält ihren einfachen Rahmen. Die Zeilen- und Seitensprünge richten sich nach den sichtbaren Listeneinträgen. Der Test prüft die Umrechnung auf die kürzere Leiste.

Der Vergleich umfasst die Eigenschaften des GETs und der ListBox, die Auswahl, die Zeichen- und Farbattribute auf dem Bildschirm und den Bildschirmzustand beim Aufruf von `STATE`. Geprüft sind `CAPTION`, `MESSAGE`, `COLOR`, die Reihenfolge von `FOCUS`, `STATE`, `WHEN` und `VALID` bei Tastaturbedienung sowie die Ziele von `SEND` und `GUISEND`. Bei einer eigenen Dropdown-Palette ist die achte Farbe für die Schaltfläche vorgesehen.

```sh
python3 referenz/programm.py fall291
python3 referenz/programm.py --dos fall291
```

[Fall 292](../fall292/README.de.md) prüft das Formular mit Mausbedienung. [CA-Clipper-5.3-Befehlsreferenz](https://harbour.github.io/ng/c53g01c/ngb388e.html)
