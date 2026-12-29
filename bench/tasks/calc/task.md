# A calculator

Write `calc.slarp` with this type and one function:

```clojure
(deftype Problem (Unexpected [Int]) Unfinished DivideByZero)
```

`calculate`, a `(Fn [(Ref (Array Byte))] (Result Int Problem))`, gives the value of a text such as `2 * (3 + 4) - 10 / 3`.

- There are whole numbers without a sign, `+`, `-`, `*`, `/` and brackets. A minus in front of a number or a bracket, as in `-3` or `-(1 + 2)`, is good too, also
  several of them, and also after an operator: `2 * -3`.
- `*` and `/` go before `+` and `-`. Otherwise it goes from left to right: `10 - 3 - 2` is 5. A minus in front goes before all of them. `/` rounds towards zero,
  as in Slarp.
- Spaces can be anywhere but inside a number: `1 2` is wrong.
- `(Problem.Unexpected i)`: the byte at index `i` cannot be there. It is the first such byte. For `2 + * 3` that is 4, for `1 2` it is 2, for `1)` it is 1.
- `(Problem.Unfinished)`: the text is good as far as it goes, but it ends too early, as in `2 +`, `(1` and an empty text.
- `(Problem.DivideByZero)`: only for a text without one of the other two problems.

All numbers in the texts, and all results on the way, fit in an `Int`. A number has at most 18 digits.
