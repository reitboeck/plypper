# Case 321 · CA-Clipper · ISALPHA, ISDIGIT, STUFF, and MLCOUNT

[Deutsch](README.de.md) · [Function reference](../../../docs/referenz/clipper-funktionen.md)

The comparison with CA-Clipper 5.3 Intl. checks all 256 CP437 bytes for `ISALPHA()` and `ISDIGIT()`. Both functions inspect the first character. `ISALPHA()` accepts ASCII A–Z and a–z, and `ISDIGIT()` accepts 0–9. Empty strings and other types return `.F.`.

`STUFF()` replaces part of a string. Position and length are interpreted as unsigned 16-bit integers. The case checks insertion, deletion, appending, fractional values, 16-bit wraparound, and invalid types. `MLCOUNT()` counts memo lines at different widths and tab stops, with and without word wrapping, and with hard and soft breaks. A trailing hard break adds no extra line.

```sh
python3 referenz/programm.py fall321
python3 referenz/programm.py --dos fall321
```
