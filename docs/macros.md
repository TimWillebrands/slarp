# Macros

A macro is a function that runs in the compiler. It gets the forms of its call as they
are written, not their values. The code that it returns replaces the call.

Use one for what a function cannot do: change a variable of its caller, take any number
of arguments, see the text of an expression, or define things.

```clojure
(include "std.slarp")

(defmacro swap! [a b]
  `(let [tmp %a] (do (set! %a %b) (set! %b tmp))))

(defn main []
  (let [low 9 high 2]
    (do (when (> low high) (swap! low high))
        (print-int low) (print " ") (print-int high) (println "")
        0)))
```

```text
2 9
```

Before the compiler looks at types or ownership, it turns `(swap! low high)` into
`(let [tmp low] (do (set! low high) (set! high tmp)))`. The machine code is the same as if you had written that out.

`tmp` belongs to the macro. So `(swap! tmp other)` works too, with a `tmp` of the caller:
see [where a name comes from](#where-a-name-comes-from).

The [library](library.md#macros) has `for`, `foreach`, `each-row`, `unless` and `->`.

## Templates

| Write | Means |
| --- | --- |
| `` `form `` | The form itself, as a template |
| `%x` | In a template: the value of `x` goes here |
| `%@xs` | In a template: the elements of the list `xs` go here, one by one |
| `name#` | In a template: a new name in every expansion, for [what it defines](#at-the-top-level) |
| `'form` | The form itself, nothing filled in |

A parameter holds a form. Use it twice and the form is there twice, and runs twice. Bind
it to a local if it should run once:

```clojure
(include "std.slarp")

(defmacro twice-bad [x] `(+ %x %x))
(defmacro twice [x] `(let [once %x] (+ once once)))

(def calls 0)
(defn next [] (do (set! calls (+ calls 1)) calls))

(defn main []
  (do (print-int (twice-bad (next))) (print " ")   ; (+ (next) (next))
      (print-int (twice (next))) (println "")
      0))
```

```text
3 6
```

## Deciding

The body of a macro is written in a small separate language. It can look at its arguments
and choose which code to make. `:rest` collects the remaining arguments in a list.

```clojure
(include "std.slarp")

; (say "caught " n " fish"): prints text as text and anything else as a number.
(defndynamic printed [parts]
  (if (empty? parts)
    '()
    (cons (if (string? (car parts)) `(print %(car parts)) `(print-int %(car parts)))
          (printed (cdr parts)))))
(defmacro say [:rest parts] `(do %@(printed parts) (println "")))

; (sum a b c): + takes two arguments, this takes any number.
(defmacro sum [x :rest more]
  (if (empty? more) x `(+ %x (sum %@more))))

; (check test): says which test it was that failed.
(defmacro check [test]
  `(when (not %test)
     (do (print "check failed: ") (println %(str test)))))

(defn main []
  (let [carp 2 herring 5]
    (do (say "caught " (sum carp herring 1) " fish, " carp " of them carp")
        (check (> herring carp))
        (check (= (sum carp herring) 8))
        0)))
```

```text
caught 8 fish, 2 of them carp
check failed: (= (sum carp herring) 8)
```

A macro can return a call of a macro, itself included, because the compiler expands the
result again. The body of a macro cannot call a macro. Use `defndynamic` instead, a function that runs in
the compiler, such as `printed` above. Macros can call it, and it can call itself. Its arguments are evaluated first, as for
any function.

| Form | Value |
| --- | --- |
| `(if test a b)` `(cond test a ... default)` `(and a b)` `(or a b)` `(not a)` | As in [Slarp](syntax.md#control-flow). A test is `true` or `false` |
| `(let [x 1 y x] body)` | `body` |
| `(list a b)` `(array a b)` `[a b]` | A new list `(a b)`, or array `[a b]` |
| `(car xs)` `(cdr xs)` | The first element, and the list or array without it |
| `(cons x xs)` `(append xs ys)` | With `x` in front, and one after the other |
| `(nth xs 2)` `(length xs)` `(empty? xs)` | |
| `(list? x)` `(array? x)` `(symbol? x)` `(int? x)` `(number? x)` `(string? x)` | What kind of form `x` is |
| `(= a b)` `(/= a b)` | Whether two forms are written the same |
| `(+ a b)` `-` `*` `/` `mod` `<` `<=` `>` `>=` | On numbers, in the compiler. A result has at most 18 digits, as a number you write |
| `(str x)` | A string with `x` as it is written, on one line and without comments: `007` stays `007`. `'y` comes out as `(quote y)`, `1.5f64` as `1.5` |
| `(Symbol.concat a b ...)` | One name out of names, numbers and strings |
| `(gensym)` | A name that the program does not have |
| `(macro-error "text")` | Rejects the program, with this text and the line of the call |
| `&x` `@x` | The form `&x` or `@x`, around the value of `x` |

A number, a character or a string stands for itself. A name is a parameter, or a local of `let`.

## Names with a value

A macro with `:rest more` can have names with a value behind them. The library has two functions to take those apart:
`(value-named 'turned more 0)` is what stands behind `turned`, or `0` if it is not there, and `(values-not-named more '(turned colour))`
has the pairs with another name.

```clojure
(include "std.slarp")

(defn plank [long turned colour] (str long " m, " turned " degrees, " colour "\n"))
(defmacro board [long :rest more]
  (if (empty? (values-not-named more '(turned colour)))
    `(plank %long %(value-named 'turned more 0) %(value-named 'colour more "brown"))
    (macro-error "a board has: turned, colour")))

(defn main []
  (do (String.print &(board 2 colour "red"))
      (String.print &(board 3 turned 15))
      0))
```

```text
2 m, 0 degrees, red
3 m, 15 degrees, brown
```

## At the top level

A macro call at the top level can make definitions. To make more than one, return a `do`.
`[%@xs]` turns a list into the array that a definition needs.

```clojure
(include "std.slarp")

; (defcounter hits): hits! counts one more, hits-reset! starts again.
(defmacro defcounter [name]
  `(do (def count# 0)
       (defn %(Symbol.concat name '!) [] (do (set! count# (+ count# 1)) count#))
       (defn %(Symbol.concat name '-reset!) [] (set! count# 0))))

(defmodule Stats
  (defcounter hits)
  (defcounter misses))

(defn main []
  (do (Stats.hits!) (Stats.hits!) (Stats.misses!)
      (Stats.hits-reset!)
      (print-int (+ (* 10 (Stats.hits!)) (Stats.misses!))) (println "")
      0))
```

```text
12
```

The definitions belong to the module where the macro is called, so here the names are
`Stats.hits!` and `Stats.misses!`. `count#` becomes a new name in each call,
such as `count#1` and `count#2`. So the two counters do not share a global, and no other
code can name it.

You can also call a macro where a type or a `match` pattern is expected:
`(defmacro Ints [] '(Array Int))` makes `(Ints)` a type. A call can also be the value of a
`def`, or the size in `(static T n)`.

Macros can be used before they are defined, like functions. The one exception is a macro
that another macro makes: at the top level it can be called only below the call that
makes it.

## Where a name comes from

A name keeps the meaning it has where it was written. The compiler looks up a name in a template where
the macro is defined. It looks up a name that the caller passes in where the call is, also
when the macro puts it in another module, or in a macro that it makes. The same goes for
locals:

```clojure
(include "std.slarp")

(def rate 3)
(defmacro taxed [x] `(let [total (* rate %x)] (+ total 1)))

(defn main []
  (let [total 10 rate 100]                 ; other names than the macro's total and rate
    (do (print-int (taxed total))          ; (3 * 10) + 1
        (print " ")
        (print-int (+ total rate))
        (println "")
        0)))
```

```text
31 110
```

So a template cannot see the locals of its caller, and the caller cannot see the locals
of a template. To share a name, pass it as a parameter, as `i`
in [`(for [i 0 3] ...)`](library.md#macros).

If you call a macro of a [module](modules.md) from elsewhere, the names in its template still mean those of the module:

```clojure
(include "std.slarp")

(defmodule Money
  (private cents-per-unit)
  (def cents-per-unit 100)
  (defn show [cents] (do (print-int (/ cents cents-per-unit)) (println " units")))
  ; cents-per-unit and show are Money's, also where Money is not in use.
  (defmacro show-units [n] `(show (* cents-per-unit %n))))

(def cents-per-unit 7)   ; another one: the macro does not mean this

(defn main []
  (do (Money.show-units (+ cents-per-unit 1))
      0))
```

```text
8 units
```

So a macro can use the [private](modules.md#private) names of its module, and its caller
still cannot.

The compiler looks up two kinds of names in a template where the call is:

- A name that the macro also defines there. It means that definition first, even if something else has
  that name. So `defcounter` above finds the `count#` that it has just defined in `Stats`. If
  the macro defines the name more than once, the nearest definition counts, from the inside out. The same goes for
  a `use` of a module that the macro makes. If the macro makes another macro, that one finds the definitions that were made along with it,
  wherever you call it.
- A name that means nothing where the macro is defined.

`private` applies to the code that a macro makes as if you had written it there by hand.

## When it goes wrong

An error in the code that a macro made has the line of the call. An
error in the macro itself has the line in the macro, and then the line of the call:

```clojure
(defmacro first-of [xs] (car xs))

(defn main [] (first-of 5))
```

```text
x.slarp:1: error: bad argument in macro: car, in macro first-of from x.slarp:3
```

Use `macro-error` to say what your macro expects. That message gets the line of the call.

| Looks right | But | Do |
| --- | --- | --- |
| `` `(+ x 1) `` | `x` is a name of the template, not the parameter | `` `(+ %x 1) `` |
| `` `(set! i (+ i 1)) ``, for the caller's `i` | A template does not see the caller's locals: `unbound symbol: i` | Take it as a parameter: `` `(set! %v (+ %v 1)) `` |
| `` `(let [it %x] %body) ``, and `it` in the body | The caller's `it` is not the macro's | Let the caller name it: `` `(let [%name %x] %body) `` |
| `` `(deftype %name %fields) `` | A `:rest` parameter is a list, `deftype` wants `[...]` | `[%@fields]` |
| `(helper x)` in the body, `helper` a macro | The body can only call a `defndynamic` | Make `helper` one, or put the call in the template |
| `(defmacro when ...)` | Built-in forms and top-level forms keep their names | Another name |
| `((op) x 1)`, and `op` makes `set!` or `if` | A call in the place of a function gives a function. A form is `unbound symbol` there | Make the whole form: `(op x 1)` |
| `(defndynamic list ...)` | The functions that [a macro can use](#deciding) keep their names, inside a macro | Another name |
| `` `(let %bindings ...) `` | A call cannot stand for the `[...]` of a `let`, a `defn` or a `deftype` | Make the `[...]` in the template: `[%@bindings]` |

In a message, a name like `total~7` is the local `total` of a macro.

A number with a decimal point or a suffix, such as `1.5` or `2u8`, is a form that a macro
can pass on, compare with `=` and write with `str`. A macro cannot calculate with it, and
`int?` is false for it. `number?` is true for both kinds.

Limits:

- A template inside a template does not work as a separate template.
- A macro that keeps making a call of itself stops with `macro expands without end`. One that keeps evaluating in
  its body stops with `macro runs too long`.
- A `defndynamic` can call itself about 1000 deep, less if the
  call is inside other forms.
- The code that a macro makes cannot nest deeper than any other code.

The numbers are in [Limits](front-end.md#limits).
