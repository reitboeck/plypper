# Fall 252 · CLIPPER.LIB · Meldungstexte und Ja/Nein-Antworten

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das lokale CA-Clipper-5.3-Modul `NATMSGS` liefert die englischen Meldungen. Der Test vergleicht Meldung 1 bis 13 bytegenau, einschließlich der Leerzeichen in der Einfügeanzeige und der Bereichsmeldung. Hinzu kommen fehlende Argumente, explizites `NIL`, nichtnumerische Werte, abgeschnittene Nachkommastellen und die Reduktion auf eine 16-Bit-Meldungsnummer. Außerhalb der Meldungstabelle liefert Plypper eine leere Zeichenkette.

`IsAffirm()` und `IsNegative()` prüfen das erste Zeichen ohne Beachtung der Groß- und Kleinschreibung anhand der englischen Vorgabe `Y/N`. Der Test deckt längere Antworten, führende Leerzeichen, eingebettetes NUL, CP437-Zeichen und `SET EXACT ON` ab. `SET DATE GERMAN` ändert das Datumsformat und behält die eingelinkte Meldungssprache bei.

Mit `python3 referenz/programm.py fall252` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
