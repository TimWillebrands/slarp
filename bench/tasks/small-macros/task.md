# Handy macros

Write `handy.slarp` with five macros. An argument that is an expression runs at most once for each time that the macro needs its value: `(max-of (f) 1)` calls `f` once.
The caller can use any names for its own variables.

- `(inc! x)` adds 1 to the `Int` variable `x` of the caller, and `(inc! x n)` adds `n`.
- `(all-of a b c ...)`: a `Bool`, true if all its arguments are. After the first that is false it does not run the others. `(all-of)` is true.
- `(max-of a b c ...)`: the largest of one or more numbers of the same type. All of them run, from left to right. `(max-of)` is an error of the compiler with the text `max-of needs a number`.
- `(repeat-until test body)`: runs `body`, then `test`, and again as long as `test` is false. So `body` runs at least once.
- `(if-just [name maybe] then else)`: if `maybe`, a `Maybe`, is a `Just`, this is `then`, where `name` is what is in it. Otherwise it is `else`.
