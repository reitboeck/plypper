# Fall 133 · Drucker- und Plottergrafik

[English](README.md)

Das Programm öffnet PostScript- und HP-GL-Dateien, zeichnet eine Linie und prüft ihre Gerätekoordinaten. Es erzeugt eine synthetische Druckertabelle, lädt das Profil anhand der Kennung und prüft Auflösung, Optionen, Lesen und Ändern einer Schraffur sowie die Streifenmaße. Verglichen werden die 15 Zeilen in `RESULT.TXT`. Datum, Kopfzeilen und vollständige Ausgabedateien können abweichen.

Der Prüflauf vergleicht die vollständigen Dateien beider Laufzeiten. Für die DOS-PostScript-Datei blendet er den variablen Wert in `%%CreationDate` aus. Die Gerätekoordinaten der Linie stimmen überein. Plypper führt den PostScript-Pfad mit `stroke` aus und setzt in HP-GL das konfigurierte `VS42`. Die DOS-Dateien verwenden andere Kopfzeilen und eine andere Folge der Plotterbefehle.

```sh
python3 referenz/programm.py fall133
python3 referenz/programm.py --dos fall133
```

[DOS-Toolchain](../fall125/README.de.md) · [Grafikausgabe](../../../docs/referenz/flipper-output.de.md)
