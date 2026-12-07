# Fall 307 · GFRAME

`GFRAME()` zeichnet einen 3D-Rahmen in VGA-Pixelkoordinaten. Drei Farbargumente bestimmen Hintergrund, helle und dunkle Kanten. Jede Farbe kann eine VGA-Palettennummer oder ein RGB-Array sein. `LLG_FILL`, `NIL` und ein ausgelassenes Stilargument füllen den Rahmen. `LLG_FRAME` zeichnet die Kanten und lässt das Feld zwischen den Innenkanten frei.

Der DOS-Vergleich prüft vertauschte Eckpunkte, ungleiche und überlappende Kantenbreiten, Nullbreiten, Clipping und alle vier Zeichenmodi. Das Original verwendet die rechte Breite für den linken Abstand der Innenkante und die linke Breite für den rechten Abstand. Der Zeichenmodus bleibt über `GMODE()` abfragbar. Zwei identische XOR-Aufrufe stellen den vorherigen Bildinhalt wieder her.

```sh
python3 referenz/programm.py fall307
python3 referenz/programm.py --dos fall307
```

[Light-Lib-Handbuch zu GFRAME](https://harbour.github.io/ng/c53g01c/ng5432e.html) · [Fall 306](../fall306/README.de.md) · [Fall 308](../fall308/README.de.md)
