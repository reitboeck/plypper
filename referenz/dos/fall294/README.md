# Case 294 · SEND and GUISEND on a TBrowse GET

The program creates a two-record DBF and a TBrowse whose original coordinates differ from the GET coordinates. `@ … GET … TBROWSE` reconfigures the browse for the GET rectangle. The `SEND` clause reaches the heading separator through the Get object's `Control` property, and `GUISEND` assigns `Cargo` directly on the browse.

The comparison records the rectangle and options, the screen before `READ SAVE`, the drawn heading, separator and rows, and the record reached through the keyboard. The GET's dummy variable retains its original value.

```sh
python3 referenz/programm.py fall294
python3 referenz/programm.py --dos fall294
```

[CA-Clipper 5.3 TBrowse GET command reference](https://harbour.github.io/ng/c53g01c/ngb93cd.html)
