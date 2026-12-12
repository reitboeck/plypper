# Fall 330 · Freie Text-Memo-Blöcke in DBFMEMO

Die Datei startet mit zwei Textmemos und einem leeren Feld. Der Prüflauf liest die Zeiger aus der DBF, misst nach dem Schließen die .FPT-Größe und öffnet die Tabelle erneut. Nach Ersetzen und Leeren verwendet DOS bei der dritten Zeile wieder Block 16. Plypper hängt den Text in Block 33 an. Der verbleibende Text nach `PACK` stimmt überein.

```sh
python3 referenz/dbfblob.py
python3 referenz/dbfblob.py --dos
```
