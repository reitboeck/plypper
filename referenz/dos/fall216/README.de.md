# Fall 216 · DBFBLOB · Eigenständiger FlexFile-Speicher

[English](README.md) · [BLOB-Referenz](../../../docs/referenz/dbfblob.de.md)

Die Programme legen eine eigenständige `RAW.DBV` mit `DBFBLOB` an. Sie importieren über `BLOBDirectImport()` eine Binärdatei und legen den Zeiger in einem verschachtelten Root-Array ab. Nach schreibgeschütztem Öffnen prüft der Vergleich die Root-Werte, Länge und Typ des referenzierten Blocks, die exakten Exportbytes und einen 16-Byte-Ausschnitt ab Byte 65.000.

`python3 referenz/dbfblob.py` liest die aufgezeichnete DOS-Datei und erzeugt eine weitere in Plypper. Mit `--dos` erzeugen beide Laufzeiten eine eigene Datei und lesen die der jeweils anderen Laufzeit. [Test mit indizierten Memo-Feldern](../fall215/README.de.md)

Der Wiederanlauftest beendet einen separaten Plypper-Prozess unmittelbar vor oder nach dem atomaren Austausch einer DBV-Testkopie. Vor dem Austausch bleibt die Datei bytegleich und enthält den alten Wurzelwert. Nach dem Austausch lesen DOS und Plypper den neuen Wurzelwert und die bisherigen Binärdaten. Ausgangspunkt sind jeweils eine in DOS und eine in Plypper erstellte DBV-Datei. Beschädigte Verweise auf Freispeicherseiten außerhalb der Datei oder auf einen Nutzdatenblock sperren die Aktualisierung. Gültige Nutzdaten lassen sich weiterhin lesen. Die Reparatur von Freispeicherlisten und Schäden in den Nutzdaten bleiben offen.
