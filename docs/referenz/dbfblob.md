# DBFBLOB.LIB

[Deutsch](dbfblob.de.md) · [DBF and memo formats](../formate.md#dbf-indexes-and-memos)

Use `BLOBIMPORT()` to store a file in a memo field and `BLOBEXPORT()` to extract it. The field number comes from `FieldPos()`. The file names take no default extension. In a shared work area, lock the record before importing. A read-only work area can export.

```clipper
#include "BLOB.CH"
REQUEST DBFMEMO
REQUEST DBFNTX

MemoSetSuper("DBFNTX")
SET MFILEEXT TO ".FPT"
USE ITEMS SHARED VIA "DBFMEMO" INDEX BYCODE
IF DbSeek("PHOTO") .AND. RLock()
   IF BLOBImport(FieldPos("PAYLOAD"), "PHOTO.BIN")
      BLOBExport(FieldPos("PAYLOAD"), "COPY.BIN", BLOB_EXPORT_OVERWRITE)
   ENDIF
   DbUnlock()
ENDIF
```

With `BLOB_EXPORT_OVERWRITE`, the exported file contains the exact stored bytes. In the tested DOS build, `BLOB_EXPORT_APPEND` starts at the last byte of a nonempty target. Use overwrite for binary file exchange. [CA-Clipper guide](https://harbour.github.io/doc/clc53.html#blobimport) · [Field exchange against DOS](../../referenz/dos/fall215/README.md)

`REQUEST DBFBLOB` and `USE … VIA "DBFBLOB"` open a standalone FlexFile 3 store. `DbCreate("RAW", {}, "DBFBLOB")` creates `RAW.DBV`. The `BLOBDirect*()` functions work with a block pointer, and `BLOBRoot*()` store, read and lock a value at the file root. The DOS comparison checks file import and export, a partial read and a persistent root array containing strings, numbers, dates, logical values, NIL and nested arrays. When replacing a direct BLOB, keep the returned pointer. Plypper appends new blocks. [Standalone exchange against DOS](../../referenz/dos/fall216/README.md)

## Free blocks and recovery

The comparison measures reuse and file size for direct BLOBs and the root value. DOS reuses released space. Plypper appends new blocks. [Case 329](../../referenz/dos/fall329/README.md)

The recovery test exits a separate Plypper process immediately before or after atomically replacing a DBV test copy. Before replacement, the file remains byte-identical with its old root value. After replacement, DOS and Plypper read the new root value and the original binary data. The runner uses one DBV file created by each runtime. References to free pages outside the file or to a payload block prevent updates. Valid payload data remains readable. Repair of free lists and damaged payloads remains outside this recovery scope.

```sh
python3 referenz/dbfblob.py
python3 referenz/dbfblob.py --dos
```

The recorded cases can run without DOS. For a fresh exchange in both directions set `DBFBLOB_ROOT` to an installation with `LIB/DBFBLOB.LIB`, `LIB/DBFMEMO.LIB` and `LIB/LLIBCE.LIB`. The runner builds the original programs with CA-Clipper 5.3 and Blinker and runs them in DOSBox-X. [DOS setup](../../referenz/dos/README.md)
