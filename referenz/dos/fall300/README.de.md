# Fall 300 · Bitmap-Steuerelemente im VGA-Modus

Der Vergleich liest die Pixel von Checkbox, Pushbutton und Dropdown-Listbox mit `GGETPIXEL()`. Er prüft beide Checkbox-Zustände, fehlende Dateien, die Vorgabe-Bitmaps, den Fokus und den gedrückten Zustand des Pushbuttons sowie seine Größe und die Versätze aus `BMPOFF` und `CAPOFF`. Beim Dropdown prüft der Test die Bitmap vor, während und nach dem Öffnen. Eine 16 × 16 Pixel große Farb-ICO-Datei prüft die Transparenz über einem blauen Hintergrund.

`ON.BMP`, `OFF.BMP`, `ICON.ICO` und `CHECK.BML` sind eigens erzeugte Testdateien. Plypper lädt Ressourcen aus der gleichnamigen BML-Datei und aus dem Programmverzeichnis, jeweils ohne Beachtung der Groß- und Kleinschreibung. Bei `ON.BMP` wählt der geprüfte DOS-Aufbau den gleichnamigen Eintrag aus `CHECK.BML`.

Der Vergleich hier deckt unkomprimierte 4-Bit-Bitmaps und die dargestellte 4-Bit-ICO-Datei bytegenau ab. Die Folgetests prüfen das Dithering für 8- und 24-Bit-Bitmaps sowie RLE4 und RLE8. [Fall 301](../fall301/README.de.md) · [Fall 302](../fall302/README.de.md)

```sh
python3 referenz/programm.py fall300
python3 referenz/programm.py --dos fall300
```

[CheckBox-GET](https://harbour.github.io/ng/c53g01c/ngb1c41.html) · [PushButton-GET](https://harbour.github.io/ng/c53g01c/ngb5961.html) · [ListBox-GET](https://harbour.github.io/ng/c53g01c/ngb388e.html)
