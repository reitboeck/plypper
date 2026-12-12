# Fall 290 · Schieber einer ListBox ziehen

CA-Clipper 5.3 und Plypper erhalten dieselben Mausbewegungen sowie das Drücken und Loslassen der linken Taste. Für den DOS-Lauf gelangen SDL2-Ereignisse über den DOS-Maustreiber von DOSBox-X ins Programm. In Plypper verarbeitet der Maus-Handler des Textmodus dieselbe Folge. Der Test ruft `GUIApplyKey()` und `ListBox:Scroll(HTSCROLLTHUMBDRAG)` mit einer vertikalen `VScroll` auf.

Geprüft sind die Begrenzung oberhalb und unterhalb der Leiste, der Richtungswechsel neben der Leiste und ein Klick ohne Bewegung. Weitere Prüfungen decken eine geöffnete Dropdown-Liste, verschieden lange Listen und Leisten, mehrere Werte für `ScrollBar:Total` einschließlich des Vorgabewerts, eine nicht ganzzahlige Zielposition und eine vollständig sichtbare Liste ab. Der Mauszeiger darf sich beim Ziehen neben der Leiste befinden. Die Bewegung aktualisiert den Ausschnitt und den Schieber anhand von `Total` und der bisherigen Schieberposition. `Scroll()` kehrt beim Loslassen zurück. In Plypper kehrt ein direkter Aufruf bei bereits losgelassener Maustaste sofort zurück. Die Aufzeichnung vergleicht `TopItem`, `Current`, `ThumbPos`, die erste gezeichnete Zeile, die Auswahl, den GET-Wert, den Öffnungszustand und die Anzahl der Callback-Aufrufe.

```sh
python3 referenz/programm.py fall290
python3 referenz/programm.py --dos fall290
```

Ein frischer Referenzlauf braucht die CA-Clipper-5.3-Toolchain, einen SDL2-Build von DOSBox-X unter macOS oder Linux, einen C-Compiler und `sdl2-config`. Die Zeilen- und Seitensprünge deckt [Fall 289](../fall289/README.de.md) ab.

Ein frischer Mauslauf mit DOSBox-X 2026.12.01 kann bei den Zwischenständen von der aufgezeichneten Referenz abweichen. Die portable Abnahme prüft gegen die aufgezeichnete Sequenz.
