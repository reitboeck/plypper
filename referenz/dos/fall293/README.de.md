# Fall 293 · SEND und GUISEND bei Schaltflächen-GETs

Dasselbe Formular läuft in CA-Clipper 5.3 und Plypper. `SEND` adressiert das GET, `GUISEND` dessen CheckBox, PushButton oder RadioGroup. Bei der CheckBox setzen beide Klauseln dieselbe Eigenschaft. So prüft der Fall, dass `SEND` zuerst ausgeführt wird, selbst wenn es im Befehl später steht. Weitere Prüfungen decken einen GET-Methodenaufruf, eine Nachricht an einen einzelnen RadioButton in seiner Gruppe und jede der beiden Klauseln für sich ab.

Verglichen werden die gebundenen Werte, die Eigenschaften der Steuerelemente, die Bildschirmzeichen und ihre Farben sowie die Reihenfolge der Rückrufe vor und nach einem tastaturgesteuerten `READ SAVE`.

```sh
python3 referenz/programm.py fall293
python3 referenz/programm.py --dos fall293
```

[CheckBox-GET](https://harbour.github.io/ng/c53g01c/ngb1c41.html) · [PushButton-GET](https://harbour.github.io/ng/c53g01c/ngb5961.html) · [RadioGroup-GET](https://harbour.github.io/ng/c53g01c/ngb7d06.html)
