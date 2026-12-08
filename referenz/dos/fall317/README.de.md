# Fall 317 · CLIPPER.LIB · INKEY mit verzögerten BIOS-Tasten

[English](README.md) · [Stand der CA-Clipper-Bibliotheken](../../../docs/referenz/ca-clipper.de.md)

Der DOS-Lauf speist `q`, Pfeil rechts, `x`, `y` und `Z` über den BIOS-Tastaturpuffer in aufeinanderfolgenden Zeitintervallen ein. Die erste Taste trifft erst nach Ablauf des Betrags der negativen Wartezeit ein. Ein einzelnes negatives Argument, `NIL` oder eine Zeichenfolge lässt `Inkey()` auf Eingabe warten. Eine physische Taste ist auch mit reiner Mausmaske lesbar. Bei positiver Wartezeit liefert `Inkey()` die Taste, wenn sie rechtzeitig eintrifft. `NextKey()` zeigt die anstehende Taste und erhält `LastKey()`.

Plypper erhält dieselbe Tastenfolge über die Terminaleingabe. Die Python-Tastaturtests prüfen zusätzlich, dass die negative Wartezeit und die Form mit einem einzelnen `NIL`-Argument blockierend lesen.

`python3 referenz/programm.py fall317` vergleicht Plypper mit dem aufgezeichneten Ergebnis. Mit `--dos` startet zusätzlich das Original.
