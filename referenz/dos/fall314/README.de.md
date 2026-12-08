# Fall 314 · ProcName, ProcLine und ProcFile

`ProcName(nTiefe)` und `ProcLine(nTiefe)` lesen einen aktiven Aufruf. Tiefe 0 bezeichnet den aktuellen Aufruf, Tiefe 1 dessen Aufrufer. Wird die Tiefe ausgelassen, gilt 0. Die DOS-Funktionen kürzen numerische Tiefen auf eine vorzeichenbehaftete 16-Bit-Zahl. Außerhalb des Aufrufstapels liefern sie eine leere Zeichenfolge bzw. 0. Bei Tiefe −1 gibt `ProcName()` den Namen `PROCNAME` zurück.

Der Vergleich umfasst zwei PRG-Module, statische Routinen, geschachtelte Codeblöcke, Makroaufrufe und einen Fehlerblock. Routinen melden den Namen mit höchstens zehn Zeichen und die ausgeführte Quellzeile. Ein Codeblock meldet die Zeile seiner Definition und setzt `(b)` vor den Namen der definierenden Routine. Bei `Eval()` folgt auf den Codeblock direkt der Aufrufer. Bei `AEval()` ist die Bibliotheksfunktion mit Zeile 0 sichtbar. Nach `RECOVER` ist der Stapel wieder auf dem Stand des Aufrufers.

`ProcFile()` liefert im geprüften CA-Clipper 5.3 eine leere Zeichenfolge. Älterer Plypper-Bytecode ohne Zeileninformationen liefert bei `ProcLine()` 0. [Fall 315 mit DOS-Debug-Informationen](../fall315/README.de.md)

```sh
python3 referenz/programm.py fall314
python3 referenz/programm.py --dos fall314
```

[Clipper-Referenz zu ProcName](https://harbour.github.io/doc/clc53.html#procname) · [Clipper-Referenz zu ProcLine](https://harbour.github.io/ng/c53g01c/ng8dc3d.html)
