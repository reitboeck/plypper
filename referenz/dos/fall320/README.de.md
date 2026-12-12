# Fall 320 · CLIPPER.LIB · EXP, LOG und SQRT

[English](README.md) · [Funktionsreferenz](../../../docs/referenz/clipper-funktionen.de.md)

Der Vergleich mit CA-Clipper 5.3 Intl. und dem mitgelieferten Blinker prüft positive Werte, Brüche, Null und negative Eingaben. `STR()` zeigt die Standardbreite und die Rundung bei `SET DECIMALS TO 2` und `4` sowie mit acht ausdrücklich angeforderten Nachkommastellen.

`SQRT()` liefert bei einem negativen Argument null. `LOG()` liefert bei Null und negativen Argumenten einen negativen numerischen Wert, den `STR()` mit Sternchen ausgibt. Ungültige Typen melden `BASE/1096` bei `EXP()`, `BASE/1095` bei `LOG()` und `BASE/1097` bei `SQRT()`. Der Fehlerblock kann einen Ersatzwert liefern. Weitere DOS-Arithmetik mit dem Sonderwert und sehr große Exponentialwerte bleiben offen.

```sh
python3 referenz/programm.py fall320
python3 referenz/programm.py --dos fall320
```
