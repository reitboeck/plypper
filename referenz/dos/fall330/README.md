# Case 330 · Free text memo blocks in DBFMEMO

Two memo fields start with text and a third is empty. The runner reads pointers from the DBF, measures the .FPT after closing, and reopens the table. After replacement and clearing, DOS reuses block 16 for the third record. Plypper appends the text in block 33. Both runtimes return the same surviving text after `PACK`.

```sh
python3 referenz/dbfblob.py
python3 referenz/dbfblob.py --dos
```
