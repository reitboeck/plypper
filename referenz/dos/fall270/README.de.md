# Fall 270 · CLIPPER.LIB · Abschlusstasten für TBrowse und GET-Alt-Kürzel

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm ruft `TBApplyKey(oGet, oBrowse, aGetList, nTaste, NIL, aMeldung)` auf und vergleicht die GET-Abschlusscodes und den aktuellen Datensatz. Tab, Umschalt+Tab, Eingabetaste, Strg+Ende und Escape wirken auf das GET. Bei Pfeiltasten, Bild ab und Strg+Pos1 bleibt der Datensatz bei diesem Aufruf stehen. Ein SET-KEY-Block fängt Tab ab.

Bei Alt-Kürzeln suchen `TBApplyKey()` und `GUIApplyKey()` in der GetList nach der mit `&` markierten Beschriftung. Die Suche beginnt nach dem aktiven Feld und setzt am Listenanfang fort. Der Test prüft VALID und WHEN, ein abgelehntes Ziel und die Nummer des nächsten GETs in `ReadStats(12)`. Die Vergleiche laufen mit Tastatureingaben ohne Menüobjekt.

Mit `python3 referenz/programm.py fall270` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
