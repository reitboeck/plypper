# Case 295 · SEND on a text GET

The same form runs in CA-Clipper 5.3 and Plypper. A `SEND` clause runs on the Get object before the first display. The case checks `VarPut()`, changes to `Picture` and `Col`, and an explicit `ColorDisp()` call. It also checks `@ … SAY … GET`, field delimiters, and the `COLOR` clause in a command that has its own `SEND`.

The test records Get properties, screen characters and attributes, and the values after keyboard editing with `READ SAVE`. A `VarPut()` call with a longer string determines the initial width of the field.

```sh
python3 referenz/programm.py fall295
python3 referenz/programm.py --dos fall295
```

[CA-Clipper 5.3 GET command reference](https://harbour.github.io/ng/c53g01c/ngacf16.html) · [SEND on GUI GETs](../fall293/README.md)
