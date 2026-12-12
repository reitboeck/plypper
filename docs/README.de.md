# Plypper-Dokumentation

[English](README.md)

Neu bei Plypper? [Kompiliere und starte das Einstiegsprojekt](../README.de.md#erstes-projekt-ausführen). Die Rezepte unten arbeiten mit den Beispielen aus diesem Repository. Die Referenzen beschreiben das Verhalten der aktuellen Plypper-Toolchain.

| Bereich | Referenz | How-to |
| --- | --- | --- |
| CA-Clipper 5.3 | [Befehle](referenz/clipper-befehle.de.md) · [Funktionen](referenz/clipper-funktionen.de.md) | [Eine DBF anlegen, indizieren und exportieren](howtos/clipper-dbf.de.md) |
| Clipper Tools 3 | [Tools-Funktionen und Headerbefehle](referenz/clipper-tools.de.md) | [Teilenummern und Textfelder aufbereiten](howtos/tools-text.de.md) |
| Flipper 5.0 | [VGA-Grafik, Palette und Eingabe](referenz/flipper.de.md) | [Ein VGA-Muster zeichnen und mit Esc beenden](howtos/flipper-vga.de.md) |
| Class(y) 2.4b | [Klassen, Mitglieder und Nachrichten](referenz/classy.de.md) | [Einen Zähler mit Unterklasse schreiben](howtos/classy-zaehler.de.md) |
| SuperClass | [Headerbefehle und Laufzeitfunktionen](referenz/superclass.de.md) | [Ein Konto mit schreibgeschütztem Stand und Bonusklasse bauen](howtos/superclass-konto.de.md) |
| DBFNDX.LIB | [Treiber und Kompatibilitätsstand](referenz/dbfndx.de.md) | [DOS-Vergleich](../referenz/dos/fall209/README.de.md) |
| DBFMDX.LIB | [Treiber und Kompatibilitätsstand](referenz/dbfmdx.de.md) | [DOS-Vergleich](../referenz/dos/fall211/README.de.md) |
| DBFMEMO.LIB | [Treiber und Kompatibilitätsstand](referenz/dbfmemo.de.md) | [DOS-Vergleich](../referenz/dos/fall213/README.de.md) |
| DBFBLOB.LIB | [BLOB-Funktionen und Dateiaustausch](referenz/dbfblob.de.md) | [DOS-Vergleich](../referenz/dos/fall215/README.de.md) |
| DBXSTORE.LIB | [DBX-Dateien und Kompatibilitätsstand](referenz/dbxstore.de.md) | [DOS-Vergleich](../referenz/dos/fall217/README.de.md) |
| CLIPPER.LIB / EXTEND.LIB | [Bibliotheksfunktionen und DOS-Abdeckung](referenz/ca-clipper.de.md) | [DOS-Vergleich](../referenz/dos/fall219/README.de.md) |

## Bestehende Projekte

- [Kompatibilitätsprofile und bekannte Unterschiede](clipper-syntax.de.md)
- [PRG, CLP und Projektdateien, DBF-Dateiaustausch und Compilerdiagnosen](formate.de.md)
- [Textbildschirm, IDE und Grafikprotokoll](textbildschirm.de.md)
- [Zurück zu den Beispielen und Referenztests](../CONTRIBUTING.de.md)

Eckige Klammern in einer Syntaxangabe kennzeichnen optionale Teile. Das Zeichen `|` trennt Alternativen. Namen wie `cText`, `nZeile`, `lAktiv`, `dDatum`, `aWerte`, `bBlock`, `oObjekt` und `xWert` stehen für Argumente. `@Variable` übergibt eine Variable per Referenz. Die Befehls- und Funktionsnamen lassen sich in PRG-Quellen unabhängig von der Groß- und Kleinschreibung verwenden.

Ein verlinkter DOS-Fall belegt die dort gezeigte Variante. Die deutschen Beschreibungen und Beispiele hier sind für Plypper geschrieben. Die [DOS-Referenzumgebung](../referenz/dos/README.de.md) beschreibt, wie die Vergleiche entstehen.

## Projektlogo

Das offizielle Plypper-Logo besteht aus dem gestuften blauen P mit mintgrünem Block und dem Schriftzug Plypper. Die Originaldatei liegt hier im Repository. [Plypper-Logo als PNG](assets/plypper-logo.png)
