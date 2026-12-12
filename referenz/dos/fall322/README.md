# Case 322 · CA-Clipper · Preprocessor output and errors

[Deutsch](README.de.md) · [Command reference](../../../docs/referenz/clipper-befehle.md)

`CHECK.PRG` checks `#stdout` in an active branch and skipped `#stdout` and `#error` directives in an inactive branch. Output retains quotation marks and macro names and includes a continuation line and an empty line.

`ERROR.PRG` collects three `C2074` errors, including one in `MSG.CH` and one on a continuation line. CA-Clipper 5.3 Intl. exits with compiler status 2. Plypper returns the same status, writing message text to stdout and diagnostics to stderr. JSON diagnostics use the same stream separation.

```sh
python3 referenz/programm.py fall322
python3 -m unittest discover -s tests -p test_project_cli.py
python3 referenz/programm.py --dos fall322
```
