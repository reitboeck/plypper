# Case 324 · Free payload blocks in DBXStore

The case disables compression and measures file size after each close. Both systems reuse key 1 after deleting and adding a shorter string. The DOS build uses the space freed by the deletion for the insertion and several replacements of key 2. The file stays at 18,560 bytes. Plypper appends the payloads and ends at 19,392 bytes. Both systems return the same strings after reopening the file.

```sh
python3 referenz/dbxstore.py
python3 referenz/dbxstore.py --dos
```
