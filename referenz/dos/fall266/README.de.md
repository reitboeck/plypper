# Fall 266 · CLIPPER.LIB · READ-Format setzen und READ abbrechen

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

`__SetFormat()`, auch als `__SetForma()` exportiert, setzt den Formatblock. Ein fehlendes Argument oder ein Wert eines anderen Typs entfernt ihn. Der Vergleich prüft, dass der Block vor READ ausgeführt wird und nach dessen Rückkehr wieder zur Verfügung steht.

Ein SET-KEY-Block ruft beim Bearbeiten des ersten von zwei GETs `__KillRead()` auf. Der Test vergleicht den Abschlusscode, den übernommenen Text, den Änderungsstatus, die erhaltene GetList und ein erneutes READ derselben Felder. Er prüft außerdem den Zustand in gewöhnlichen WHEN- und VALID-Blöcken sowie die Cursorposition bei leerer GetList.

Mit `python3 referenz/programm.py fall266` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
