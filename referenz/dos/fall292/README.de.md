# Fall 292 · Mausbedienung eines ListBox-GETs

Das Programm legt mit `@ … GET … LISTBOX` eine Liste mit `DROPDOWN SCROLLBAR` an und startet `READ SAVE`. Die Mausfolge öffnet das Dropdown, zieht den Schieber und klickt danach auf den ersten Eintrag im neuen Ausschnitt. Die Aufzeichnung vergleicht die Auswahl, `TopItem`, die Schieberposition und die Bildschirmzellen unter der Liste. Beim Ziehen bleibt der gewählte Wert auf 2. Der Klick übernimmt den Wert 16 und stellt den Bildschirm darunter wieder her.

Der Vergleich nutzt [dieselbe SDL2-Wiedergabe wie Fall 290](../fall290/README.de.md). Ein frischer Referenzlauf braucht die CA-Clipper-5.3-Toolchain, einen SDL2-Build von DOSBox-X unter macOS oder Linux, einen C-Compiler und `sdl2-config`.

```sh
python3 referenz/programm.py fall292
python3 referenz/programm.py --dos fall292
```

Ein frischer Mauslauf mit DOSBox-X 2026.12.01 kann bei den Zwischenständen von der aufgezeichneten Referenz abweichen. Die portable Abnahme prüft gegen die aufgezeichnete Sequenz.
