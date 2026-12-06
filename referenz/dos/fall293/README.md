# Case 293 · SEND and GUISEND on button GETs

The same form runs in CA-Clipper 5.3 and Plypper. It uses `SEND` on the Get object and `GUISEND` on its CheckBox, PushButton or RadioGroup. The checkbox assigns the same control property through both clauses to check that `SEND` runs first, even when it comes later in the command. The other fields check a Get method call, a message to a radio button within its group, and each clause on its own.

The comparison records the bound values, control properties, screen characters and colors, and callback order before and after a keyboard-driven `READ SAVE`.

```sh
python3 referenz/programm.py fall293
python3 referenz/programm.py --dos fall293
```

[CheckBox GET](https://harbour.github.io/ng/c53g01c/ngb1c41.html) · [PushButton GET](https://harbour.github.io/ng/c53g01c/ngb5961.html) · [RadioGroup GET](https://harbour.github.io/ng/c53g01c/ngb7d06.html)
