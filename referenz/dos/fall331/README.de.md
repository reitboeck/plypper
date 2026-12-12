# Fall 331 · Überlappende Fenster, GET-Fokus und Escape

Zwei Clipper-Tools-Fenster überlappen sich. Der Prüffall wechselt den Fokus zwischen ihnen und vergleicht Zeichen, VGA-Farbattribute, Fensternummern und Cursorpositionen. Enter übernimmt den editierten Wert im ersten Fenster. Escape verwirft die Änderung im zweiten. Beim Schließen kommen zuerst die unteren Fensterzellen und dann die Zellen des Basisfensters wieder zum Vorschein.

```sh
python3 referenz/programm.py fall78 fall136 fall137 fall331
python3 referenz/programm.py --dos fall78 fall136 fall137 fall331
```
