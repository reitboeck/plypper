# Case 56 — Search state and strings

[Deutsch](README.de.md)

This program saves and restores active token and file searches. It checks the delimiters immediately surrounding the result of `TOKEN()` and uses `STRSWAP()` with one and two reference arguments.

`SAVETOKEN()` returns 15 bytes and `SAVEFSEEK()` returns 45 bytes. The snapshots hold runtime-specific data in Clipper. Plypper uses its own opaque values of the same length and restores them within the same run. Restoring a file search resumes the same DOS search cursor. If the cursor has already advanced, restoring it again resumes at its current position.

The portable run checks the first and second matches and the restored metadata in the host file system's enumeration order. The recorded DOS run returns `AA1.DAT` followed by `AA2.DAT`. Restoring a second time resumes from the advanced cursor, which yields an empty string after the last match.

```sh
python3 referenz/programm.py fall56
python3 referenz/programm.py --dos fall56
```
