# Macros

A macro is a function that runs in the compiler. It gets the forms of its call as they
are written, not their values. What it returns takes the place of the call.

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
`(let [tmp low] (do (set! low high) (set! high tmp)))`. A macro costs nothing when the
program runs: the result is the same as if you had written that out.

`tmp` is the macro's own. `(swap! tmp other)` works as well, with a `tmp` of the caller:
see [where a name comes from](#where-a-name-comes-from).

The [library](library.md#macros) has `for`, `foreach`, `unless` and `->`.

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

The body of a macro is code, in a small language of its own. It can look at its arguments
and choose what to make. `:rest` collects the arguments that are left in a list.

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

A macro can make a call of a macro, itself included: what a macro returns is expanded
again. It cannot call one in its body. For that there is `defndynamic`: a function of the
compiler. Macros call it, and it calls itself. Its arguments are evaluated first, as for
any function. `printed` above is one.

| Form | Value |
| --- | --- |
| `(if test a b)` `(cond test a ... default)` `(and a b)` `(or a b)` `(not a)` | As in [Slarp](syntax.md#control-flow). A test is `true` or `false` |
| `(let [x 1 y x] body)` | `body` |
| `(list a b)` `(array a b)` `[a b]` | A new list `(a b)`, or array `[a b]` |
| `(car xs)` `(cdr xs)` | The first element, and the list or array without it |
| `(cons x xs)` `(append xs ys)` | With `x` in front, and one after the other |
| `(nth xs 2)` `(length xs)` `(empty? xs)` | |
| `(list? x)` `(array? x)` `(symbol? x)` `(int? x)` `(string? x)` | What kind of form `x` is |
| `(= a b)` `(/= a b)` | Whether two forms are written the same |
| `(+ a b)` `-` `*` `/` `mod` `<` `<=` `>` `>=` | On numbers, in the compiler. A result has at most 18 digits, as a number you write |
| `(str x)` | A string with `x` as you would write it, on one line and without comments. `'y` comes out as `(quote y)`, `1.5f64` as `1.5` |
| `(Symbol.concat a b ...)` | One name out of names, numbers and strings |
| `(gensym)` | A name that the program does not have |
| `(macro-error "text")` | Rejects the program, with this text and the line of the call |
| `&x` `@x` | The form `&x` or `@x`, around the value of `x` |

A number, a character or a string is itself. A name is a parameter, or a local of `let`.

## At the top level

A macro call at the top level can make definitions. `do` holds more than one. A list
turns into the array that a definition wants with `[%@xs]`.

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

What a macro defines is in the module of its call: these are `Stats.hits!` and
`Stats.misses!`. A definition has to have a name. `count#` gives each call another one,
such as `count#1` and `count#2`. So the two counters do not share a global, and nothing
else can name it.

A call can also stand where a type or a `match` pattern is expected:
`(defmacro Ints [] '(Array Int))` makes `(Ints)` a type. And it can be the value of a
`def`, or the size in `(static T n)`.

Macros can be used before they are defined, like functions. The one exception is a macro
that another macro makes: at the top level it can be called only below the call that
makes it.

## Where a name comes from

A name means what it meant for whoever wrote it. What a template names is looked up
where the macro is. What the caller passes in is looked up where the call is, also when
the macro puts it in another module, or in a macro that it makes. That holds for locals
too:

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
of a template. Whatever the two should share goes through a parameter, as the name `i`
does in [`(for [i 0 3] ...)`](library.md#macros).

A macro in a [module](modules.md) is called from other places, and brings its module along:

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

Two things are looked up where the call is:

- What a macro defines there is first of all for the names it wrote along with it, whatever
  else has that name. That is how `defcounter` above finds the `count#` it has just defined
  in `Stats`. If it defines the name more than once, the nearest is meant, from the inside
  out. A module it makes is what its own `use` means, and a macro it makes finds what was
  defined along with it wherever that macro is called.
- A name of the template that means nothing where the macro is.

`private` holds for what a macro makes as if you had written it there by hand.

## When it goes wrong

A mistake in the code a macro made is reported like any other, on the line of the call. A
mistake in the macro itself names the line in the macro, and the call that got there:

```clojure
(defmacro first-of [xs] (car xs))

(defn main [] (first-of 5))
```

```text
x.slarp:1: error: bad argument in macro: car, in macro first-of from x.slarp:3
```

Say what your macro wants with `macro-error`. That message gets the line of the call.

| Looks right | But | Do |
| --- | --- | --- |
| `` `(+ x 1) `` | `x` is a name of the template, not the parameter | `` `(+ %x 1) `` |
| `` `(set! i (+ i 1)) ``, for the caller's `i` | A template does not see the caller's locals: `unbound symbol: i` | Take it as a parameter: `` `(set! %v (+ %v 1)) `` |
| `` `(let [it %x] %body) ``, and `it` in the body | The caller's `it` is not the macro's | Let the caller name it: `` `(let [%name %x] %body) `` |
| `` `(deftype %name %fields) `` | A `:rest` parameter is a list, `deftype` wants `[...]` | `[%@fields]` |
| `(helper x)` in the body, `helper` a macro | The body can only call a `defndynamic` | Make `helper` one, or put the call in the template |
| `(defmacro when ...)` | Built-in forms and top-level forms keep their names | Another name |
| `((op) x 1)`, and `op` makes `set!` or `if` | A call in the place of a function gives a function. A form is `unbound symbol` there | Make the whole form: `(op x 1)` |
| `(defndynamic list ...)` | So do the functions of the table above, inside a macro | Another name |
| `` `(let %bindings ...) `` | A call cannot stand for the `[...]` of a `let`, a `defn` or a `deftype` | Make the `[...]` in the template: `[%@bindings]` |

In a message, a name like `total~7` is the local `total` of a macro.

A number with a decimal point or a suffix, such as `1.5` or `2u8`, is a form that a macro
can pass on, compare with `=` and write with `str`. It cannot calculate with it, and
`int?` is false for it.

Limits: a template inside a template is not a template of its own. A macro that keeps
making a call of itself stops with `macro expands without end`, and one that goes on and on in
its body with `macro runs too long`. A `defndynamic` can call itself about 1000 deep, less if the
call is inside other forms. What a macro builds can nest as deep as a program can, and no deeper.
The numbers are in [Limits](compiler.md#limits).
