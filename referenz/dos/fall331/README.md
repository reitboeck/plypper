# Case 331 · Overlapping windows, GET focus and Escape

Two Clipper Tools windows overlap. The case switches focus and compares characters, VGA attributes, window numbers and cursor positions. Enter accepts the edited value in the first window. Escape discards the change in the second. Closing the windows exposes the lower window and then the original base screen cells.

```sh
python3 referenz/programm.py fall78 fall136 fall137 fall331
python3 referenz/programm.py --dos fall78 fall136 fall137 fall331
```
