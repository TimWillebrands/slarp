# Spans

A span is a piece of a text that is not copied. Write `spans.slarp` with this type, exactly like this:

```clojure
(deftype Span [text (Ref (Array Byte)) start Int end Int])
```

`start` is the index of the first byte, `end` is the index after the last. Add these functions. `Span.trim` and `Span.fields` do not copy any text:
the `text` of what they give is the `text` of the span that they got.

- `Span.of`, a `(Fn [(Ref (Array Byte))] Span)`: all of a text.
- `Span.to-string`, a `(Fn [Span] (Array Byte))`: a copy of the piece.
- `Span.trim`, a `(Fn [Span] Span)`: without the spaces and tabs at both ends. If there is nothing else in it, the length of the result is 0.
- `Span.fields`, a `(Fn [Span Byte] (Array Span))`: the pieces between a separator, each trimmed. There is always one more than there are separators
  in the span, so an empty span gives one empty field. It never looks outside the span.
- `Span.is`, a `(Fn [Span (Ptr Byte)] Bool)`: whether the piece is the same as a literal, as in `(Span.is s "carp")`.
