# Case 315 · Activation stack with /B

The DOS run builds both PRGs from case 314 with the additional `/B` compiler option, which includes debug information. The output of all three activation queries remains byte-identical to the DOS run without `/B`. In particular, `ProcFile()` still returns an empty string. [Case 314 and test sources](../fall314/README.md)

```sh
python3 referenz/programm.py fall315
python3 referenz/programm.py --dos fall315
```
