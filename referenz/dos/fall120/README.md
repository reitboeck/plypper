# Case 120 — Class(y) visibility and message errors

[Deutsch](README.de.md)

Compares error objects for missing messages, reads and writes of hidden and protected fields, and calls to hidden and protected methods. It also checks missing messages on a scalar and the distinction between instance and class messages.

An external assignment to `sealed READONLY` reports `CLASS(Y)/42`. The field retains the internally assigned value 28. When a forwarded method is missing, the error block reports `CLASS(Y)/20` with the target message name.

Run `python referenz/programm.py fall120` for the portable comparison. Add `--dos` to compare with a local installation. [Install the original tools](../fall60/README.md)
