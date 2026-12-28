# A bank that keeps its money

Write `bank.slarp` with one module, `Bank`. Other code can hold an account and name its type, but cannot make one, look into it or change it in another way than with the functions
of the module. Nobody can add something to the module from outside, or open it again.

The module has:

- The type `Bank.Account`. Its fields are up to you.
- `Bank.Refusal`, which other code can use in a `match`: `(deftype Refusal (Short [Int]) NotPositive)`.
- `Bank.open`, a `(Fn [(Ptr Byte) Int] (Maybe Bank.Account))`: an account with the name of its owner and what is in it to begin with. `Nothing` if that is below 0.
- `Bank.owner`, a `(Fn [(Ref Bank.Account)] (Array Byte))`, and `Bank.balance`, a `(Fn [(Ref Bank.Account)] Int)`.
- `Bank.deposit` and `Bank.withdraw`, both a `(Fn [(Ref Bank.Account) Int] (Result Int Bank.Refusal))`: change the account in place, and give the new balance.
  An amount of 0 or less gives `NotPositive`. If there is too little in the account, `Bank.withdraw` gives `Short` with how much is missing. After a refusal nothing has changed.
- `Bank.moves`, a `(Fn [] Int)`: how many times a deposit or withdrawal was done, over all accounts. Those that were refused do not count.
  It is kept in a global `count` of the module, that no other code can name.
