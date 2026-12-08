# Fall 319 · CLIPPER.LIB · Anhalten mit AltD und Alt+D

[English](README.md) · [Stand der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das DOS-Programm wird mit `/B` kompiliert und mit dem Real-Mode-Debugger `CLDR.LIB` gelinkt. Der BIOS-Test sendet Alt+D einmal bei deaktiviertem Debugger und einmal nach `Set(_SET_DEBUG, 1)`. F5 setzt das Programm nach jedem Halt fort. Bei deaktiviertem Debugger kommt Alt+D im Programm an. Ein einzelnes F5 gelangt auch bei aktiviertem Debugger zum Programm. Die F5-Tasten nach `AltD()`, `AltD(NIL)`, `AltD("ignored")` und `AltD(2)` setzen den Debugger fort, und das Programm liest die darauffolgenden Tasten.

Der Plypper-Test vergleicht die sieben Ausgabezeilen und prüft fünf Halte an den jeweiligen Quellzeilen. Er prüft auch, dass ein gesetzter Quelltext-Haltepunkt bei deaktiviertem Debugger übersprungen wird. Der IDE-Adaptertest prüft das Anhalten und Fortsetzen durch `AltD()` über das Debug Adapter Protocol.

`python3 referenz/programm.py fall319` vergleicht Plypper mit dem aufgezeichneten Ergebnis. Mit `--dos` startet zusätzlich das Original.
