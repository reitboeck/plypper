# Case 216 · DBFBLOB · Standalone FlexFile store

[Deutsch](README.de.md) · [BLOB reference](../../../docs/referenz/dbfblob.md)

The programs create a standalone `RAW.DBV` with `DBFBLOB`. They import a binary file through `BLOBDirectImport()` and put its pointer in a nested root array. After reopening the file read-only, the comparison checks the root values, the length and type of the referenced block, the exact exported bytes and a 16-byte slice beginning at byte 65,000.

`python3 referenz/dbfblob.py` reads the recorded DOS file and creates another one in Plypper. With `--dos`, both runtimes independently create and read the other's file. [Indexed memo field comparison](../fall215/README.md)

The recovery test exits a separate Plypper process immediately before or after atomically replacing a DBV test copy. Before replacement, the file remains byte-identical with its old root value. After replacement, DOS and Plypper read the new root value and the original binary data. The runner uses one DBV file created by each runtime. References to free pages outside the file or to a payload block prevent updates. Valid payload data remains readable. Repair of free lists and damaged payloads remains outside this recovery scope.
