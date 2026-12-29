# Repair: the weather

`./slarp weather.slarp FILE` reads temperatures and prints a summary. It is right for `week.txt`. But for `january.txt` it stops in the middle, with exit code 133, and people say that the numbers for other files are not
always right. Repair `weather.slarp`, so that it is right for every file. This is what it prints:

```text
days 4
coldest 2026-02-04 -2
warmest 2026-02-03 5
average 2
```

- A line is a date, a space and a temperature, a whole number from -100 to 100. An empty line, also at the end, means nothing. There are no other lines.
- If several days are equally cold or warm, the first of them is printed.
- The average is exact as far as a `Float64` goes, and printed with `print-float`.
- For a file without any days it only prints `days 0`.
- The exit code is 0. If there is no file, or it cannot be read, it prints nothing to stdout and the exit code is 2.
