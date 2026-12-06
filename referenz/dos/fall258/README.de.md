# Fall 258 · CLIPPER.LIB · Direkte GET-Vor- und Nachprüfung

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm initialisiert den READ-Abbruchstatus und ruft `GetPreValidate()` und `GetPostValidate()` direkt auf. Es prüft die vollständigen und gekürzten Namen, das optionale Meldungsargument, ein abgelehntes `WHEN` und den Änderungsstatus rund um die Callbacks. `GetPostValidate()` weist den bearbeiteten Wert vor `VALID` zu. Bei Escape entfallen Zuweisung und Callback. `ReadKill()` und `CLEAR GETS` setzen den GET-Exitstatus auf `GE_ESCAPE`.

Bei einem ungültigen Datum bleiben Bearbeitungspuffer und gebundener Datumswert erhalten. Bei aktiver Statusanzeige bleibt die Bestätigungstaste im Puffer. Der Fall vergleicht auch die Fehlercodes für ungültige GET-Objekte und ein nichtlogisches `WHEN`-Ergebnis. Geprüft sind Standard-Text-GETs. [CA-Clipper-Referenz zu GetPostValidate](https://harbour.github.io/ng/c53g01c/ng512fb.html)

Mit `python3 referenz/programm.py fall258` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
