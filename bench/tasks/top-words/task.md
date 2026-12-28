# The words that are used most

Write a program, `top.slarp`. `./slarp top.slarp FILE N` prints the `N` words that are most often in a file: a line for each, with how often, a space and the word.

```text
3 carp
2 eel
```

- A word is one or more letters after each other, `a` to `z` and `A` to `Z`. All else is between words. `Carp` and `carp` are the same word, and are printed as `carp`.
- The most frequent comes first. Words that are equally frequent are in the order of the alphabet.
- If there are fewer than `N` words, it prints all of them. The exit code is 0.
- If the file cannot be read, it prints nothing to stdout, a line with the name of the file to stderr, and ends with exit code 2.
- If there are not exactly two arguments, or if `N` is not a whole number from 0 up, it prints nothing to stdout, a line that starts with `usage:` to stderr, and ends with exit code 1. This is looked at before the file is.
