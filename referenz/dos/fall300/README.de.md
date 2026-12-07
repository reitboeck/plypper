# Fall 300 · Bitmap-Steuerelemente im VGA-Modus

Der Vergleich liest die Pixel von Checkbox, Pushbutton und Dropdown-Listbox mit `GGETPIXEL()`. Er prüft beide Checkbox-Zustände, fehlende Dateien, die Vorgabe-Bitmaps, den Fokus und den gedrückten Zustand des Pushbuttons sowie seine Größe und die Versätze aus `BMPOFF` und `CAPOFF`. Beim Dropdown prüft der Test die Bitmap vor, während und nach dem Öffnen. Eine 16 × 16 Pixel große Farb-ICO-Datei prüft die Transparenz über einem blauen Hintergrund.

`ON.BMP`, `OFF.BMP`, `ICON.ICO` und `CHECK.BML` sind eigens erzeugte Testdateien. Plypper lädt Ressourcen aus der gleichnamigen BML-Datei und aus dem Programmverzeichnis, jeweils ohne Beachtung der Groß- und Kleinschreibung. Bei `ON.BMP` wählt der geprüfte DOS-Aufbau den gleichnamigen Eintrag aus `CHECK.BML`.

Bytegenau geprüft sind unkomprimierte 4-Bit-Bitmaps und die dargestellte 4-Bit-ICO-Datei. Plypper bildet 8-Bit-Bitmaps auf die VGA-Palette ab. DOS-Dithering, 24-Bit- und komprimierte Bitmaps sind noch offen.

```sh
python3 referenz/programm.py fall300
python3 referenz/programm.py --dos fall300
```

[CheckBox-GET](https://harbour.github.io/ng/c53g01c/ngb1c41.html) · [PushButton-GET](https://harbour.github.io/ng/c53g01c/ngb5961.html) · [ListBox-GET](https://harbour.github.io/ng/c53g01c/ngb388e.html)
