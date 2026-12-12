# CA-Clipper 5.3 – Funktionsreferenz

[English](clipper-funktionen.md)

Die Signaturen zeigen die in Plypper verfügbaren Aufrufe im dokumentierten Profil. Funktionen für Datenbanken beziehen sich ohne Alias auf den aktuellen Arbeitsbereich. Zahlen für Datensätze, Arrayelemente und Zeichenpositionen beginnen in der Regel bei 1. Textkoordinaten beginnen bei 0. [Befehle](clipper-befehle.de.md) · [Clipper Tools](clipper-tools.de.md)

## Arrays und Codeblöcke

| Aufruf | Ergebnis und Wirkung |
| --- | --- |
| `ARRAY(nGroesse [, nGroesse, …])` | Neues Array mit `NIL`-Elementen, gegebenenfalls über mehrere Dimensionen. |
| `AADD(aArray, xWert)` | Hängt den Wert an und liefert ihn zurück. |
| `ACLONE(aArray)` | Kopiert ein Array einschließlich untergeordneter Arrays. |
| `ACOPY(aQuelle, aZiel [, nStart [, nAnzahl [, nZielStart]]])` | Kopiert Elemente im angegebenen Bereich und liefert das Zielarray. Enthaltene Arrays behalten ihre Referenzen. |
| `ADEL(aArray [, nPosition])` | Entfernt die Belegung, rückt spätere Elemente nach links und füllt den letzten Platz mit `NIL`. Die Arraylänge bleibt erhalten. |
| `AINS(aArray [, nPosition])` | Fügt an der Position `NIL` ein, verschiebt den Rest nach rechts und verliert das letzte Element. |
| `AFILL(aArray, xWert [, nStart [, nAnzahl]])` | Belegt Elemente und liefert das Array. |
| `ASIZE(aArray, nLaenge)` | Kürzt oder erweitert das Array. Neue Elemente sind `NIL`. |
| `ASCAN(aArray, xWertOderBlock [, nStart [, nAnzahl]])` | Liefert die erste passende Position oder 0. Ein Block gibt für einen Treffer `.T.` zurück. |
| `AEVAL(aArray, bAktion [, nStart [, nAnzahl]])` | Ruft den Block mit Element und seiner Position auf. Liefert das Array. |
| `ASORT(aArray [, nStart [, nAnzahl [, bKleiner]]])` | Sortiert das Array am Ort. Der Vergleichsblock entscheidet, ob sein erstes Argument vor dem zweiten einsortiert wird. |
| `EVAL(bBlock [, Argumente])` | Führt den Codeblock aus und liefert seinen Rückgabewert. |

[Arrayreferenzfälle](../../referenz/dos/fall16) · [Codeblöcke](../../referenz/dos/fall21)

## Zeichenketten und Bilder

| Aufruf | Ergebnis und Wirkung |
| --- | --- |
| `LEN(cTextOderArray)` | Zeichenanzahl oder Arraylänge. |
| `ASC(cText)`, `CHR(nByte)` | Lesen den CP437-Wert des ersten Zeichens bzw. erzeugen das Zeichen eines Bytes. |
| `LEFT(cText, nAnzahl)`, `RIGHT(cText, nAnzahl)` | Liefern bis zu dieser Anzahl Zeichen vom linken bzw. rechten Rand. |
| `SUBSTR(cText, nStart [, nAnzahl])` | Liefert den Ausschnitt ab der angegebenen Position. Ohne Anzahl läuft er bis zum Ende. Negative Positionen beziehen sich auf das Ende. |
| `AT(cSuche, cText)` | Position der ersten Fundstelle oder 0. |
| `STRTRAN(cText, cSuche [, cErsatz [, nStartTreffer [, nAnzahl]]])` | Ersetzt Fundstellen, optional erst ab einem bestimmten Treffer und mit Begrenzung der Anzahl. |
| `ISALPHA(cText)`, `ISDIGIT(cText)` | Prüfen das erste Zeichen auf einen ASCII-Buchstaben bzw. eine ASCII-Ziffer. |
| `STUFF(cText, nStart, nLaenge, cErsatz)` | Ersetzt einen Textausschnitt. Start und Länge werden als vorzeichenlose 16-Bit-Werte behandelt. |
| `MLCOUNT(cMemo [, nBreite [, nTab [, lWortumbruch]]])` | Zählt Memozeilen. Ein abschließender harter Umbruch zählt keine zusätzliche Zeile. [DOS-Vergleich](../../referenz/dos/fall321/README.de.md) |
| `ALLTRIM(cText)`, `LTRIM(cText)`, `RTRIM(cText)` | Entfernen Leerzeichen beidseitig, links bzw. rechts. |
| `LOWER(cText)`, `UPPER(cText)` | Ändern die Groß- und Kleinschreibung im unterstützten Zeichenprofil. |
| `REPLICATE(cText, nAnzahl)`, `SPACE(nAnzahl)` | Wiederholen eine Zeichenkette oder erzeugen eine Folge von Leerzeichen. |
| `TRANSFORM(xWert, cMaske)` | Formatiert den Wert nach der Clipper-Picture-Maske. Die dokumentierten Formen sind auch in `SAY` und `GET` nutzbar. |
| `EMPTY(xWert)` | Prüft typabhängig auf leeren Text, 0, falsche Logik, leeres Datum oder einen anderen leeren Wert. |
| `NATIONMSG([nMeldung])` | Liefert den englischen Meldungstext des CA-Clipper-Profils. [DOS-Vergleich](../../referenz/dos/fall252/README.de.md) |
| `ISAFFIRM(cAntwort)`, `ISNEGATIVE(cAntwort)` | Prüfen die Antwort auf den Anfangsbuchstaben `Y` bzw. `N`, unabhängig von der Groß- und Kleinschreibung. [DOS-Vergleich](../../referenz/dos/fall252/README.de.md) |

[Textfunktionen](../../referenz/dos/fall06) · [Zahlenformate](../../referenz/dos/fall31)

## Zahlen, Datum und Zeit

| Aufruf | Ergebnis und Wirkung |
| --- | --- |
| `ABS(nWert)`, `INT(nWert)` | Betrag bzw. Ganzzahl durch Abschneiden der Nachkommastellen. |
| `EXP(nWert)`, `LOG(nWert)`, `SQRT(nWert)` | Exponentialfunktion zur Basis e, natürlicher Logarithmus und Quadratwurzel. Negative Argumente ergeben bei `SQRT()` null. Bei `LOG()` für Werte kleiner oder gleich null zeigt `STR()` Sternchen. [DOS-Vergleich und Fehlercodes](../../referenz/dos/fall320/README.de.md) |
| `MIN(xLinks, xRechts)`, `MAX(xLinks, xRechts)` | Liefern den kleineren bzw. größeren vergleichbaren Wert. |
| `ROUND(nWert, nStellen)` | Rundet auf die angegebene Dezimalstelle. |
| `STR(nWert [, nBreite [, nStellen]])`, `STRZERO(nWert [, nBreite [, nStellen]])` | Liefern einen numerischen Text mit Leerzeichen bzw. Nullen als Auffüllung. Bei Überlauf enthält das Ergebnis Sternchen. |
| `VAL(cText)` | Liest einen führenden numerischen Wert aus einer Zeichenkette. |
| `I2BIN(nWert)`, `L2BIN(nWert)` | Kodieren eine Ganzzahl als zwei bzw. vier Little-Endian-Bytes. |
| `BIN2I(cBytes)`, `BIN2L(cBytes)`, `BIN2W(cBytes)` | Dekodieren zwei Bytes vorzeichenbehaftet, vier Bytes vorzeichenbehaftet bzw. zwei Bytes ohne Vorzeichen. |
| `DATE()`, `TIME()`, `SECONDS()` | Liefern Hostdatum, Uhrzeit als `hh:mm:ss` bzw. Sekunden seit Mitternacht. |
| `CTOD(cDatum)`, `DTOC(dDatum)` | Konvertieren mit dem aktuellen Datumsformat zwischen Text und Datum. |
| `DTOS(dDatum)` | Gibt das Datum in der für Sortierung geeigneten Form `JJJJMMTT` zurück. |
| `DAY(dDatum)`, `MONTH(dDatum)`, `YEAR(dDatum)` | Geben Tag, Monat oder Jahr als Zahl zurück. |
| `DOW(dDatum)`, `CDOW(dDatum)`, `CMONTH(dDatum)` | Geben die Wochentagsnummer ab Sonntag gleich 1, den Wochentagsnamen oder den Monatsnamen zurück. |

## Dateien und Umgebung

| Aufruf | Ergebnis und Wirkung |
| --- | --- |
| `FILE(cDatei)` | Prüft, ob die Datei über die unterstützten Suchpfade gefunden wird. |
| `DIRECTORY([cMaske [, cAttribute]])` | Liefert ein Array mit Name, Größe, Datum, Uhrzeit und Attributen pro Treffer. [Konstanten](../../plypper/include/DIRECTRY.CH) |
| `FCREATE(cDatei [, nAttribut])`, `FOPEN(cDatei [, nModus])` | Geben ein Handle oder `-1` zurück. `FCREATE()` kürzt eine bereits vorhandene Datei. [Modi](../../plypper/include/FILEIO.CH) |
| `FREAD(nHandle, @cPuffer, nBytes)` | Liest in die Übergabevariable. Der Rückgabewert ist die tatsächlich gelesene Byteanzahl. |
| `FREADSTR(nHandle, nBytes)` | Liefert die gelesenen Zeichen aus der Datei. |
| `FWRITE(nHandle, cBytes [, nAnzahl])` | Schreibt Bytes und liefert die tatsächlich geschriebene Anzahl. |
| `FSEEK(nHandle, nOffset [, nBasis])` | Positioniert ab Dateianfang (0), aktueller Position (1) oder Dateiende (2). Liefert die neue Position oder `-1`. |
| `FSETDEVMODE([nHandle [, nModus]])` | Liefert den vorherigen Gerätemodus. Ein optionaler Modus schaltet die Konsole zwischen Roh- und Textmodus um. [Datei und NUL](../../referenz/dos/fall253/README.de.md) · [Konsole](../../referenz/dos/fall254/README.de.md) |
| `FCLOSE(nHandle)`, `FERROR()` | Schließen mit logischem Ergebnis bzw. fragen den letzten Datei-Fehlercode ab. |
| `FERASE(cDatei)`, `FRENAME(cAlt, cNeu)` | Löschen oder benennen um. Rückgabe ist 0 bei Erfolg und `-1` bei Fehler. |
| `MEMOREAD(cDatei)` | Liest eine Textdatei als Zeichenkette. |
| `DIRCHANGE(cOrdner)`, `DIRMAKE(cOrdner)`, `DIRREMOVE(cOrdner)` | Wechseln, erstellen oder entfernen ein Verzeichnis. |
| `DISKCHANGE([cLaufwerk])`, `DISKNAME()` | Wechseln bzw. lesen das Laufwerk im Hostprofil. |
| `CURDIR([cLaufwerk])` | Gibt das aktuelle Verzeichnis ohne Laufwerksbuchstaben und äußere Backslashes zurück. |
| `DISKSPACE([nLaufwerk])`, `ISDISK(cLaufwerk)` | Lesen den freien Speicher in Bytes oder prüfen, ob der Laufwerksbuchstabe vorhanden ist. |
| `MAKEDIR(cOrdner)` | Erstellt ein Verzeichnis und gibt 0 oder den DOS-Fehlercode zurück. |
| `GETENV(cName)` | Liest den Wert einer Host-Umgebungsvariablen oder liefert eine leere Zeichenkette. |

[Dateioperationen](../../referenz/dos/fall11) · [Verzeichnisse und Laufwerke](clipper-tools.de.md#dateien-und-verzeichnisse) · [EXTEND.LIB unter DOS](../../referenz/dos/fall223/README.de.md)

## Datenbanken, Felder und Sperren

| Aufruf | Ergebnis und Wirkung |
| --- | --- |
| `DBCREATE(cDatei, aStruktur [, cTreiber])` | Legt eine DBF anhand von Feldbeschreibungen wie `{"PREIS", "N", 8, 2}` an. |
| `DBUSEAREA([lNeu [, cTreiber]], cDatei [, cAlias [, lShared [, lReadonly]]])` | Öffnet die DBF und bindet bei Bedarf einen Alias. |
| `DBSELECTAREA(xBereich)`, `SELECT([cAlias])`, `ALIAS([nBereich])` | Wechseln den Arbeitsbereich, liefern seine Nummer bzw. lesen den Alias. |
| `DBCLOSEAREA()`, `DBCLOSEALL()` | Schließen den aktuellen bzw. alle Arbeitsbereiche. |
| `DBAPPEND([lUnlock])`, `DBDELETE()`, `DBRECALL()` | Fügen einen leeren Datensatz hinzu, setzen eine Löschmarkierung oder nehmen sie zurück. |
| `DBCOMMIT()`, `DBCOMMITALL()` | Schreiben ausstehende Änderungen im aktuellen bzw. in allen Arbeitsbereichen. |
| `DBGOTOP()`, `DBGOBOTTOM()`, `DBGOTO(nSatz)`, `DBSKIP([nAnzahl])` | Positionieren am Anfang, Ende, bei einer physischen Datensatznummer oder relativ zur aktuellen Position. |
| `BOF()`, `EOF()`, `FOUND()`, `DELETED()` | Melden Anfangsgrenze, Endgrenze, Treffer der Suche und Löschmarkierung als logische Werte. |
| `RECNO()`, `LASTREC()`, `RECCOUNT()` | Liefern die aktuelle Datensatznummer bzw. die physische Datensatzanzahl. |
| `DBSTRUCT()` | Liefert ein Array von Feldbeschreibungen mit Name, Typ, Länge und Dezimalstellen. |
| `FCOUNT()`, `DBFIELDINFO(nTyp, nFeld)` | Geben die Feldanzahl bzw. Name, Typ, Länge oder Dezimalstellen eines Feldes zurück. |
| `DBINFO(nTyp)`, `DBRECORDINFO(nTyp [, nSatz])` | Fragen Tabellen- und Datensatzdaten ab, darunter Pufferstatus, Sperren und die Position im aktiven Index. [DBFNTX-Vergleich](../../referenz/dos/fall225/README.de.md) |
| `DBRELATION(nRelation)`, `DBRSELECT(nRelation)` | Liefern den Ausdruck bzw. die Nummer des Zielarbeitsbereichs einer Relation. [DOS-Vergleich](../../referenz/dos/fall226/README.de.md) |
| `FIELDNAME(nFeld)`, `FIELDPOS(cName)` | Lesen den Feldnamen bzw. die einsbasierte Feldposition. |
| `FIELDGET(nFeld)`, `FIELDPUT(nFeld, xWert)` | Lesen bzw. schreiben das Feld des aktuellen Datensatzes. |
| `FIELDBLOCK(cFeld)`, `FIELDWBLOCK(cFeld, nBereich)`, `MEMVARBLOCK(cVariable)` | Liefert Lese- und Schreibblöcke für Felder oder Speichervariablen. [DOS-Vergleich](../../referenz/dos/fall243/README.de.md) |
| `DBSETFILTER(bBedingung [, cText])`, `DBCLEARFILTER()`, `DBFILTER()` | Setzen bzw. löschen den Filter oder geben dessen gespeicherten Ausdruckstext zurück. |
| `DBSETRELATION(xZiel, bSchluessel [, cText [, lAdditive]])`, `DBCLEARRELATION()` | Verknüpfen die Navigation mit einem Zielarbeitsbereich oder löschen die Relationen. |
| `DBEVAL(bAktion [, bFor [, bWhile [, nNext [, nRecord [, lRest]]]]])` | Führt die Aktion für die Datensätze des angegebenen Bereichs aus. |
| `RLOCK()`, `DBRLOCK([nSatz])`, `FLOCK()` | Versuchen eine Datensatzsperre, eine gezielte Datensatzsperre bzw. eine Tabellensperre. Prüfe das logische Ergebnis vor Änderungen im gemeinsamen Betrieb. |
| `DBUNLOCK()`, `DBUNLOCKALL()` | Geben die Sperren des aktuellen bzw. aller Arbeitsbereiche frei. |
| `RDDNAME()`, `RDDSETDEFAULT([cTreiber])` | Liefern den Treiber des Arbeitsbereichs oder lesen bzw. setzen den Standardtreiber. |
| `RDDLIST([nTyp])` | Liefert die sichtbaren registrierten Treiber als Array. [DOS-Vergleich](../../referenz/dos/fall228/README.de.md) |
| `RDDREGISTER(cName [, nTyp])` | Registriert einen verfügbaren Treiber und liefert `NIL`. [DOS-Vergleich](../../referenz/dos/fall229/README.de.md) |
| `DBSETDRIVER([cTreiber])`, `DBFONLY()` | Lesen oder setzen den Vorgabetreiber bzw. binden den DBF-Basistreiber ein. [DOS-Vergleich](../../referenz/dos/fall242/README.de.md) |
| `DBEDIT([nOben, nLinks, nUnten, nRechts, aSpalten, cBenutzerfunktion, …])` | Zeigt die DBF in einem Text-Browse. Spalten können Ausdrücke, Masken sowie Kopf- und Fußzeilen verwenden. [Parameter und Rückgaben im Testprofil](../../referenz/dos/fall91/README.de.md) |

[DBF-How-to](../howtos/clipper-dbf.de.md) · [DBF-Formate und Sperren](../formate.de.md#dbf-indizes-und-memos) · [DBEVAL-Auswahl](../../referenz/dos/fall111)

## Indizes

| Aufruf | Ergebnis und Wirkung |
| --- | --- |
| `DBCREATEINDEX(cDatei, cAusdruck [, bSchluessel [, lUnique]])` | Baut einen NTX-Index mit dem angegebenen Schlüsselausdruck auf. |
| `DBSETINDEX(cDatei)`, `DBCLEARINDEX()` | Öffnen einen Index bzw. schließen die offenen Indizes. |
| `DBSETORDER(nIndex)`, `INDEXORD()` | Wählen den aktiven Index oder fragen dessen Nummer ab. |
| `INDEXKEY([nIndex])`, `ORDNAME([nIndex])` | Liefern den gespeicherten Schlüsselausdruck bzw. den Namen der Ordnung. |
| `DBREINDEX()` | Baut die geöffneten Indizes neu. |
| `DBSEEK(xSchluessel [, lSoft [, lLast]])` | Sucht im aktiven Index und liefert den Trefferstatus. Mit `lLast` wird der letzte gleiche Schlüssel gesucht. |
| `ORDSCOPE(nSeite [, xGrenze])` | Liest oder setzt die Schlüsselgrenze. Seite 0 steht für oben, Seite 1 für unten. `NIL` als zweites Argument löscht die Grenze. |
| `DBORDERINFO(nTyp [, cDatei [, xOrdnung [, xWert]]])` | Liest Ordnungsdaten und kann unterstützte Einstellungen wie CDX-Scopes und Sortierrichtung ändern. [NTX- und CDX-Vergleich](../../referenz/dos/fall227/README.de.md) · [Erweiterte CDX-Abfragen und Einstellungen](../../referenz/dos/fall235/README.de.md) |
| `ORDDESCEND([xTag [, cDatei [, lAbsteigend]]])` | Fragt die Sortierrichtung ab und kann sie bei CDX für einen gewählten Tag ändern. [DOS-Vergleich](../../referenz/dos/fall242/README.de.md) |
| `ORDDESTROY(cTag [, cDatei])` | Entfernt einen CDX-Tag. |
| `ORDBAGEXT()`, `ORDBAGNAME()`, `ORDFOR()`, `ORDISUNIQUE()`, `ORDSETFOCUS()` | Fragen Index und Ordnung ab oder wählen die aktive Ordnung. [DOS-Vergleich](../../referenz/dos/fall238/README.de.md) |
| `ORDLISTADD()`, `ORDLISTCLEAR()`, `ORDLISTREBUILD()` | Hängen Ordnungen an, schließen sie oder bauen sie neu auf. [DOS-Vergleich](../../referenz/dos/fall239/README.de.md) |
| `ORDCONDSET()`, `ORDCREATE()` | Bereiten Bedingungen und Satzbereich vor und erstellen die Ordnung. [NTX-Vergleich](../../referenz/dos/fall241/README.de.md) · [CDX-Vergleich](../../referenz/dos/fall239/README.de.md) |
| `ORDKEYCOUNT()`, `ORDKEYNO()`, `ORDKEYVAL()`, `ORDKEYGOTO()`, `ORDSKIPUNIQUE()` | Fragen Schlüssel ab oder navigieren in der Ordnung. [DOS-Vergleich](../../referenz/dos/fall238/README.de.md) |
| `ORDKEYADD()`, `ORDKEYDEL()` | Fügen Schlüssel in benutzerdefinierten CDX-Ordnungen hinzu oder entfernen sie. [DOS-Vergleich](../../referenz/dos/fall239/README.de.md) |
| `ORDSETRELATION(xBereich, bSchlüssel [, cAusdruck])` | Verknüpft zwei Arbeitsbereiche und setzt den Scope am Kind-Tag. [DOS-Vergleich](../../referenz/dos/fall240/README.de.md) |

[Indizes und Suchreihenfolge](clipper-befehle.de.md#indizes-und-suchreihenfolge)

## Bildschirm und Eingabe

| Aufruf | Ergebnis und Wirkung |
| --- | --- |
| `ROW()`, `COL()`, `MAXROW()`, `MAXCOL()` | Position des Cursors bzw. höchste gültige Zeilen- und Spaltennummer. |
| `QOUT([Werte])`, `QQOUT([Werte])` | Schreiben Werte mit bzw. ohne vorherigen Zeilenumbruch. |
| `OUTSTD([Werte])`, `OUTERR([Werte])` | Schreiben ohne zusätzlichen Zeilenumbruch auf die Standardausgabe bzw. den Diagnosekanal. [DOS-Vergleich](../../referenz/dos/fall246/README.de.md) |
| `SETPOS(nZeile, nSpalte)`, `DEVPOS(nZeile, nSpalte)`, `SETPRC(nZeile, nSpalte)` | Positionieren den Cursor auf Textschirm, gewähltem Gerät bzw. in der Druckausgabe. [DOS-Vergleich für DEVPOS](../../referenz/dos/fall247/README.de.md) |
| `DEVOUT(xWert [, cFarbe])`, `DEVOUTPICT(xWert, cPicture [, cFarbe])` | Schreiben einen Wert an der Cursorposition auf das aktive Gerät. `DEVOUTPICT()` formatiert ihn gemäß Picture. [DOS-Vergleich](../../referenz/dos/fall247/README.de.md) |
| `DISPOUT(xWert [, cFarbe])`, `DISPOUTAT(nZeile, nSpalte, xWert [, cFarbe])` | Schreiben an der aktuellen bzw. angegebenen Cursorposition direkt auf den Bildschirm. [DOS-Vergleich](../../referenz/dos/fall249/README.de.md) |
| `ISCOLOR()`, `NOSNOW([lAktiv])` | Prüfen den Farbmodus bzw. lesen oder ändern den Schalter für die CGA-Schneeunterdrückung. [DOS-Vergleich](../../referenz/dos/fall249/README.de.md) |
| `PROW()`, `PCOL()` | Geben die aktuelle Druckerzeile und -spalte zurück. Die Spalte enthält den Druckrand. [DOS-Vergleich](../../referenz/dos/fall247/README.de.md) |
| `ALERT(cMeldung [, aOptionen [, cFarbe]])` | Zeigt einen Textdialog und gibt die bei 1 beginnende Optionsnummer zurück. Esc ergibt 0. Für leere Meldungen oder Werte ohne Zeichentyp lautet die Rückgabe `NIL`. [DOS-Vergleich](../../referenz/dos/fall248/README.de.md) |
| `SETMODE(nZeilen, nSpalten)` | Setzt das Textformat. |
| `GMODE([nModus])` | Liefert die bisherige Light-Lib-Treiberinformation und kann den aktiven Modus wechseln. [Fall 298](../../referenz/dos/fall298/README.de.md) |
| `GGETPIXEL([nX, nY])` | Liest den Farbindex eines Pixels im VGA-Raster. [Fall 297](../../referenz/dos/fall297/README.de.md) |
| `GBMPLOAD([cDatei])`, `GBMPDISP(aBild[, nX, nY])` | Laden ein Bitmap-Array mit Abmessungen und zeichnen das Bild im VGA-Raster. [Fall 303](../../referenz/dos/fall303/README.de.md) |
| `GSETCLIP([nLinks, nOben, nRechts, nUnten])`, `GPUTPIXEL(nX, nY[, nFarbe, nModus])` | Begrenzen die Ausgabe und zeichnen mit SET, AND, OR oder XOR. [Fall 304](../../referenz/dos/fall304/README.de.md) |
| `GLINE(nX1, nY1, nX2, nY2[, nFarbe, nModus])` | Zeichnet Linien im VGA-Ausschnitt. Bei schrägen Linien hängt das Pixelmuster von der Richtung ab. [Fall 305](../../referenz/dos/fall305/README.de.md) |
| `GRECT(nX1, nY1, nX2, nY2[, lFüllen, nFarbe, nModus])` | Zeichnet einen Rahmen oder füllt das Rechteck mit `LLG_FILL`. [Fall 306](../../referenz/dos/fall306/README.de.md) |
| `GFRAME(nX1, nY1, nX2, nY2, xHintergrund, xHell, xDunkel, nOben, nRechts, nUnten, nLinks[, nModus, lFüllen])` | Zeichnet einen 3D-Rahmen mit drei Farben und vier Kantenbreiten. [Fall 307](../../referenz/dos/fall307/README.de.md) |
| `GPOLYGON(aEckpunkte[, lFüllen, xKontur, xFüllung, nModus])` | Zeichnet geschlossene Konturen und füllt Polygone. Die Reihenfolge der Farb- und Modusargumente entspricht dem DOS-Original. [Fall 308](../../referenz/dos/fall308/README.de.md) |
| `GELLIPSE(nX, nY, nRadiusX, nRadiusY[, nStart, nEnde, lFüllen, xFarbe, nModus, xKontur, nTiefe])` | Zeichnet Ellipsen und Sektoren mit optionaler 3D-Tiefe. [Fall 309](../../referenz/dos/fall309/README.de.md) |
| `GWRITEAT(nX, nY, cText[, xFarbe, nModus, xSchrift, nStil])` | Zeichnet transparenten VGA-Text mit der aktiven oder einer geladenen Schrift und liefert die Textbreite. [Fall 310](../../referenz/dos/fall310/README.de.md) |
| `GSETPAL()`, `GSETPAL(nFarbe[, aRGB])`, `GSETPAL(aPalette)` | Liest oder ändert die Palette und gibt die vorherigen Werte zurück. [Fall 311](../../referenz/dos/fall311/README.de.md) |
| `GSETEXCL([nBereich])`, `GSETEXCL(nOben, nLinks, nUnten, nRechts[, lPixel])` | Verwaltet Ausschlussbereiche in Textzellen oder Pixeln. [Fall 312](../../referenz/dos/fall312/README.de.md) |
| `GFNTLOAD(cDatei)`, `GFNTSET([xSchrift, nOben, nUnten])`, `GFNTERASE(aSchrift)` | Lädt FND- oder FNT-Schriften, wählt eine FND-Schrift für den VGA-Texttreiber und gibt geladene Schriften frei. [Fall 313](../../referenz/dos/fall313/README.de.md) |
| `SETCOLOR([cFarbe])`, `SETCURSOR([nForm])` | Lesen die bisherige Farbe bzw. Cursorform und setzen bei Übergabe den neuen Wert. |
| `COLORSELECT(nIndex)`, `ISDEFCOLOR()`, `SETBLINK([lBlinken])` | Wählen einen Farbeintrag, prüfen die Startpalette und schalten zwischen Blinken und heller Hintergrundfarbe um. [DOS-Vergleich](../../referenz/dos/fall245/README.de.md) |
| `DISPBEGIN()`, `DISPCOUNT()`, `DISPEND()` | Puffern Anzeigeaktualisierungen und verwalten die Verschachtelung. [DOS-Vergleich](../../referenz/dos/fall245/README.de.md) |
| `DISPBOX(nOben, nLinks, nUnten, nRechts, xRahmen [, cFarbe])` | Zeichnet einen Rahmen. `xRahmen` kann eine der eingebauten Rahmenarten oder eine Folge von Rahmenzeichen sein. |
| `SCROLL(nOben, nLinks, nUnten, nRechts [, nZeilen [, nSpalten]])` | Verschiebt Inhalte im Rechteck oder leert es mit den Verschiebungen 0. |
| `SAVESCREEN([nOben, nLinks, nUnten, nRechts])`, `RESTSCREEN(nOben, nLinks, nUnten, nRechts, xBild)` | Sichern und restaurieren Zeichen mit Attributen im Textmodus und Pixel mit einem Light-Lib-Array im VGA-Modus. [Fall 299](../../referenz/dos/fall299/README.de.md) |
| `INKEY([nSekunden] [, nMaske])`, `LASTKEY()` | Ohne Argument fragt `INKEY()` sofort ab. Positive Werte setzen eine Wartezeit in Sekunden. Null, negative Werte und ein einzelnes nichtnumerisches Argument warten auf Eingabe. Mit zwei Argumenten und nichtnumerischer Wartezeit fragt die Funktion sofort ab. `LASTKEY()` liefert den zuletzt gelesenen Code. [Fall 316](../../referenz/dos/fall316/README.de.md) · [Fall 317](../../referenz/dos/fall317/README.de.md) |
| `MPRESENT()`, `MLEFTDOWN()`, `MRIGHTDOWN()` | Fragt die virtuelle Maus und den Zustand ihrer Tasten ab. [Fall 273](../../referenz/dos/fall273/README.de.md) |
| `MROW()`, `MCOL()`, `MSETPOS(nZeile, nSpalte)`, `MSETBOUNDS()`, `MSETBOUNDS(nOben, nLinks, nUnten, nRechts)` | Liest oder setzt die Mauskoordinaten und setzt oder entfernt ihre Begrenzung. [Fall 273](../../referenz/dos/fall273/README.de.md) |
| `MSETCURSOR([lSichtbar])` | Fragt die Sichtbarkeit des Mauszeigers ab oder ändert sie und liefert den bisherigen Zustand. [Fall 273](../../referenz/dos/fall273/README.de.md) |
| `MDBLCLK([nMillisekunden])` | Liest oder setzt die Doppelklickschwelle für Eingaben im Textmodus. `0` schaltet die Doppelklickerkennung aus. [Fall 282](../../referenz/dos/fall282/README.de.md) · [CA-Clipper-5.3-Referenz](https://harbour.github.io/doc/clc53.html) |
| `MSAVESTATE()`, `MRESTSTATE(cZustand)` | Sichern und restaurieren Mausposition, Sichtbarkeit und Begrenzung. Die interne Zeichenfolge ist für die Laufzeit bestimmt, die sie erzeugt hat. [Fall 282](../../referenz/dos/fall282/README.de.md) |
| `NEXTKEY()` | Liest den vorgemerkten Tastencode ohne ihn zu entnehmen oder `LASTKEY()` zu ändern. [DOS-Vergleich](../../referenz/dos/fall250/README.de.md) · [DOS-Eingabe](../../referenz/dos/fall251/README.de.md) |
| `PROCNAME([nTiefe])`, `PROCLINE([nTiefe])`, `PROCFILE([nTiefe])` | Liest den Namen oder die Quellzeile eines aktiven Aufrufs. Tiefe 0 ist der aktuelle Aufruf. `PROCFILE()` liefert wie das DOS-Original eine leere Zeichenfolge. [Fall 314](../../referenz/dos/fall314/README.de.md) · [Fall 315](../../referenz/dos/fall315/README.de.md) |
| `READVAR([cName])`, `GETACTIVE([oGet])` | Geben den Namen der GET- oder MENU-Variablen bzw. das aktive GET zurück. Ein optionaler Wert ändert den jeweiligen Zustand. [DOS-Vergleich](../../referenz/dos/fall255/README.de.md) |
| `READUPDATED([lGeändert])`, `UPDATED()` | Melden den Änderungsstatus des READ. `READUPDATED()` kann ihn auch setzen. [DOS-Vergleich](../../referenz/dos/fall255/README.de.md) |
| `READFORMAT([bFormat])`, `READMODAL(aGetList [, nStart])` | Lesen oder setzen den Formatblock bzw. bearbeiten die angegebene GetList und liefern den Änderungsstatus. [DOS-Vergleich](../../referenz/dos/fall256/README.de.md) |
| `READSTATS(nEintrag [, xNeuerWert])` | Liest oder setzt einen GET-Systemeintrag und liefert seinen bisherigen Wert. [Fall 265](../../referenz/dos/fall265/README.de.md) |
| `__SETFORMAT([bFormat])` | Setzt oder entfernt den Formatblock. Auch als `__SETFORMA()` exportiert. [Fall 266](../../referenz/dos/fall266/README.de.md) |
| `__KILLREAD()` | Fordert den Abbruch des laufenden READ an. [Fall 266](../../referenz/dos/fall266/README.de.md) |
| `GETNEW([nZeile [, nSpalte [, bBindung [, cName [, cPicture [, cFarben]]]]]])` | Erzeugt ein Text-GET. Der Bindungsblock wird beim Zugriff ausgewertet. [DOS-Vergleich](../../referenz/dos/fall257/README.de.md) |
| `GETPREVALIDATE(oGet [, aMeldung])`, `GETPOSTVALIDATE(oGet [, aMeldung])` | Führen `WHEN` bzw. `VALID` für ein Text-GET direkt aus und berücksichtigen dessen Exitstatus. [DOS-Vergleich](../../referenz/dos/fall258/README.de.md) |
| `GETAPPLYKEY(oGet, nTaste [, aGetList, oMenu, aMsg])` | Verarbeitet einen Tasten- oder Klickcode für ein Text-GET. Mit GET-Liste kann die Funktion nach Prüfung von `VALID` und `WHEN` den Fokus wechseln. [Tastatur](../../referenz/dos/fall259/README.de.md) · [Mauspositionierung](../../referenz/dos/fall277/README.de.md) · [Feldwechsel](../../referenz/dos/fall278/README.de.md) |
| `TOPBAR(nZeile, nLinks, nRechts)`, `POPUP([nOben, nLinks, nUnten, nRechts])`, `MENUITEM(cText, xDaten [, nTastencode, cMeldung, nID])` | Erzeugen Menüleiste, Aufklappmenüs und Menüeinträge im Textmodus. `oBar:Display()` zeichnet die Menüleiste. [Fall 279](../../referenz/dos/fall279/README.de.md) |
| `READ [SAVE] MENU oBar [MSG AT nZeile, nLinks, nRechts [MSG COLOR cFarbe]]` | Bearbeitet eine GET-Liste mit Menüleiste. `READMODAL()` erhält die Leiste als drittes Argument, gefolgt von den optionalen Koordinaten und der Farbe für Meldungen. Für die Mausauswahl muss `SET EVENTMASK` das Drücken und Loslassen der linken Taste einschließen. [Fall 280](../../referenz/dos/fall280/README.de.md) |
| `MENUMODAL(oMenu, nAuswahl [, nMeldungszeile, nLinks, nRechts, cFarbe])` | Führt das Menü eigenständig aus und gibt die ID des gewählten Eintrags oder `-1` bei Escape zurück. [Fall 280](../../referenz/dos/fall280/README.de.md) · [CA-Clipper-5.3-Referenz](https://harbour.github.io/ng/c53g01c/ng719e4.html) |
| `ISSHORTCUT(oMenu, nTaste [, @nID])`, `ISQUICK(oMenu, nTaste [, @nID])` | Suchen ein Menü-Tastenkürzel und führen die Aktion aus. Im Trefferfall liefern sie `.T.` und schreiben optional die gewählte ID. [Fall 281](../../referenz/dos/fall281/README.de.md) |
| `SHOWMSG(aMeldung, lAnzeigen)` | Blendet während `MenuModal()` den Statustext des aktiven Eintrags ein oder aus. Das Array beginnt mit Statusflag, Zeile, linker und rechter Spalte und Farbe. [Fall 281](../../referenz/dos/fall281/README.de.md) |
| `GETDOSETKEY(bTaste, oGet)` | Führt einen `SET KEY`-Block mit dem READ-Kontext aus. `.F.` gibt die Taste zur Standardverarbeitung frei. [DOS-Vergleich](../../referenz/dos/fall260/README.de.md) |
| `GETREADER(oGet [, aGetList [, oMenu [, aMeldung]]])` | Bearbeitet ein einzelnes Text-GET. Ein Block in `Get:Reader` kann die Standardbearbeitung aufrufen. [DOS-Vergleich](../../referenz/dos/fall261/README.de.md) · [Eigene Reader](../../referenz/dos/fall262/README.de.md) |
| `GUIPREVALIDATE(oGet, oControl [, aMeldung])` | Führt WHEN aus und setzt den Abschlusscode des GUI-GETs. Auch als `GUIPREVALI()` exportiert. [Fall 267](../../referenz/dos/fall267/README.de.md) · [Fall 268](../../referenz/dos/fall268/README.de.md) |
| `GUIPOSTVALIDATE(oGet, oControl [, aMeldung])` | Übernimmt den Wert des Steuerelements und führt VALID aus. Auch als `GUIPOSTVAL()` exportiert. [Fall 267](../../referenz/dos/fall267/README.de.md) · [Fall 268](../../referenz/dos/fall268/README.de.md) |
| `GUIAPPLYKEY(oGet, oControl, aGetList, nTaste [, oMenu [, aMeldung]])` | Wendet ein Tastaturereignis auf ein GUI-GET an. Auch als `GUIAPPLYKE()` exportiert. [Fall 269](../../referenz/dos/fall269/README.de.md) |
| `TBAPPLYKEY(oGet, oBrowse, aGetList, nTaste [, oMenu [, aMeldung]])` | Verarbeitet GET-Abschlusstasten und Alt-Kürzel bei einem TBrowse. [Fall 270](../../referenz/dos/fall270/README.de.md) |
| `TBMOUSE(oBrowse, nZeile, nSpalte)` | Verarbeitet einen Mausklick in einer sichtbaren TBrowse-Zelle und meldet, ob er verarbeitet wurde. [Fall 276](../../referenz/dos/fall276/README.de.md) |
| `GUIREADER(oGet [, aGetList [, oMenu [, aMeldung]]])` | Führt die Tastatureingabe für ein GUI-GET mit WHEN und VALID aus. [Fall 271](../../referenz/dos/fall271/README.de.md) |
| `CHECKBOX(nZeile, nSpalte [, cBeschriftung])` | Erzeugt ein Kontrollkästchen im Textmodus mit getrennten Koordinaten für Kästchen und Beschriftung, logischem Puffer sowie Fokus- und Zustandsblöcken. [Fall 283](../../referenz/dos/fall283/README.de.md) · [CA-Clipper-5.3-Referenz](https://harbour.github.io/doc/clc53.html) |
| `PUSHBUTTON(nZeile, nSpalte [, cBeschriftung])` | Erzeugt eine ein- oder dreizeilige Schaltfläche im Textmodus. `Select()` ruft den Zustandsblock auf, während die fokussierte Schaltfläche gedrückt ist. [Fall 284](../../referenz/dos/fall284/README.de.md) |
| `RADIOBUTTO(nZeile, nSpalte [, cBeschriftung, xDaten])`, `RADIOBUTTON(...)` | Erzeugen ein Optionsfeld im Textmodus mit unabhängig positionierbarer Beschriftung, Datenwert sowie Fokus- und Zustandsblöcken. [Fall 285](../../referenz/dos/fall285/README.de.md) |
| `RADIOGROUP(nOben, nLinks, nUnten, nRechts)` | Erzeugt eine Gruppe für Optionsfelder. Sie unterstützt das Verwalten der Einträge, Tastatur- und Mausauswahl sowie numerische und Zeichen-GETs über `GUIReader()`. [Fall 286](../../referenz/dos/fall286/README.de.md) · [CA-Clipper-5.3-Referenz](https://harbour.github.io/doc/clc53.html) |
| `LISTBOX(nOben, nLinks, nUnten, nRechts [, lDropdown])` | Erzeugt eine sichtbare oder aufklappbare Textliste mit Suche nach Text oder Datenwert und optionaler GET-Bindung. [Fall 287](../../referenz/dos/fall287/README.de.md) · [Fall 288](../../referenz/dos/fall288/README.de.md) |
| `SCROLLBAR(nStart, nEnde, nOffset [, bSBLOCK, nAusrichtung])` | Erzeugt eine vertikale oder horizontale Bildlaufleiste. Eine vertikale Leiste kann für Zeilen- und Seitensprünge sowie zum Ziehen des Schiebers an eine ListBox gebunden werden. [Fall 289](../../referenz/dos/fall289/README.de.md) · [Fall 290](../../referenz/dos/fall290/README.de.md) · [CA-Clipper-5.3-Referenz](https://harbour.github.io/doc/clc53.html) |
| `TBREADER(oGet [, aGetList [, oMenu [, aMeldung]]])` | Führt die Tastatureingabe für ein TBrowse-GET aus und reicht unbehandelte Tasten an das GET-System weiter. [Fall 272](../../referenz/dos/fall272/README.de.md) |
| `SHOWGETMSG(oGet, aMeldung)` | Zeigt die Meldung des GETs oder Steuerelements zentriert in der Text-Statuszeile an. [Fall 263](../../referenz/dos/fall263/README.de.md) |
| `ERASEGETMSG(oGet, aMeldung)` | Stellt den vom aktiven READ gespeicherten Meldungsbereich wieder her. Auch als `ERASEGETMS()` exportiert. [Fall 264](../../referenz/dos/fall264/README.de.md) |
| `SETKEY(nTaste [, bAktion])` | Liest bzw. ändert die Zuordnung eines Tastencodes. `NIL` als zweites Argument löscht sie. |
| `READINSERT([lAktiv])`, `READKILL([lAktiv])` | Lesen oder ändern den Einfüge- und Abbruchzustand. |
| `ACHOICE(nOben, nLinks, nUnten, nRechts, aTexte [, xAuswahl [, cFunktion, …]])` | Gibt die einsbasierte Auswahl in einer Textliste zurück. Ohne Benutzerfunktion liefert Esc 0. [Callback-Profil](../../referenz/dos/fall88/README.de.md) |
| `MEMOEDIT(cText [, nOben, nLinks, nUnten, nRechts, lEdit, …])` | Öffnet den Texteditor. Strg+W liefert den übernommenen, Esc den ursprünglichen Text. [Parameter und Callback](../../referenz/dos/fall92/README.de.md) |
| `TBROWSEDB(nOben, nLinks, nUnten, nRechts)`, `TBCOLUMNNEW(cTitel, bWert)` | Erzeugen einen DBF-Browse und eine Spaltenbeschreibung mit einem Block zur Wertabfrage. |

[Textoberfläche und unterstützte Raster](../textbildschirm.de.md)

## Programmzustand und Fehler

| Aufruf | Ergebnis und Wirkung |
| --- | --- |
| `BREAK([xWert])` | Verlässt die laufende Sequenz und übergibt den Wert an `RECOVER USING`. |
| `ERRORBLOCK([bNeu])` | Liefert den bisher installierten Fehlerblock und setzt bei Übergabe einen neuen. |
| `ERRORNEW()` | Erzeugt ein Clipper-Fehlerobjekt. |
| `ERRORLEVEL([nStatus])` | Liest den aktuellen Prozessstatus und setzt ihn bei Übergabe. |
| `IF(lBedingung, xDann, xSonst)`, `IIF(lBedingung, xDann, xSonst)` | Liefern den Wert des gewählten Zweigs. Der Compiler wertet nur diesen Zweig aus. |
| `MEMORY([nModus])` | Liefert einen Laufzeitwert zum Speicherprofil. Die Ergebnisse beziehen sich auf Plypper. |
| `PCOUNT()` | Liefert die Zahl der übergebenen Argumente der laufenden Routine. |
| `SET(nOption [, xWert])` | Liest und ändert unterstützte Laufzeitoptionen. Der Header enthält ihre Konstanten. [SET.CH](../../plypper/include/SET.CH) |
| `ALTD([xAktion])`, `SET(_SET_DEBUG [, nMode])` | Aktion 0 deaktiviert den Debugger und Aktion 1 aktiviert ihn. `ALTD()` hält bei aktivem Debugger an der aktuellen Quellzeile. Die geprüften Argumente `NIL`, eine Zeichenfolge und 2 lösen ebenfalls einen Halt aus. `SET(_SET_DEBUG, 0/1)` schaltet die Option und liefert den vorherigen logischen Wert. [Fall 318](../../referenz/dos/fall318/README.de.md) · [Fall 319](../../referenz/dos/fall319/README.de.md) |
| `SETCANCEL([lAktiv])` | Fragt den Zustand des Programmabbruchs per Tastatur ab oder setzt ihn. |
| `TYPE(cAusdruck)`, `VALTYPE(xWert)` | Liefern einen Typbuchstaben aus einem Ausdruckstext bzw. aus einem bereits ausgewerteten Wert. `NIL` ergibt `U`. |
| `VERSION()` | Liefert die Versionskennung der Laufzeit. |

[Fehlerbehandlung und Ersatzwerte](../../referenz/dos/fall49/README.de.md) · [Laufzeitregister](../../plypper/runtime.py)
