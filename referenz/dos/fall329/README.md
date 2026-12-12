# Case 329 · Free blocks and root values in DBFBLOB

The file starts with two direct values. After replacement, clearing, and insertion, DOS reuses pointer 1024. When the root value shrinks, DOS reuses free space and reduces the file size. Plypper appends new blocks. Both runtimes return the same values after reopening. Each line shows the file size, the two direct pointers, and the root pointer.

```sh
python3 referenz/dbfblob.py
python3 referenz/dbfblob.py --dos
```
