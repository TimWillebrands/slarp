# Style

Slarp has one layout. `slarp fmt` gives it to a file, and there is nothing to set. `slarp lint` finds what compiles and says less or more than it
means. `slarp editor` teaches [an editor](#editors) the colours and the indentation.

## Layout

```clojure
; stock.slarp
(include "std.slarp")
(defmodule Stock
    (def most 12) ;there is no room for more
    (def here 3)
    (def sold-today 0)     ; starts again each morning
    (defn sell! [ n ]
      (let [left (- here n)
        enough (>= left 0)]
        (do (when enough (do (set! here left)
            (set! sold-today (+ sold-today n))))
          enough
        ))))
(defn main [] (do (println-show (Stock.sell! 2)) (println-show Stock.here) 0))
```

```text
true
1
```

```sh
$ slarp fmt stock.slarp
stock.slarp
$ cat stock.slarp
; stock.slarp
(include "std.slarp")
(defmodule Stock
  (def most       12) ; there is no room for more
  (def here       3)
  (def sold-today 0)       ; starts again each morning
  (defn sell! [n]
    (let [left   (- here n)
          enough (>= left 0)]
      (do (when enough (do (set! here       left)
                           (set! sold-today (+ sold-today n))))
          enough))))
(defn main [] (do (println-show (Stock.sell! 2)) (println-show Stock.here) 0))
$ slarp fmt --check stock.slarp
$ echo $?
0
```

You say where a line ends, and where there is an empty line. All else follows from that:

| What | Goes |
| --- | --- |
| A line in `(f a b)` | Below `a`. If `a` is not on the line of `f`, two columns in |
| A line in a form with a body: `let`, `fn`, `if`, `when`, `while`, `match`, `for`, `foreach`, `each-row`, `unless`, `try`, `the`, and all that starts with `def` | Two columns in |
| A `(fn ...)` that starts a line | Two columns in, in any form |
| A line in `[a b]`, or in a list that does not start with a name | Below `a` |
| A value behind a name, on lines below each other | [In one column](#values-in-a-column) |
| A closing bracket | Right behind what it closes. After a comment with its own line, on the next line |
| Two forms on one line | One space apart. `&`, `@`, `%` and `'` touch what they belong to |
| Empty lines | One at most, and none at the start or the end of the file |
| A comment behind code | In the column where it was, or further if the code needs that. Comments that were in one column stay in one |
| A comment with its own line | Where code would be |
| A `;` | A space behind it |

A line of more than 150 columns, without the comment behind it, gets more ends, from the outside in. In a `do`, `cond`, `and`, `or`, `if` or `let` each
part gets its own line then. A call gets as few as it can. A text or a name that is too long stays.

Texts stay as they are, and so do the first lines [that are for the system](scripts.md#without-slarp-in-your-path). Before `fmt` writes a file, it compares all
words and comments with those of the source. A file with an error in its brackets or its words stays as it was.

### Values in a column

These have their values in one column, if they are on lines right below each other:

- `(set! name value)`, and `(Pointer.set! p i value)` and every other `set!` of a module. Only those with the same name in front go together
- `(def name value)`
- The pairs in a `let`, a `try` or a `deftype`, for each pair that has a line of its own

An empty line, a comment with its own line, or a line with something else starts a new column. So does a line that would get more than 150 columns.

## What lint finds

`slarp lint` only looks at how a file is written. It knows no types and does not read what the file includes, so it also works for a part of a program.

| It says | For example | Write |
| --- | --- | --- |
| `is never used`, with a name | `(let [n 1] 2)`, `(fn [x] 0)`, `(defn f [a b] a)`, `(Maybe.Just x) 1` in a `match` | Leave it out. If something has to be there, as for a function that gets two values, `_` or `_x` |
| `this does nothing` | `(do (+ x 1) x)`, `(set! x x)` | Leave it out |
| `this test is always true`, `always false` | `(if true a b)` | The side that it takes |
| `this test is in the cond already` | `(cond (= x 1) a (= x 2) b (= x 1) c d)` | Leave it out |
| `both sides are the same` | `(and a a)`, `(< x x)` | `a`, `false` |
| `both sides of this if are the same` | `(if c a a)` | `a` |
| `this if gives what its test gives`, `the opposite of its test` | `(if c true false)` | `c`, `(not c)` |
| `an if with one side` | `(if c a ())`, `(if c () a)` | `(when c a)`, `(when (not c) a)` |
| `a cond with one test` | `(cond c a b)` | `(if c a b)` |
| `a Bool needs no comparison` | `(= c true)` | `c` |
| `a not around a not`, `a =` or `a /=` | `(not (= a b))` | `(/= a b)` |
| `a do around one form` | `(do a)` | `a` |
| `a do in a do` | `(do a (do b c))` | `(do a b c)` |
| `a let without names` | `(let [] a)` | `a` |

```clojure
; sign.slarp
(include "std.slarp")
(defn sign [n unused] (cond (not (= n 0)) (if (< n 0) -1 1) 0))
(defn main [] (do (println-show (sign -5 0)) 0))
```

```text
-1
```

```sh
$ slarp lint sign.slarp
sign.slarp:3: lint: unused is never used
  in: (defn sign [n unused] (cond (not (= n 0)) (if (< n 0) -1 1) 0))
  fix: leave it out, or call it _unused
sign.slarp:3: lint: a cond with one test
  in: (cond (not (= n 0)) (if (< n 0) -1 1) 0)
  fix: (if (not (= n 0)) (if (< n 0) -1 1) 0)
sign.slarp:3: lint: a not around a =
  in: (not (= n 0))
  fix: (/= n 0)
$ echo $?
1
```

You cannot switch a rule off for one place. So there is no rule for what is sometimes right:

- `(= x x)` asks whether a float is a number, and not NaN. `(not (< a b))` is not the same as `(>= a b)` for those.
- A call in a `cond` can give something else the next time.
- A division in a `do` can stop the program.

## Editors

| Command | Writes | To |
| --- | --- | --- |
| `slarp editor neovim` | Colours, indentation, comments | `~/.local/share/nvim/site/`. It follows `XDG_DATA_HOME` and `NVIM_APPNAME`. On Windows `%LOCALAPPDATA%\nvim-data\site\` |
| `slarp editor vim` | The same | `~/.vim/`, on Windows `vimfiles\` |
| `slarp editor vscode` | Colours, brackets, comments | An extension, that it installs with the command `code` |

Start the editor again after that. Run the command again when you have a new Slarp. It replaces its own files and no others.

With a folder behind it, the files go there: `slarp editor vim ~/dotfiles/vim`. For VS Code that is one file, `slarp.vsix`. Use this for an editor that is made from VS Code,
such as VSCodium: `slarp editor vscode .`, and then `codium --install-extension slarp.vsix`.

For another editor, choose the colours of Clojure. Most words and brackets are the same.

To format each file when you save it, put this in `init.vim` or `.vimrc`:

```sh
set autoread
autocmd BufWritePost *.slarp silent execute '!slarp fmt %:S' | checktime
```
