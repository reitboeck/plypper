# Case 326 · Select records when building indexes

The runner compares keys and record numbers for `NEXT`, `RECORD`, `REST`, `WHILE`, `ALL`, and `USECURRENT` in NTX and CDX. In NTX, `WHILE` alone starts at the key of record 1. Adding `REST` starts it at the current record. NTX builds a full index with `USECURRENT` in the tested sequence, including when the preceding index covers only a subset. CDX carries over the preceding index's selection. In CDX, `ADDITIVE` retains the other index and `CUSTOM` creates an empty tag that accepts manually added keys. NTX replaces the preceding index in the `ADDITIVE` comparison.

`SET OPTIMIZE` changes the value returned by `SET()`. Both builds produce the same keys with and without `NOOPTIMIZE`. Both filtered runs return the same records and optimization level 2. Plypper evaluates the filter record by record.

```sh
python3 referenz/programm.py fall113 fall239 fall326
python3 referenz/programm.py --dos fall113 fall239 fall326
```
