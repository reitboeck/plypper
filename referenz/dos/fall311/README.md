# Case 311 · GSETPAL

`GSETPAL()` returns the current palette. A valid index returns the previous RGB triplet. Supply an RGB array or three component arguments with the index to change that entry. An array of RGB triplets sets entries starting at index zero. The returned palette can be passed back to restore it.

In the DOS comparison, each component retains the upper six bits of its low byte. A component of 63 reads back as 60, and 255 reads back as 252. The test covers invalid indices, switching between text and VGA, and the unchanged pixel index after a palette change.

```sh
python3 referenz/programm.py fall311
python3 referenz/programm.py --dos fall311
```

[Light Lib GSETPAL reference](https://harbour.github.io/doc/clc53.html#gsetpal)
