# Case 320 · CLIPPER.LIB · EXP, LOG, and SQRT

[Deutsch](README.de.md) · [Function reference](../../../docs/referenz/clipper-funktionen.md)

The comparison with CA-Clipper 5.3 Intl. and its bundled Blinker covers positive, fractional, zero, and negative arguments. It checks the default `STR()` width and rounding with `SET DECIMALS TO 2` and `4`, as well as an explicit precision of eight places.

A negative argument to `SQRT()` returns zero. Zero and negative arguments to `LOG()` return a negative numeric value that `STR()` displays as asterisks. Invalid types raise `BASE/1096` for `EXP()`, `BASE/1095` for `LOG()`, and `BASE/1097` for `SQRT()`. The error block can supply a replacement value. The comparison covers formatting and ordering of the special `LOG()` result. Full DOS arithmetic on that value and very large exponential results remain outside its coverage.

```sh
python3 referenz/programm.py fall320
python3 referenz/programm.py --dos fall320
```
