# The longest word

Write `longest.slarp` with three functions. A word is a String, so an `(Array Byte)`.

- `longest`, a `(Fn [(Ref (Array (Array Byte)))] (Ref (Array Byte)))`: a reference to the longest word in the array, not a copy of it. If several
  are equally long, the first of them. The array always has at least one word.
- `lengths`, a `(Fn [(Ref (Array (Array Byte)))] (Array Int))`: how long each word is, in the same order.
- `replace-longest`, a `(Fn [(Array (Array Byte)) (Array Byte)] (Array (Array Byte)))`: takes the array and a new word, and gives the array back with
  the new word in the place of the longest (again the first of them). An empty array comes back empty.
