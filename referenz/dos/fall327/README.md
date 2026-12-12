# Case 327 · Report pages, grouping and label samples

The runner compares four files from CA-Clipper 5.3 and Plypper byte for byte. The report uses a fixed date, an additional heading, page breaks, and double spacing. The data produces two grouping levels with totals. A second report prints the totals with `PLAIN SUMMARY`. The label layout checks three columns, a blank line between fields, an incomplete final row, and two test rows with `SAMPLE`.

```sh
python3 referenz/programm.py fall112 fall327
python3 referenz/programm.py --dos fall112 fall327
```
