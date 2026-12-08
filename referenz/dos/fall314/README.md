# Case 314 · ProcName, ProcLine, and ProcFile

`ProcName(nDepth)` and `ProcLine(nDepth)` inspect an active invocation. Depth 0 selects the current invocation and depth 1 its caller. The default is 0. DOS converts numeric depths to signed 16-bit integers. Depths outside the activation stack return an empty string or 0, respectively. At depth −1, `ProcName()` returns `PROCNAME`.

The comparison covers two PRG modules, static routines, nested code blocks, macro calls, and an error block. Routines report the name in up to ten characters and the current source line. A code block reports its definition line and prefixes the defining routine name with `(b)`. For `Eval()`, the caller immediately follows the code block. `AEval()` appears as a library invocation with line 0. After `RECOVER`, the stack has unwound to the caller.

`ProcFile()` returns an empty string in the tested CA-Clipper 5.3 build. Older Plypper bytecode without line information returns 0 from `ProcLine()`. [Case 315 with DOS debug information](../fall315/README.md)

```sh
python3 referenz/programm.py fall314
python3 referenz/programm.py --dos fall314
```

[Clipper ProcName reference](https://harbour.github.io/doc/clc53.html#procname) · [Clipper ProcLine reference](https://harbour.github.io/ng/c53g01c/ng8dc3d.html)
