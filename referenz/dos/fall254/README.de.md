# Fall 254 · CLIPPER.LIB · Konsolengerätemodus

[English](README.md) · [Unterstützung der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm fragt den DOS-Konsolenmodus ab und wechselt zwischen `FD_RAW` (1) und `FD_COOKED` (2). Die Funktion gibt den vorherigen Modus zurück. Bei weggelassenem Modus fragt sie den aktuellen Wert ab. Explizites `NIL`, nichtnumerische Werte sowie Zahlen, die nach Umwandlung in einen 16-Bit-Selektor von 1 abweichen, wählen den Textmodus. Der Test prüft das Standardhandle, die 16-Bit-Umwandlung, beide Schreibweisen und die Auswirkung auf `FError()`.

Der Hostvergleich prüft den Konsolenmodus als Zustand im IDE-Textpanel. Ein POSIX-Pseudoterminaltest prüft die geschriebenen Bytes in beiden Modi bei einem geöffneten Terminalhandle und die Wiederherstellung der Terminaleinstellungen.

Mit `python3 referenz/programm.py fall254` gegen die Aufzeichnung testen. `--dos` startet zusätzlich das Original.
