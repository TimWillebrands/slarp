# Run a list of commands

Write a program, `batch.slarp`. `./slarp batch.slarp FILE` runs the commands in a file, one on each line, in order. For this file:

```text
# try a few things
echo hello   pond

sh fails.sh
```

it prints this, if `fails.sh` writes nothing and ends with exit code 3:

```text
ok echo hello pond
  hello pond
failed 3 sh fails.sh
1 of 2 ok
```

- A line is a program and its arguments, with one or more spaces between them. There can also be spaces before and after. A `*`, `;`, `$` or quote is a character like any other: no shell sees the line.
- A line that is empty, that has only spaces, or that starts with `#` is skipped.
- `ok` or `failed` with the exit code comes first, then the words of the command with one space between them. After that comes what the command wrote to stdout, each line with two spaces in front, also if it failed.
  If the last line of that does not end in a newline, one is added. So a command that writes nothing adds nothing here.
- A command that takes longer than 1 second is stopped. It counts as failed, with the code 142. A program that does not exist counts as failed, with the code 127.
- The last line says how many commands ended with 0, and how many there were.
- The exit code of `batch.slarp` is 0 if all commands ended with 0, and otherwise 1. If the file cannot be read or is not given, it is 2, with nothing on stdout.
