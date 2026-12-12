# Case 292 · Mouse input in a ListBox GET

The program creates an `@ … GET … LISTBOX` with `DROPDOWN SCROLLBAR` and starts `READ SAVE`. The replay opens the drop-down, drags the scroll thumb and then clicks the first visible item in the new viewport. The recorded states include the selection, `TopItem`, the bar position and the screen cells beneath the list. Dragging leaves the selected value at 2. Clicking the visible item binds value 16 and restores the underlying screen.

The comparison uses the [same SDL2 replay as case 290](../fall290/README.md). A fresh reference run needs the CA-Clipper 5.3 toolchain, an SDL2 build of DOSBox-X on macOS or Linux, a C compiler and `sdl2-config`.

```sh
python3 referenz/programm.py fall292
python3 referenz/programm.py --dos fall292
```

A fresh mouse run with DOSBox-X 2026.12.01 can differ from the recording at intermediate steps. The portable check uses the recorded sequence.
