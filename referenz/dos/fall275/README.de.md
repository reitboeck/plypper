# Fall 275 · CLIPPER.LIB · Mausklicks bei RadioGroup und PushButton

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Der Test prüft den Rahmen der Optionsgruppe, die Bereiche der Optionsfelder und die Zwischenräume. Er übergibt Klick- und Doppelklickcodes an `GUIApplyKey()` und vergleicht die Auswahl, die gebundene Variable, den Abschlusscode und das Ziel-GET.

Bei der Drucktaste prüft der Test den Trefferbereich, direkte Klicks mit und ohne Fokus und den Wechsel von der Optionsgruppe zur Drucktaste während `READ SAVE`. Der Puffer ist während des Zustandsblocks `.T.` und danach wieder `.F.`. Der DOS-Test puffert Tasten für die Warteschleife der Original-Drucktaste und prüft den Zustandswechsel mit künstlich eingespeisten Ereignissen.

Mit `python3 referenz/programm.py fall275` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
