# Originale CA-Clipper-5.3-Bibliotheken

[English](ca-clipper.md) · [DOS-Vergleichssuite](../../referenz/dos/README.de.md)

Die folgenden Vergleichsfälle verwenden die mit CA-Clipper 5.3 ausgelieferten Bibliotheken. Das [OMF-Verzeichnis für EXTEND.LIB](../../referenz/dos/fall219/erwartet/EXPORTS.TXT) erfasst die 190 öffentlichen Symbole des geprüften Originals. Dazu gehören interne Einstiege von TBrowse, Report und Label.

| Bibliothek | Neu geprüfter Umfang | Vergleich |
| --- | --- | --- |
| `EXTEND.LIB` | `AMPM()`, `DAYS()`, `ELAPTIME()`, `SECS()`, `TSTRING()`, `LENNUM()`, `MOD()`, `FKLABEL()`, `FKMAX()`, `GETE()`, `RAT()`, `PAD()`, `PADC()`, `PADL()`, `PADR()`, `ISLOWER()`, `ISUPPER()`, `SOUNDEX()`, `HARDCR()`, `MEMOTRAN()`, `MEMOLINE()` und `READKEY()` | [Fall 219](../../referenz/dos/fall219/README.de.md) |
| `CLIPPER.LIB` | `ATAIL()`, `DBTABLEEXT()`, `HEADER()`, `RECSIZE()`, `LUPDATE()`, `DBRLOCKLIST()` und `DBRUNLOCK()` | [Fall 220](../../referenz/dos/fall220/README.de.md) |
| `EXTEND.LIB` und `CLIPPER.LIB` | `ADIR()`, `DEFPATH()`, `MAKEDIR()` und DOS-Pfade in `FCREATE()` und `FOPEN()` | [Fall 221](../../referenz/dos/fall221/README.de.md) |
| `EXTEND.LIB` und `CLIPPER.LIB` | `MLPos()`, `MLCToPos()` und `MPosToLC()` | [Fall 222](../../referenz/dos/fall222/README.de.md) |
| `EXTEND.LIB` | `CurDir()`, `DirChange()`, `DirRemove()`, `DiskChange()`, `DiskName()`, `DiskSpace()`, `IsDisk()`, `MakeDir()` | [Fall 223](../../referenz/dos/fall223/README.de.md) |
| `EXTEND.LIB` | Alle 14 `_COLOR`-Exporte für Farbpaare und Standardpaletten | [Fall 224](../../referenz/dos/fall224/README.de.md) |
| `CLIPPER.LIB` | `DbInfo()`, `DbFieldInfo()`, `DbRecordInfo()` und `FCount()` | [Fall 225](../../referenz/dos/fall225/README.de.md) |
| `CLIPPER.LIB` | `DbRelation()` und `DbRSelect()` | [Fall 226](../../referenz/dos/fall226/README.de.md) |
| `CLIPPER.LIB` | `DbOrderInfo()` für NTX und CDX | [Fall 227](../../referenz/dos/fall227/README.de.md) |
| `CLIPPER.LIB` | `RddList()` und `RddRegister()` | [Fälle 228–233](../../referenz/dos/fall228/README.de.md) |
| `CLIPPER.LIB` | Erweiterte `DbOrderInfo()`-Operationen für NTX und CDX, Rückgaben bei NDX und MDX | [Fall 234](../../referenz/dos/fall234/README.de.md) · [Fall 235](../../referenz/dos/fall235/README.de.md) · [Fall 236](../../referenz/dos/fall236/README.de.md) · [Fall 237](../../referenz/dos/fall237/README.de.md) |
| `CLIPPER.LIB` | Ordnungslisten, Schlüsselnavigation, Indexaufbau, Scoped Relations und Treiberwahl | [Fall 238](../../referenz/dos/fall238/README.de.md) · [Fall 239](../../referenz/dos/fall239/README.de.md) · [Fall 240](../../referenz/dos/fall240/README.de.md) · [Fall 241](../../referenz/dos/fall241/README.de.md) · [Fall 242](../../referenz/dos/fall242/README.de.md) |
| `CLIPPER.LIB` | Feld- und Speichervariablenblöcke aus `VBLOCK` | [Fall 243](../../referenz/dos/fall243/README.de.md) · [Fall 244](../../referenz/dos/fall244/README.de.md) |
| `CLIPPER.LIB` | Anzeige-Puffer und Palettenfunktionen aus `GT` und `COLOR` | [Fall 245](../../referenz/dos/fall245/README.de.md) |
| `CLIPPER.LIB` | Standardausgabe, Bildschirm- und Druckerausgabe sowie `Alert()` | [Fall 246](../../referenz/dos/fall246/README.de.md) · [Fall 247](../../referenz/dos/fall247/README.de.md) · [Fall 248](../../referenz/dos/fall248/README.de.md) |
| `CLIPPER.LIB` | Direkte Bildschirmausgabe, Monitorzustand und Abfrage vorgemerkter Tasten | [Fall 249](../../referenz/dos/fall249/README.de.md) · [Fall 250](../../referenz/dos/fall250/README.de.md) · [Fall 251](../../referenz/dos/fall251/README.de.md) |
| `CLIPPER.LIB` | Meldungstexte und Ja/Nein-Antworten aus `NATMSGS` | [Fall 252](../../referenz/dos/fall252/README.de.md) |
| `CLIPPER.LIB` | Datei-, NUL- und Konsolengerätemodi aus `PHILES` | [Fall 253](../../referenz/dos/fall253/README.de.md) · [Fall 254](../../referenz/dos/fall254/README.de.md) |
| `CLIPPER.LIB` | GET-Zustand, Änderungsstatus und READ-Formatblöcke | [Fall 255](../../referenz/dos/fall255/README.de.md) · [Fall 256](../../referenz/dos/fall256/README.de.md) |
| `CLIPPER.LIB` | Text-GETs erzeugen und direkt validieren | [Fall 257](../../referenz/dos/fall257/README.de.md) · [Fall 258](../../referenz/dos/fall258/README.de.md) |
| `CLIPPER.LIB` | Tastenverarbeitung und SET KEY-Blöcke für Text-GETs | [Fall 259](../../referenz/dos/fall259/README.de.md) · [Fall 260](../../referenz/dos/fall260/README.de.md) |
| `CLIPPER.LIB` | `GetReader()`, benutzerdefinierte Text-Reader und Statuszeile | [Fall 261](../../referenz/dos/fall261/README.de.md) · [Fall 262](../../referenz/dos/fall262/README.de.md) |
| `CLIPPER.LIB` | `ShowGetMsg()`, `EraseGetMsg()`, `@ … GET … MESSAGE`, `READ MSG AT` (GET-Statusmeldungen im Textmodus) | [Fall 263](../../referenz/dos/fall263/README.de.md) · [Fall 264](../../referenz/dos/fall264/README.de.md) |
| `CLIPPER.LIB` | `ReadStats()`, `__SetFormat()`, `__KillRead()` | [Fall 265](../../referenz/dos/fall265/README.de.md) · [Fall 266](../../referenz/dos/fall266/README.de.md) |
| `CLIPPER.LIB` | `GUIPreValidate()`, `GUIPostValidate()` | [Fall 267](../../referenz/dos/fall267/README.de.md) · [Fall 268](../../referenz/dos/fall268/README.de.md) |
| `CLIPPER.LIB` | `GUIApplyKey()`, `TBApplyKey()` | [Fall 269](../../referenz/dos/fall269/README.de.md) · [Fall 270](../../referenz/dos/fall270/README.de.md) |
| `CLIPPER.LIB` | `GUIReader()`, `TBReader()`, `TBrowse:SetKey()` und `TBrowse:ApplyKey()` | [Fall 271](../../referenz/dos/fall271/README.de.md) · [Fall 272](../../referenz/dos/fall272/README.de.md) |
| `CLIPPER.LIB` | Mausposition, Sichtbarkeit und Klicks in der GetList | [Fall 273](../../referenz/dos/fall273/README.de.md) · [Fall 274](../../referenz/dos/fall274/README.de.md) |
| `CLIPPER.LIB` | Maustreffer und Navigation bei RadioGroup, PushButton und TBrowse | [Fall 275](../../referenz/dos/fall275/README.de.md) · [Fall 276](../../referenz/dos/fall276/README.de.md) |
| `CLIPPER.LIB` | Mauspositionierung, Tastenkürzel und Feldwechsel mit Validierung bei Text-GETs | [Fall 277](../../referenz/dos/fall277/README.de.md) · [Fall 278](../../referenz/dos/fall278/README.de.md) |
| `CLIPPER.LIB` | TopBarMenu, PopUpMenu, MenuItem und READ MENU im Textmodus | [Fall 279](../../referenz/dos/fall279/README.de.md) · [Fall 280](../../referenz/dos/fall280/README.de.md) |
| `CLIPPER.LIB` | Menü-Tastenkürzel mit Rückgabe-ID und Statusmeldungen | [Fall 281](../../referenz/dos/fall281/README.de.md) |
| `CLIPPER.LIB` | Mauszustand sichern und wiederherstellen und Doppelklickschwelle einstellen | [Fall 282](../../referenz/dos/fall282/README.de.md) |
| `CLIPPER.LIB` | Eigenständige CheckBox- und PushButton-Objekte mit GUIReader-Anbindung | [Fall 283](../../referenz/dos/fall283/README.de.md) · [Fall 284](../../referenz/dos/fall284/README.de.md) |
| `CLIPPER.LIB` | Eigenständige RadioButto- und RadioGroup-Objekte mit numerischer und Zeichen-GET-Bindung | [Fall 285](../../referenz/dos/fall285/README.de.md) · [Fall 286](../../referenz/dos/fall286/README.de.md) |
| `CLIPPER.LIB` | Eigenständige ListBox und Dropdown, ScrollBar und vertikales Scrollen mit der Maus | [Fall 287](../../referenz/dos/fall287/README.de.md) · [Fall 288](../../referenz/dos/fall288/README.de.md) · [Fall 289](../../referenz/dos/fall289/README.de.md) · [Fall 290](../../referenz/dos/fall290/README.de.md) |
| `CLIPPER.LIB` | ListBox-GET mit Dropdown, Bildlaufleiste, Rückrufen und READ-Mausbedienung | [Fall 291](../../referenz/dos/fall291/README.de.md) · [Fall 292](../../referenz/dos/fall292/README.de.md) |
| `CLIPPER.LIB` | `SEND` und `GUISEND` bei CheckBox-, PushButton-, RadioGroup- und TBrowse-GETs | [Fall 293](../../referenz/dos/fall293/README.de.md) · [Fall 294](../../referenz/dos/fall294/README.de.md) |
| `CLIPPER.LIB` | Text-GET mit `SEND`, Bitmap- und Pixelklauseln bei GUI-GETs im Textmodus | [Fall 295](../../referenz/dos/fall295/README.de.md) · [Fall 296](../../referenz/dos/fall296/README.de.md) |
| `CLIPPER.LIB` und `LLIBG.LIB` | `SET VIDEOMODE`, `GMODE()` und `GGETPIXEL()` beim Übergang zwischen Text und VGA | [Fall 297](../../referenz/dos/fall297/README.de.md) · [Fall 298](../../referenz/dos/fall298/README.de.md) |
| `CLIPPER.LIB` und `LLIBG.LIB` | VGA-Bildschirmkopien und grafische Bitmap-Steuerelemente | [Fall 299](../../referenz/dos/fall299/README.de.md) · [Fall 300](../../referenz/dos/fall300/README.de.md) |
| `CLIPPER.LIB` und `LLIBG.LIB` | VGA-Dithering für 8- und 24-Bit-BMPs, RLE4 und RLE8 in Plypper | [Fall 301](../../referenz/dos/fall301/README.de.md) · [Fall 302](../../referenz/dos/fall302/README.de.md) |
| `LLIBG.LIB` | Bitmap-Arrays, VGA-Ausschnitt, Pixel, Linien und Rechtecke | [Fall 303](../../referenz/dos/fall303/README.de.md) · [Fall 304](../../referenz/dos/fall304/README.de.md) · [Fall 305](../../referenz/dos/fall305/README.de.md) · [Fall 306](../../referenz/dos/fall306/README.de.md) |
| `LLIBG.LIB` | 3D-Rahmen und Polygone | [Fall 307](../../referenz/dos/fall307/README.de.md) · [Fall 308](../../referenz/dos/fall308/README.de.md) |
| `LLIBG.LIB` | Ellipsen, Kreissektoren und transparente VGA-Textausgabe | [Fall 309](../../referenz/dos/fall309/README.de.md) · [Fall 310](../../referenz/dos/fall310/README.de.md) |
| `LLIBG.LIB` | Farbpalette, Ausschlussbereiche und VGA-Schriften | [Fall 311](../../referenz/dos/fall311/README.de.md) · [Fall 312](../../referenz/dos/fall312/README.de.md) · [Fall 313](../../referenz/dos/fall313/README.de.md) |
| `CLIPPER.LIB` | Aufrufstapel mit `ProcName()`, `ProcLine()` und `ProcFile()` | [Fall 314](../../referenz/dos/fall314/README.de.md) · [Fall 315](../../referenz/dos/fall315/README.de.md) |
| `CLIPPER.LIB` | Wartezeiten und Ereignismasken für `Inkey()` sowie `SET TYPEAHEAD` | [Fall 316](../../referenz/dos/fall316/README.de.md) · [Fall 317](../../referenz/dos/fall317/README.de.md) |
| `CLIPPER.LIB` | Debugger-Steuerung mit `AltD()`, `Alt+D` und `Set(_SET_DEBUG)` | [Fall 318](../../referenz/dos/fall318/README.de.md) · [Fall 319](../../referenz/dos/fall319/README.de.md) |
| `CLIPPER.LIB` | `EXP()`, `LOG()` und `SQRT()` mit Rundung, Argumentfehlern und Ersatzwerten aus dem Fehlerblock | [Fall 320](../../referenz/dos/fall320/README.de.md) |
| `CLIPPER.LIB` / `EXTEND.LIB` | `ISALPHA()`, `ISDIGIT()`, `STUFF()` und `MLCOUNT()` | [Fall 321](../../referenz/dos/fall321/README.de.md) |

`DBRLOCKLIST()` gibt die einzeln gesperrten Datensätze in der Reihenfolge ihrer Sperrung zurück. `DBRUNLOCK(n)` gibt den einzelnen Datensatz frei. `LUPDATE()` liest das DBF-Kopfdatum wie CA-Clipper 5.3 mit der Jahresbasis 1900. `ADIR()` meldet die Zahl der gefundenen Einträge und füllt nur bereits vorhandene Plätze in den übergebenen Arrays. `MAKEDIR()` gibt positive DOS-Fehlercodes zurück.

```sh
python3 referenz/programm.py fall219 fall220 fall221 fall222 fall223 fall224 fall225 fall226 fall227 fall228 fall229 fall230 fall231 fall232 fall233 fall234 fall235 fall236 fall237 fall238 fall239 fall240 fall241 fall242 fall243 fall244 fall245 fall246 fall247 fall248 fall249 fall250 fall251 fall252 fall253 fall254 fall255 fall256 fall257 fall258 fall259 fall260 fall261 fall262 fall263 fall264 fall265 fall266 fall267 fall268 fall269 fall270 fall271 fall272 fall273 fall274 fall275 fall276 fall277 fall278 fall279 fall280 fall281 fall282 fall283 fall284 fall285 fall286 fall287 fall288 fall289 fall290 fall291 fall292 fall293 fall294 fall295 fall296 fall297 fall298 fall299 fall300 fall301 fall302 fall303 fall304 fall305 fall306 fall307 fall308 fall309 fall310 fall311 fall312 fall313 fall314 fall315 fall316 fall317 fall318 fall319 fall320 fall321
python3 referenz/programm.py --dos fall219 fall220 fall221 fall222 fall223 fall224 fall225 fall226 fall227 fall228 fall229 fall230 fall231 fall232 fall233 fall234 fall235 fall236 fall237 fall238 fall239 fall240 fall241 fall242 fall243 fall244 fall245 fall246 fall247 fall248 fall249 fall250 fall251 fall252 fall253 fall254 fall255 fall256 fall257 fall258 fall259 fall260 fall261 fall262 fall263 fall264 fall265 fall266 fall267 fall268 fall269 fall270 fall271 fall272 fall273 fall274 fall275 fall276 fall277 fall278 fall279 fall280 fall281 fall282 fall283 fall284 fall285 fall286 fall287 fall288 fall289 fall290 fall291 fall292 fall293 fall294 fall295 fall296 fall297 fall298 fall299 fall300 fall301 fall302 fall303 fall304 fall305 fall306 fall307 fall308 fall309 fall310 fall311 fall312 fall313 fall314 fall315 fall316 fall317 fall318 fall319 fall320 fall321
```

`RddList([nTyp])` liefert die sichtbaren Treiber in Registrierungsreihenfolge. `RDDSYS.CH` stellt die Konstanten `RDT_FULL`, `RDT_TRANSFER` und `RDT_HIDDEN` bereit. Ohne eigene Startdefinition beginnt das Programm mit `DBF` und `DBFNTX`. `REQUEST` und Texttransfers können weitere Treiber bereits beim Start einbinden. [Startreihenfolge und Filter](../../referenz/dos/fall228/README.de.md) · [Texttransfer](../../referenz/dos/fall231/README.de.md)

`RddRegister(cName [, nTyp])` registriert einen verfügbaren Treiber und liefert `NIL`. Plypper stellt die eingebauten Treiber als Implementierungen bereit. Unter DOS muss der jeweilige Treiber gelinkt sein. Doppelte und nicht verfügbare Treiber sowie Namen mit mehr als acht Zeichen führen zum Programmabbruch. [Explizite Registrierung](../../referenz/dos/fall229/README.de.md) · [Fehlerfälle](../../referenz/dos/fall230/README.de.md)

`DbOrderInfo()` verwendet die Konstanten aus `ORD.CH`. Die erweiterten Operationen berücksichtigen den jeweiligen Treiber. Bei CDX unterscheiden sich gefilterte und ungefilterte Schlüsselanzahlen und -positionen. Beide berücksichtigen den Scope. Die NTX-Indexhandles sind in Plypper für Lese- und Suchzugriffe verfügbar. [CA-Clipper-5.3-Referenz](https://harbour.github.io/ng/c53g01c/ng2a6f6.html)

Der Abgleich der lokalen `CLIPPER.LIB` ordnet alle 75 öffentlichen PRG-Symbole der neun geprüften RDD- und Order-Module Plypper-Funktionen zu. Native C-Treibertabellen und interne `__DB…`-Hilfssymbole haben einen eigenen ABI- und Dateiformatkontext. [CA-Clipper-Funktionsreferenz](https://harbour.github.io/ng/c53g01c/ng797cd.html)

### Indexaufbau

Für `INDEX` sind Datensatzauswahl, aktuelle Suchreihenfolge und benutzerdefinierte CDX-Tags mit NTX und CDX verglichen. `SET OPTIMIZE` speichert die Einstellung. Fall 326 prüft die Schlüssel mit und ohne `NOOPTIMIZE`. Plypper wertet Filter zeilenweise aus. [Fall 326](../../referenz/dos/fall326/README.de.md)

### Berichte und Etiketten

Die Dateiausgabe von `REPORT FORM` unterstützt im geprüften Layout Seitenkopf, feste Seitenlänge, doppelte Zeilenabstände, Haupt- und Untergruppen sowie `PLAIN SUMMARY`. `LABEL FORM` übernimmt Leerzeilen und Spaltenabstände. `SAMPLE` gibt auf Wunsch wiederholt eine Musterreihe aus. [Bytevergleich in Fall 327](../../referenz/dos/fall327/README.de.md)

### Prüflauf für LLIBG.LIB

Die Fälle 297–313 vergleichen Text- und VGA-Modus, Pixeldaten, Palette, Clipping und grafische GETs mit dem DOS-Original. Der Referenzlauf verwendet Light Lib 4.22. Bei einem älteren Build meldet `GMODE()` in Fall 297 auch eine andere Bibliotheksversion. Mit der gespeicherten Referenz lässt sich der gesamte Prüflauf lokal wiederholen. Für einen frischen DOS-Lauf steht zusätzlich `--dos` zur Verfügung.

DOS interpretiert die RLE4- und RLE8-Kommandobytes in den Beispielen als Pixeldaten. Plypper dekodiert die Kompression und vergleicht seine Pixel mit den unkomprimierten Dateien aus demselben DOS-Lauf. Die eingebauten Schriften unterscheiden sich im getesteten Glyphenbild um neun Pixel. Beide Fälle speichern getrennte Sollwerte. [RLE4 und RLE8](../../referenz/dos/fall302/README.de.md) · [Glyphenvergleich](../../referenz/dos/fall310/README.de.md)

```sh
python3 referenz/programm.py fall297 fall298 fall299 fall300 fall301 fall302 fall303 fall304 fall305 fall306 fall307 fall308 fall309 fall310 fall311 fall312 fall313
```
