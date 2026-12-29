# Settings in a text

Write `settings.slarp`. It reads settings from a text like this:

```text
# the pond
name = Koi & Co
fish=12
sizes = 3, 14, 15

greeting = hello {name}, {fish} fish
```

Each line is a key, a `=` and a value. Only the first `=` of a line counts: a value can have more of them. Spaces around the key and around the value do not belong to them. A line that is empty or has only spaces, a line whose
first character after the spaces is `#`, and a line without a `=` are skipped.

The file has the type `(deftype Setting [key (Array Byte) value (Array Byte)])` and these functions:

- `Settings.read`, a `(Fn [(Ref (Array Byte))] (Array Setting))`: the settings of a text, in order.
- `Settings.text`, a `(Fn [(Ref (Array Setting)) (Ptr Byte)] (Maybe (Array Byte)))`: the value of a key. If the key is there more than once, the last one counts.
- `Settings.number`, a `(Fn [(Ref (Array Setting)) (Ptr Byte) Int] Int)`: the value of a key as a whole number, or the last argument if there is no such key or its value is not a whole number.
- `Settings.numbers`, a `(Fn [(Ref (Array Setting)) (Ptr Byte)] (Array Int))`: the value of a key as whole numbers with a comma between them, with or without spaces around them. What is not a whole number is
  left out. Without such a key the result is empty.
- `Settings.fill`, a `(Fn [(Ref (Array Setting)) (Ref (Array Byte))] (Array Byte))`: the text with every `{key}` replaced by the value of that key. A `{...}` with something that is not a key stays as it is. No value has a `{` in it that has to be replaced.
