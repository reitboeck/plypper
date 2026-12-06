# Fall 294 · SEND und GUISEND bei einem TBrowse-GET

Das Programm legt eine DBF mit zwei Datensätzen an und erzeugt einen TBrowse mit eigenen Ausgangskoordinaten. `@ … GET … TBROWSE` richtet den Browser auf das Rechteck des GET-Befehls ein. `SEND` setzt den Überschriftentrenner über `Get:Control`, `GUISEND` schreibt `Cargo` direkt am TBrowse-Objekt.

Der Vergleich prüft das Rechteck und die gesetzten Eigenschaften, den Bildschirminhalt vor `READ SAVE`, die gezeichnete Überschrift samt Trennlinie und Datensätzen sowie die per Tastatur erreichte Datensatznummer. Die gebundene Hilfsvariable behält ihren Ausgangswert.

```sh
python3 referenz/programm.py fall294
python3 referenz/programm.py --dos fall294
```

[CA-Clipper-5.3-Befehlsreferenz für TBrowse-GET](https://harbour.github.io/ng/c53g01c/ngb93cd.html)
