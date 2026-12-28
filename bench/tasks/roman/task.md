# Roman numerals

Write `roman.slarp` with two functions:

- `to-roman`, a `(Fn [Int] (Array Byte))`: the Roman numeral of a number from 1 to 3999, in capitals. `1994` gives `MCMXCIV`.
  For any other number it gives an empty string.
- `from-roman`, a `(Fn [(Ref (Array Byte))] (Maybe Int))`: the number that a numeral stands for. It only takes a numeral that is written
  as `to-roman` writes it. All else gives `Nothing`: `IIII`, `IC`, `VX`, `mcm`, a text with a space in it and an empty text.
