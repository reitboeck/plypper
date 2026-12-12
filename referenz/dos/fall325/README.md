# Case 325 · DBFNDX recovery with two open indexes

The program searches a character index and a numeric index and reads the associated DBT memos. The runner changes one key in each index and the memo on a copy. A separate process exits with status 91 after writing the NDX and DBT files and before writing the DBF. On reopening, Plypper restores all four files byte for byte. DOS then reads the same data. The runner uses one set of files created by DOS and one created by Plypper.

```sh
python3 referenz/dbfndx.py
python3 referenz/dbfndx.py --dos
```
