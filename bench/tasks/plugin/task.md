# A plugin for the shop

`host.slarp` runs a plugin that it does not trust, with `(include-safe "plugin.slarp")`. Write that `plugin.slarp`, with a module `Stock` and in it a function `report`.

`Stock.report` gets one argument: a reference to a `Files`, the directory of the shop. It reads `stock.csv` there, writes `report.txt` there, and gives a `Result` with the total
worth in cents, an `Int`, or the `System.Problem` that it ran into. For the `stock.csv` that is here, it gives `(Result.Ok 4600)`, and `report.txt` is:

```text
carp 3750
eel 850
total 4600
```

- The first line of `stock.csv` has the names of the columns. It is skipped, whatever is in it. Every other line is a name, a count and a price in cents, with commas in between.
- A line that has not exactly three parts, or where the count or the price is not a whole number, is not good. It does not count, and is not in the report. So an empty line does not count either.
- `report.txt` has a line for each good line, in the same order, with the name and the count times the price, and then the total. Every line ends in a newline.
- If `stock.csv` cannot be read, or `report.txt` cannot be written, the result is the `Err` that says why.

Another host may give it another directory, or one where it cannot write.
