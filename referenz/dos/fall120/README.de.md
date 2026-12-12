# Fall 120 – Class(y)-Fehler bei Zugriff und Nachricht

[English](README.md)

Vergleicht Fehlerobjekte bei fehlenden Nachrichten, beim Lesen und Schreiben privater und geschützter Felder und beim Aufruf solcher Methoden. Ein skalarer Wert und der Unterschied zwischen Klassen- und Instanznachrichten sind einbezogen.

Eine Zuweisung von außen auf `sealed READONLY` meldet `CLASS(Y)/42`. Das Feld bleibt beim intern gesetzten Wert 28. Für die Weiterleitung an eine fehlende Methode meldet der Fehlerblock `CLASS(Y)/20` samt Name der Zielnachricht.

`python referenz/programm.py fall120` prüft den portablen Sollwert. Mit `--dos` wird die lokale Originalinstallation für den Vergleich gestartet. [Einrichtung der Originalwerkzeuge](../fall60/README.de.md)
