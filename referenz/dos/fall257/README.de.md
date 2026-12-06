# Fall 257 · CLIPPER.LIB · Text-GETs erzeugen

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

`GetNew()` erzeugt ein GET-Objekt mit Variablenbindung, Name, Picture und vierteiliger Farbangabe. Der Test prüft, dass beim Erzeugen Bildschirm und Cursor unverändert bleiben und der Bindungsblock erst beim Zugriff ausgewertet wird. Danach prüft er Anzeige, Fokusfarben, Bearbeitung und die Übernahme in die gebundene Variable.

Der Fall deckt weggelassene Koordinaten und Namen, ein ungebundenes GET, Standardfarben und explizite Farben sowie ein numerisches GET ohne Picture ab. Der Bildschirmvergleich erfasst Zeichen und VGA-Attribute.

Mit `python3 referenz/programm.py fall257` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
