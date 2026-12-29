# An enum macro

Write `enum.slarp` with a macro `defenum`. `(defenum Color Red Green Blue)` stands at the top level or in a `defmodule`, and defines:

- `Color`, as `(deftype Color Red Green Blue)` does.
- `Color.name`, a `(Fn [(Ref Color)] (Ptr Byte))`: the name of a variant, without the type: `"Red"`.
- `Color.index`, a `(Fn [(Ref Color)] Int)`: 0 for the first variant, 1 for the next, and so on.
- `Color.all`, a `(Fn [] (Array Color))`: every variant, in order.
- `Color.at`, a `(Fn [Int] (Maybe Color))`: the variant with this index, or `Nothing`.
- `Color.parse`, a `(Fn [(Ref (Array Byte))] (Maybe Color))`: the variant with exactly this name, or `Nothing`.

There can be several enums in one program, with one variant or more. Two enums can have a variant with the same name. `(defenum Color)`, without variants, is an error of the compiler
with the text `defenum needs a variant`.
