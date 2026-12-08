# Fall 313 · GFNTLOAD, GFNTSET und GFNTERASE

`GFNTLOAD()` lädt 8×16-FND-Schriften und monochrome Windows-FNT-Rasterschriften der Versionen 2.0 und 3.0. Es liefert ein Schriftarray mit Kenndaten und einer Kennung. `GFNTSET()` wählt eine FND-Schrift für die VGA-Textausgabe und liefert den vorherigen Zeilenausschnitt der gewählten Schrift. Der Ausschnitt beginnt bei Zeile 1. `LLG_FNT_ROM` wählt die eingebaute Schrift. `GFNTERASE()` gibt eine geladene Schrift frei.

`GWRITEAT()` kann eine FND- oder proportionale FNT-Schrift direkt entgegennehmen und deren Breite auch ohne Ausgabe messen. Der Vergleich prüft Fettdruck, Kursivschrift und den Unterstreichungswert. Letzterer ändert bei der geprüften DOS-Rasterschrift die Ausgabe nicht. Die drei Schriftdateien sind eigens erzeugte Testdaten mit einfachen Bitmustern.

```sh
python3 referenz/programm.py fall313
python3 referenz/programm.py --dos fall313
```

[Light-Lib-Handbuch zu GFNTLOAD](https://harbour.github.io/doc/clc53.html#gfntload) · [Microsoft-Beschreibung des FNT-Formats](https://ftp.zx.net.nz/pub/Patches/ftp.microsoft.com/MISC/KB/en-us/65/123.HTM)
