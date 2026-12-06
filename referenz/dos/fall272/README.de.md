# Fall 272 · CLIPPER.LIB · TBReader und die TBrowse-Tastenbelegung

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm delegiert von einem eigenen GET-Reader an `TBReader()` und navigiert in einer DBF mit zwei Datensätzen. `TBrowse:SetKey()` setzt drei lokale Tastenblöcke. Einer verarbeitet die Taste, einer reicht sie an SET KEY des GET-Systems weiter, und einer verlässt den Browse mit dem Escape-Abschlusscode. Der Test entfernt außerdem eine Tastenbelegung, setzt einen Ersatzblock für unbelegte Tasten und ruft `TBrowse:ApplyKey()` direkt auf. [CA-Clipper-Referenz zur TBrowse-Tastenbelegung](https://www.itlnet.net/programming/program/reference/c53g01c/ng160f9b.html)

Verglichen werden die DBF-Position, WHEN und VALID, die wiederhergestellte AutoLite-Einstellung und die Statuszeile während und nach READ. Der Test erfasst den Datensatz nach der ersten Navigationstaste. Unter DOS kann ein gepufferter Tastendruck bereits während eines Zwischenschritts beim Bildschirmaufbau einen Block aufrufen. Plypper zeichnet den sichtbaren Ausschnitt in einem Durchgang.

Mit `python3 referenz/programm.py fall272` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
