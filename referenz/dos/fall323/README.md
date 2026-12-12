# Case 323 · Flipper minimum and maximum statistics

After `AUTO_SCALE()`, the program reads minimum, maximum, and total for two columns. Column 0 contains 10, 20, and 40. Column 1 contains −2, 5, and 11.

In the tested DOS build, `RET_MIN()` and `RET_MAX()` return the same values as `RET_TOTAL()` (70 and 14). Plypper returns the extrema described in the manual (10/40 and −2/11). The runner verifies each output against its own reference.

```sh
python3 referenz/programm.py fall323
python3 referenz/programm.py --dos fall323
```
