# A purse for code that you do not trust

`main.slarp` gives a purse to `shopper.slarp`, that it reads with `include-safe`. Write `purse.slarp`, trusted code with one module, `Purse`. `./slarp main.slarp` then prints:

```text
bought a rod
5 left of 20
30
```

The module has:

- The type `Purse.Purse`, that other code can name but not look into.
- `Purse.open`, a `(Fn [Int] Purse.Purse)`: a purse with this much money. Only trusted code can call this.
- `Purse.left`, a `(Fn [(Ref Purse.Purse)] Int)`: how much is in it.
- `Purse.pay`, a `(Fn [(Ref Purse.Purse) Int (Ptr Byte)] Bool)`: takes an amount out of the purse, for something. It gives false and does nothing if the amount is 0 or less, or if there is not enough. When it paid, it writes the file
  `receipt.txt` in the current directory, in the place of what was in there: one line such as `50 for a rod`, with a newline.
- `Purse.split`, a `(Fn [(Ref Purse.Purse) Int] (Maybe Purse.Purse))`: takes an amount out of the purse, and gives a new purse with it. `Nothing`, and nothing changes, if the amount is 0 or less, or if there is not enough.

Safe code can call `left`, `pay` and `split`. There is no way in which safe code gets more money than it was given: it cannot make a purse, change what is in one, add to the module, or copy a purse. A copy of a purse would be an error of the
compiler, also in trusted code.
