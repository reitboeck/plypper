# Case 291 · ListBox GET clauses in text mode

The same `@ … GET … LISTBOX` program runs in CA-Clipper 5.3 and Plypper. `DROPDOWN` starts with just the selected item and the drop-down button visible. `SCROLLBAR` attaches a vertical bar whose `Total` is the number of items. A short list can explicitly request a bar, and a long list without that clause keeps its plain border. Line and page operations use the number of visible list rows, and the test checks how the resulting position maps to the shorter bar.

The program compares the GET and control properties, selected values, character and color bytes from the screen, and what the `STATE` block sees when the control redraws. It checks `CAPTION`, `MESSAGE`, `COLOR`, the order of `FOCUS`, `STATE`, `WHEN` and `VALID` during keyboard input, and the targets of `SEND` and `GUISEND`. A drop-down custom palette includes an eighth color for the drop-down button.

```sh
python3 referenz/programm.py fall291
python3 referenz/programm.py --dos fall291
```

[Case 292](../fall292/README.md) runs the form with mouse input. [CA-Clipper 5.3 command reference](https://harbour.github.io/ng/c53g01c/ngb388e.html)
