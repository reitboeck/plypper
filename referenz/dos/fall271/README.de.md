# Fall 271 · CLIPPER.LIB · GUIReader in einer gemischten GetList

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm setzt einen eigenen Reader für eine Checkbox. Er ruft einmal den gespeicherten Standardblock auf und einmal direkt `GUIReader()`. Ein gemischter `READ SAVE MSG AT` prüft das aktive GET, eine Ablehnung durch VALID, eine von WHEN übersprungene Checkbox, die Texteingabe im nächsten GET sowie Zeichen und VGA-Attribute der Statuszeile. Ein Durchlauf mit Escape prüft die Freigabe des Fokus und das Wiederherstellen des Meldungsbereichs.

Ein zweites Formular prüft die numerischen Variablen von Listbox und Optionsgruppe nach einer Pfeiltaste sowie vor und nach Ende der Bearbeitung. Für ein gewöhnliches READ mit Listbox und Standard-Readern behält Plypper das Verhalten aus [Fall 93](../fall93/README.de.md) bei. Dieser Fall verwendet einen Meldungsbereich und prüft das Reader-Verhalten des aktuellen DOS-Laufs.

Mit `python3 referenz/programm.py fall271` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
