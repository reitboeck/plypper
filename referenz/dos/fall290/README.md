# Case 290 · Dragging a ListBox scroll thumb

CA-Clipper 5.3 and Plypper receive the same left-button presses, pointer movements and releases. The DOS run sends SDL2 events through the DOSBox-X mouse driver. The Plypper run replays the sequence through its text-mode pointer handler. The program exercises both `GUIApplyKey()` and `ListBox:Scroll(HTSCROLLTHUMBDRAG)` with a vertical `VScroll`.

The test covers clamping above and below the track, reversing direction outside the bar's column, and clicking without moving. It also checks an open drop-down, bars with different track lengths from the list, different `ScrollBar:Total` values including the factory default, a fractional target and a list whose items already fit. The pointer can leave the track's column while dragging. Pointer movements update the viewport and thumb using the configured total and the preceding thumb position. `Scroll()` returns on release. In Plypper, a direct call with no left button held returns immediately. The recorded rows include `TopItem`, `Current`, `ThumbPos`, the first line drawn, the selection and GET value, whether the list stays open, and the number of callback invocations.

```sh
python3 referenz/programm.py fall290
python3 referenz/programm.py --dos fall290
```

A fresh reference run needs the CA-Clipper 5.3 toolchain, an SDL2 build of DOSBox-X on macOS or Linux, a C compiler and `sdl2-config`. See [case 289](../fall289/README.md) for line and page scrolling.

A fresh mouse run with DOSBox-X 2026.12.01 can differ from the recording at intermediate steps. The portable check uses the recorded sequence.
