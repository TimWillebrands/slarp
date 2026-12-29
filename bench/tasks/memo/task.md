# Functions that make functions

Write `memo.slarp` with three functions. All numbers are `Int`.

- `compose-all`, a `(Fn [(Array (Fn [Int] Int))] (Fn [Int] Int))`: one function that does all of these, the first of the array first. Of an empty array
  it is the function that gives back its argument.
- `counter`, a `(Fn [Int Int] (Fn [] Int))`: `(counter 10 5)` gives a function that gives 10 the first time it is called, then 15, then 20, and so on. Every counter counts by itself.
- `memo`, a `(Fn [Int (Fn [Int] Int)] (Fn [Int] Int))`: `(memo n f)` gives a function with the same results as `f`. For an argument from 0 up to, not including, `n`, it calls `f`
  only the first time, and remembers the result. That can be any `Int`. For another argument it calls `f` every time.
