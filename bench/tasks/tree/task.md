# A sorted tree

Write `tree.slarp` with a binary tree that keeps its values in order. It works for every type of value, also for one that owns memory. The type is exactly:

```clojure
(deftype (Tree a) Leaf (Node [(Array (Tree a)) a (Array (Tree a))]))
```

A `Node` has what comes before its value, the value, and what comes after it. Each of the two arrays has one tree in it, which can be a `Leaf`.

- `Tree.insert`, a `(Fn [(Tree a) a (Fn [(Ref a) (Ref a)] Bool)] (Tree a))`: takes a tree, a value and a function that says whether its first argument comes
  before its second. Gives the tree with the value in it, in a new `Node` in the place of a `Leaf`, without turning the tree. If the tree already has an equal value (neither
  comes before the other), nothing is added, and the value that was there stays.
- `Tree.size`, a `(Fn [(Ref (Tree a))] Int)`: how many values there are.
- `Tree.depth`, a `(Fn [(Ref (Tree a))] Int)`: 0 for a `Leaf`, otherwise 1 more than the deepest of the two sides.
- `Tree.to-array`, a `(Fn [(Tree a)] (Array a))`: takes the tree, and gives all its values in order.

A value can be of a type that cannot be copied, because it has a drop function. So `Tree.insert` and `Tree.to-array` cannot use `@` on a value or on a tree.
