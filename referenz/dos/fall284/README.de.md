# Fall 284 · CLIPPER.LIB · Eigenständiger PushButton

[English](README.md) · [Unterstützung für CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Das Programm erzeugt mit `PushButton()` eine Schaltfläche im Textmodus und vergleicht Vorgabewerte, Anzeigezustände und Trefferbereiche. Der Vergleich prüft den einzeiligen Stil mit Begrenzungszeichen und den dreizeiligen Rahmen einschließlich Tastenkürzel und Bildschirmattributen.

`Select()` ruft den Zustandsblock einer fokussierten Schaltfläche bei gesetztem Puffer auf und lässt die Schaltfläche danach wieder los. Mit numerischem Tastencode verbraucht die Methode Wiederholungen und das erste abweichende Ereignis vor dem Aufruf des Blocks. Das Programm vergleicht außerdem Enter, Leertaste und Escape für eine eigenständige Schaltfläche, die über `GUIReader()` an ein GET gebunden ist, sowie einen über `GUIApplyKey()` übergebenen Klickcode.

Ein Python-Regressionstest übergibt das Drücken und Loslassen der Maustaste an `READ`. Er prüft, dass ein Klick auf die Beschriftung der CheckBox ihren Wert umschaltet und ein Klick auf den PushButton den Fokus wechselt und seinen Zustandsblock einmal ausführt.

`python3 referenz/programm.py fall284` vergleicht mit der Aufzeichnung. Mit `--dos` läuft ein frischer Vergleich mit CA-Clipper.
