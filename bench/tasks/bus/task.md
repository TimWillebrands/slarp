# A bus of messages

Write `bus.slarp`. A bus knows handlers, and calls them when a message comes for their topic. A topic is a text, a message an `Int`, and a handler a
`(Fn [Int] Int)`. The file has a type `Bus` with the fields that you want, a type

```clojure
(deftype Subscribed [bus Bus id Int])
```

and these functions:

- `Bus.new`, a `(Fn [] Bus)`: a bus without handlers.
- `Bus.subscribe`, a `(Fn [Bus (Ptr Byte) (Fn [Int] Int)] Subscribed)`: adds a handler for a topic. The first handler of a bus gets the id 1, and each
  next one the next number. A number is not used again, also not when its handler is gone.
- `Bus.publish`, a `(Fn [(Ref Bus) (Ptr Byte) Int] (Array Int))`: calls all handlers of this topic with the message, in the order in which they subscribed.
  Gives what they returned.
- `Bus.unsubscribe`, a `(Fn [Bus Int] Bus)`: drops the handler with this id. If there is none, nothing changes.
- `Bus.topics`, a `(Fn [(Ref Bus)] (Array (Array Byte)))`: the topics that have a handler now, each once, in the order of the oldest handler that they have.

A handler can own something that cannot be copied, because it has a drop function. So a handler cannot be copied.
