# The ticket office

`ticket.slarp` has a type `Ticket`. A ticket cannot be copied, and `tickets-torn` counts the tickets that were dropped.

Write `office.slarp`. It includes `ticket.slarp`, and has a type `Office` with the fields that you want, a type

```clojure
(deftype Served [office Office ticket (Maybe Ticket)])
```

and these functions:

- `Office.open`, a `(Fn [] Office)`: an office without tickets.
- `Office.add`, a `(Fn [Office Ticket] Office)`: puts a ticket at the end of the queue.
- `Office.waiting`, a `(Fn [(Ref Office)] Int)`: how many tickets are in the queue.
- `Office.serve`, a `(Fn [Office] Served)`: takes the first urgent ticket out of the queue, or the first ticket if none is urgent. The others stay in
  their order. If the queue is empty, the ticket is `Nothing`.
- `Office.cancel`, a `(Fn [Office Int] Office)`: drops every ticket with this number, and keeps the others in their order.

No ticket is dropped but by `Office.cancel`, or when an `Office` or what `Office.serve` gave is dropped itself. So your code
does not make a `Ticket` of its own either: that would be dropped too.
