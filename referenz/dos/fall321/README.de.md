# Fall 321 · CA-Clipper · ISALPHA, ISDIGIT, STUFF und MLCOUNT

[English](README.md) · [Funktionsreferenz](../../../docs/referenz/clipper-funktionen.de.md)

Der Vergleich mit CA-Clipper 5.3 Intl. prüft bei `ISALPHA()` und `ISDIGIT()` alle 256 CP437-Bytewerte. Beide Funktionen betrachten das erste Zeichen. `ISALPHA()` erkennt die ASCII-Buchstaben A–Z und a–z, `ISDIGIT()` die Ziffern 0–9. Leere Zeichenfolgen und andere Typen liefern `.F.`.

`STUFF()` ersetzt einen Ausschnitt. Position und Länge werden als vorzeichenlose 16-Bit-Werte behandelt. Der Fall prüft Einfügen, Löschen, Anhängen, Brüche, Überläufe der 16-Bit-Werte und ungültige Typen. `MLCOUNT()` zählt Memozeilen bei verschiedenen Breiten und Tabstopps, mit und ohne Wortumbruch sowie bei harten und weichen Zeilenumbrüchen. Ein abschließender harter Zeilenumbruch erzeugt keine zusätzliche Zeile.

```sh
python3 referenz/programm.py fall321
python3 referenz/programm.py --dos fall321
```
