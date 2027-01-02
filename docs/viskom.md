# Viskom

Viskom is a toolkit for programs with a window: buttons, fields, lists, menus and dialogs, in the look of Windows XP with a finish of glass. The same parts
make a whole desktop, with windows of its own. The name is Dutch for a fishbowl.

## Before you start

Start with [Slarp](start.md#run-your-first-program) in the repository root. A window needs SDL 3, and a graphics processor that has Metal or Vulkan 1.3.

| On | Install SDL 3 |
| --- | --- |
| macOS | `brew install sdl3` |
| Ubuntu 25.04 or later | `sudo apt install libsdl3-0` |
| Windows | Put `SDL3.dll` from its [releases](https://github.com/libsdl-org/SDL/releases) beside the program |

`App.run!` looks beside where you start the program first, and then in the system. To give your program to somebody else, put the library beside it.

## A first window

Save this as `counter.slarp` in the repository root, and run `./slarp counter.slarp`.

```clojure
(include "std.slarp")
(include "viskom/app.slarp")

(deftype Counter [count Int])

(defn view [s u]
  (Viskom.column u [pad 12 gap 8]
    (Viskom.text u &(str "Pressed " @(Counter.count s) " times"))
    (Viskom.row u [gap 6]
      (Viskom.button u "more" "Once more" main true)
      (Viskom.button u "none" "Start again" off (= @(Counter.count s) 0)))))

(defn update [s e]
  (Viskom.on e
    "more" (let [n @(Counter.count &s)] (Counter.set-count s (+ n 1)))
    "none" (Counter.set-count s 0)
    s))

(defn main [] (App.run! "Counter" 300 120 (Counter.init 0) view update))
```

A program is three things:

- **The state**: one value, of a type of your own.
- **`view`**: what there is to see for that state. It runs for every picture, and makes all parts again. You never change a part that is there.
- **`update`**: the next state, for something that somebody did. `Viskom.on` chooses by the id of the event. Its last line is for every other event.

`App.run!` does the rest, and gives the exit code for `main`. It makes a new picture only when something happened or something moves. A program that nobody touches
waits, and takes no time.

`examples/viskom/` has more: `gallery.slarp` shows every part, `notes.slarp` is a text editor, and `desktop.slarp` is a desktop.

## Ids and events

The id of a part is a literal. It is also the event: a press on the button `"more"` sends `"more"`. An event (`Viskom.Event`) has:

| Field | What |
| --- | --- |
| `id` | The id of the part |
| `item` | Which one, for an item of a list, a tab, a radio button or an option |
| `on` | What a check box or another switch has to become |
| `x` `y` | The new value of a slider in `x`, or a place |
| `text` | The new text of a field |

A part never changes its own value. A check box sends what it has to become, `update` puts that in the state, and the next picture shows it. So a field that
should only take digits is an `update` that leaves the others out.

Two parts that do the same can have the same id, such as a button in a toolbar and a choice in a menu.

What stays without your help: where the keys go, what is selected in a text, undo, how far a list is scrolled, and which menu is open.

These come from the window itself: `"quit"` when somebody closes it, and `"resized"` with the size in `x` and `y`, also before the first picture.

## Parts

A text is a literal, or a reference to a String. Behind what is in this table you can write settings, as names with values.

| Part | What |
| --- | --- |
| `(Viskom.text u "..")` `(Viskom.heading u "..")` `(Viskom.reading u "..")` | Words, words above something, and words to read on as many lines as it takes |
| `(Viskom.button u "id" "..")` | A button. `main true` for the one that Enter presses, `escape true` for Escape, `tone Viskom.GO` or `Viskom.DANGER` for its colour |
| `(Viskom.link u "id" "..")` | Words to press |
| `(Viskom.check u "id" ".." on)` | A check box |
| `(Viskom.radios u (Viskom.radio u "id" 0 ".." on) ..)` | Radio buttons that exclude each other |
| `(Viskom.field u "id" &text)` `(Viskom.area u "id" &text)` | A line to type in, and a text of more lines. `secret true` hides it, `bad true` marks it as wrong, and `opens "id"` is for Enter in a field |
| `(Viskom.slider u "id" value)` | A number: `from 0 to 100 step 5` |
| `(Viskom.progress u 0.6)` | How far something is, 0 to 1. `busy true` when nobody knows |
| `(Viskom.combo u "id" "shown" (Viskom.option u 0 ".." on) ..)` | One of some, in a list that opens |
| `(Viskom.list-box u "id" (Viskom.item u "row" 0 ".." on) ..)` | A list that scrolls. `opens "id"` on an item is for a second press |
| `(Viskom.item-row u "row" 0 on (Viskom.cell u ".." 100) ..)` | An item with more in it. `(Viskom.column-head u "sort" 0 ".." 100)` is for above the list |
| `(Viskom.tabs u (Viskom.tab u "tab" 0 ".." on) ..)` `(Viskom.sheet u ..)` | Tabs, and the sheet below them for what belongs to the one that is on |
| `(Viskom.group u ".." ..)` | A line with a name around what belongs together |
| `(Viskom.labelled u "Name" 80 part)` | A name before a part, 80 points wide |
| `(Viskom.task-pane u "id" (Viskom.task-group u "id" ".." open ..))` | The pane at the left of a window, with groups that open and close |
| `(Viskom.icon u Viskom.Icons.SAVE 16)` `(Viskom.picture u image 64 64)` | A sign of `modules/viskom/icons.slarp`, and a picture |
| `(Viskom.drawn u "id" 200 100)` | A room that you [draw](#draw-something-yourself) yourself |

Every part can have `tip ".."`, `off true`, `name ".."` for what it is called where nobody sees it, and `menu "id"` for a [menu](#menus-and-dialogs) of the right
button. A name that is not a setting is an error, which lists all of them.

## Where things go

| Container | What is in it lies |
| --- | --- |
| `(Viskom.column u ..)` | below each other |
| `(Viskom.row u ..)` | beside each other |
| `(Viskom.flow u ..)` | beside each other, on as many lines as it takes |
| `(Viskom.stack u ..)` | over each other |
| `(Viskom.scroll u "id" ..)` | below each other, and it scrolls when it does not fit |

The window is a column by itself. So a view can be a `do` with the parts below each other, and one container that has to fill the window needs `grow 1`.

The settings of a container are an array before what is in it: `(Viskom.row u [pad 12 gap 6 push Viskom.END] ..)`. Sizes are in points, which are larger than a pixel on
a screen with small pixels.

| Setting | What |
| --- | --- |
| `pad` `pad-x` `pad-y` `left` `top` `right` `bottom` | Room around what is in it |
| `gap` | Room between two parts |
| `grow 1` | Takes the room that is left. Of two parts, one with `grow 2` gets twice as much |
| `push` | Where things go along the way: `Viskom.BEGIN`, `Viskom.MIDDLE`, `Viskom.END`, or `Viskom.APART` with the room between them |
| `lay` | The same across it, with `Viskom.STRETCH` to fill it. `own` is that for one part by itself |
| `wide` `high` | A fixed size. `least-w` `most-w` `least-h` `most-h` are its limits |

`(Viskom.space! u)` takes the room that is left, and `(Viskom.line! u)` is a line between two parts. In a body you can use all of Slarp: `when` for a part that is only
there sometimes, `for` for many, and a function with `u` for what you use more often.

## Menus and dialogs

```clojure
(include "std.slarp")
(include "viskom/app.slarp")

(deftype Notes [asks Bool])

(defn view [s u]
  (do
    (Viskom.shortcut u "save" \s Viskom.COMMAND)
    (Viskom.menubar u
      (Viskom.menu u "file" "File"
        (Viskom.choice u "save" "Save" "Ctrl+S" icon Viskom.Icons.SAVE)
        (Viskom.line! u)
        (Viskom.choice u "quit" "Quit" "")))
    (Viskom.list-box u "files" [grow 1]
      (Viskom.item u "file" 0 "One" true menu "file-menu"))
    (Viskom.context u "file-menu"
      (Viskom.choice u "delete" "Delete" ""))
    (when @(Notes.asks s)
      (Viskom.dialog u "stay" "Notes"
        (Viskom.reading u "Save what changed?")
        (Viskom.row u [push Viskom.END gap 6]
          (Viskom.button u "save" "Save" main true)
          (Viskom.button u "stay" "Cancel"))))))

(defn update [s e]
  (Viskom.on e
    "quit" (do (App.stay!) (Notes.set-asks s true))
    "stay" (Notes.set-asks s false)
    "save" (do (App.quit!) s)
    s))

(defn main [] (App.run! "Notes" 300 200 (Notes.init false) view update))
```

- The keys of a choice are only words. `Viskom.shortcut` is what makes them work. `Viskom.COMMAND` is Ctrl, and Cmd on a Mac, and the words change with it.
- `Viskom.context` is the menu of the right button for every part with that `menu`. The event of a choice in it has the `item` of the part.
- A dialog is there for as long as your view says so. Its cross and Escape send its id, and nothing behind it can be used.

## What an update can ask for

| Call | What |
| --- | --- |
| `(App.quit!)` | Ends the program after this event |
| `(App.stay!)` | For `"quit"`: do not end now, as there is something to ask first |
| `(App.scheme! 1)` | Other colours: 0 Luna Blue, 1 Olive Green, 2 Silver, 3 Noir |
| `(App.title! "..")` | Another title for the window |
| `(App.tick! 1.0 "tick")` | Sends that id every second, for a clock. 0.0 stops it. You can call this before `App.run!` too |
| `(App.font! Viskom.NORMAL "my.ttf")` | Before `App.run!`: a font of your own, also for `Viskom.BOLD`, `Viskom.TITLE-FONT` and `Viskom.MONO` |
| `(App.refresh!)` | Makes a new picture. Another thread can call this, when it has something new |

## Draw something yourself

`App.run-drawn!` takes one function more, for the parts that are `Viskom.drawn`. It gets the state, the id and the number of the part, and its box in points. It draws with
[`Canvas`](lantern.md#draw-flat-shapes):

```clojure
(include "std.slarp")
(include "viskom/app.slarp")

(deftype Meter [part Float64])

(defn view [s u] (Viskom.column u [pad 12] (Viskom.drawn u "bar" 200 20)))
(defn update [s e]
  (Viskom.on e
    "bar" (Meter.set-part s (/ @(Viskom.Event.x e) 200.0))
    s))
(defn draw [s id item x y w h]
  (do (Canvas.round! x y w h 4.0 &(Canvas.ink 0xC8D4E8 1.0))
      (Canvas.round! x y (* w @(Meter.part s)) h 4.0 &(Canvas.ink 0x1F4FB0 1.0))))

(defn main [] (App.run-drawn! "Meter" 224 44 (Meter.init 0.3) view update draw))
```

A press in such a part sends its id with `on` true, and with the place in it as `x` and `y`. While somebody holds it, each move sends the same with `on` false.
Letting go sends the id of `opens`.

## Test it without a window

The core of `modules/viskom` has no window, no clock and no colours. So a test can show a view, do something and look at what comes of it.
`Viskom.Outline` says what there is in words, and uses a part by its id, as an agent or a screen reader would:

```clojure
(include "std.slarp")
(include "viskom/outline.slarp")

(defn view [u]
  (Viskom.column u
    (Viskom.heading u "Order")
    (Viskom.field u "name" "Anne" name "Your name")
    (Viskom.check u "gift" "It is a gift" false)
    (Viskom.button u "buy" "Buy")))

(defn main []
  (let [ui (Viskom.make) u &ui]
    (do (Viskom.begin! u 300.0 200.0) (view u) (Viskom.finish! u)
        (String.print &(Viskom.Outline.of u))
        (Viskom.Outline.act! u &(str "gift") &(str "on"))
        (match (Viskom.next! u)
          (Maybe.Just e) (do (print @(Viskom.Event.id &e)) (println (if @(Viskom.Event.on &e) " is on" " is off")))
          (Maybe.Nothing) (println "nothing"))
        0)))
```

```text
head		Order		
field	name	Your name	Anne	
switch	gift	It is a gift	off	
item	buy	Buy		
gift is on
```

Each row has a kind, an id, a label, a value and more, with tabs between them. They are the rows of a [view of SlarpOS](../slarpos/README.md). `row#3` is the
id of number 3 of those with the id `row`.

`modules/tests/viskom/` has such tests for every part, and `modules/tests/viskom/hand.slarp` has functions for a press, a key and what came of it.

## A desktop

`modules/viskom/desk.slarp` is a part with windows in it, that somebody can move, size, hide and close, a taskbar and a Start menu. Its state is a value in your state:

```clojure
(include "std.slarp")
(include "viskom/app.slarp")
(include "viskom/desk.slarp")

(deftype Home [desk Viskom.Desk note (Array Byte)])

(defn view [s u]
  (let [desk (Home.desk s)]
    (Viskom.Desk.screen u
      (Viskom.Desk.icons u (Viskom.Desk.icon u desk "open-notes" 0 "Notes" Viskom.Icons.EDIT))
      (Viskom.Desk.window u desk "notes" [pad 6] (Viskom.area u "note" (Home.note s)))
      (Viskom.Desk.taskbar u desk "Anne" Viskom.Icons.PERSON
        (Viskom.Desk.program u "open-notes" "Notes" "Write something down" Viskom.Icons.EDIT)
        (Viskom.Desk.place u "open-files" "My Documents" Viskom.Icons.FOLDER)
        (Viskom.Desk.ending u "quit" "Turn off" Viskom.Icons.POWER)
        (Viskom.Desk.clock u "12:30")))))

(defn update [s e]
  (let [desk @(Home.desk &s)]
    (Viskom.on e
      "note" (Home.set-note s @(Viskom.Event.text e))
      "resized" (Home.set-desk s (Viskom.Desk.sized desk @(Viskom.Event.x e) @(Viskom.Event.y e)))
      "open-notes" (Home.set-desk s (Viskom.Desk.open desk "notes" (str "Notes") Viskom.Icons.EDIT 360.0 240.0))
      (Home.set-desk s (Viskom.Desk.update desk e)))))

(defn main [] (App.run! "Desktop" 900 620 (Home.init (Viskom.Desk.empty) (str "")) view update))
```

`Viskom.Desk.open` opens a window of a program, `Viskom.Desk.update` does what any other event means for the desktop, and `Viskom.Desk.sized` tells it how large it is.
`(use Viskom)` at the top of your file lets you leave out that prefix.

Behind the windows are green hills. `(Viskom.Desk.wallpaper! u (Images.open "modules/viskom/blissful-carp.jpg"))`, as the first thing in `Viskom.Desk.screen`,
puts a picture there that covers the whole screen. That one has Slop Carp in it. The path is from where you start the program,
so give the picture along with a program for somebody else.

## On something else than a window

`App` is one way to show an interface. Another program that shows one, such as a system with a screen of its own, does this:

1. Tell what the hand did: `Viskom.move!`, `Viskom.down!`, `Viskom.up!`, `Viskom.wheel!`, `Viskom.key!` and `Viskom.write!`. `Viskom.wish!` says whether to copy or to paste.
2. Tell how many seconds went by: `Viskom.step!`. It gives true if there is something else to see, and `Viskom.rest` says how long nothing will change.
3. Take the events with `Viskom.next!`, and change the state.
4. Make the picture: `Viskom.begin!`, the view, `Viskom.finish!`.
5. Draw it: `Viskom.Luna.paint!` with a skin of `Viskom.Luna.skin`, or something that goes through the parts itself. `Canvas` gives the shapes to a graphics processor or to
   [the processor](lantern.md#without-a-graphics-processor).

All of this except step 1 to 4 for a window compiles for `--target slarpos`. Nothing on SlarpOS uses it yet.

## Limits

- A function of your own, outside a module, must not have the name of one in the module `Basis`, such as `max`, `min`, `floor` or `mix`. It would
  [take its place](lantern.md#put-your-functions-in-a-module) in the files of `modules/viskom` too.
- One window of the system for each program.
- Words go from left to right, without letters that join or change with their neighbours, such as in Arabic.
- A text that somebody writes with more keys than letters, such as in Japanese, appears when it is done. What comes before that is not to be seen.
- While somebody sizes the window on a Mac, the picture stretches. The new one comes when they let go.
- Every item of a list is made for every picture. For more than a few thousand, show a part of them.
- A screen reader of the system cannot read it yet. `Viskom.Outline` has what that needs.
- It ran on a Mac with Metal. Vulkan, Linux and Windows are not tried yet.
