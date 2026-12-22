#!/bin/sh
# Usage: tests/run.sh COMPILER [errors|programs]
# Two halves that can run apart: what must be rejected, and what must run.
cd "$(dirname "$0")/.." || exit 1
compiler=$1
part=${2:-all}
failed=0
count=0

check() { # name expected actual
    count=$((count + 1))
    [ "$2" = "$3" ] && return
    failed=1
    printf 'FAIL %s\n  expected: %s\n  actual:   %s\n' "$1" "$2" "$3"
}

# Source must be rejected with this message, exit code 1 and no output.
rejects() {
    [ "$part" = programs ] && return
    actual=$(printf '%s' "$1" | $compiler 2>&1; echo "exit $?")
    check "$1" "slarp: line $2
exit 1" "$actual"
}

accepts() {
    [ "$part" = programs ] && return
    actual=$(printf '%s' "$1" | $compiler 2>&1 >/dev/null; echo "exit $?")
    check "$1" "exit 0" "$actual"
}

# As rejects, for an expression as the body of an Int function on line 2.
rejects_expr() {
    rejects "(register f (Fn [Int] Unit)) (def g 1) (def s (static Int 4)) (sig main (Fn [Int] Int))
(defn main [p] $1)" "2: $2"
}

# Compile and run tests/NAME.slarp and compare with tests/NAME.out.
runs() {
    [ "$part" = errors ] && return
    rm -f "build/$1" # or a failed compile would run the previous one
    SLARPC=$compiler ./slarp "tests/$1.slarp" -o "build/$1"
    check "$1" "$(cat "tests/$1.out")" "$("build/$1"; echo "exit $?")"
}

# Must compile, but be stopped by a runtime check (signal, so exit code > 128).
traps() {
    [ "$part" = errors ] && return
    rm -f "build/$1"
    printf '%s' "$2" > "build/$1.slarp"
    SLARPC=$compiler ./slarp "build/$1.slarp" -o "build/$1"
    code=$("build/$1" 2>/dev/null; echo $?)
    [ "$code" -gt 128 ] && code=trapped
    check "$1" trapped "$code"
}

# Executables take a while to build, so each runs in its own process.
mkdir -p build
pids=
for name in basics ownership sums closures functions infer generics; do
    (runs $name; exit $failed) & pids="$pids $!"
done
heap='(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
'
main='(sig main (Fn [] Int)) (defn main [] '
(traps bounds-high "$heap$main @(Array.nth &[1 2] 2))"; exit $failed) & pids="$pids $!"
(traps bounds-low "$heap$main @(Array.nth &[1 2] -1))"; exit $failed) & pids="$pids $!"
(traps bounds-moved "$heap(sig e (Fn [(Array Int)] Int)) (defn e [x] 0)
$main (let [x [1]] (do (set! x (the (Array Int) [])) @(Array.nth &x 0))))"; exit $failed) & pids="$pids $!"
[ "$part" = errors ] || count=10

rejects_expr 'true' 'expected Int, got Bool'
rejects_expr '"s"' 'expected Int, got (Ptr Byte)'
rejects_expr '()' 'expected Int, got Unit'
rejects_expr 'nope' 'unbound symbol: nope'
rejects_expr 'f' 'expected Int, got (Fn [Int] Unit)'
rejects_expr '(nope 1)' 'unknown function: nope'
rejects_expr '(g)' 'unknown function: g'
rejects_expr '((f) 1)' 'wrong number of arguments: f'
rejects_expr '(1 2)' 'expected a function, got Int'
rejects_expr '(p 2)' 'expected a function, got Int'
rejects_expr '(() 2)' 'expected a function, got Unit'
rejects_expr '[1]' 'expected Int, got (Array Int)'
rejects_expr '[]' 'expected Int, got (Array _)'
rejects_expr '(do (f) 1)' 'wrong number of arguments: f'
rejects_expr '(do (f \a) 1)' 'expected Int, got Byte'
rejects_expr '(+ 1 2 3)' 'wrong number of arguments: +'
rejects_expr '(+ 1 \a)' 'expected Int, got Byte'
rejects_expr '(if 1 2 3)' 'expected Bool, got Int'
rejects_expr '(if true 2 \a)' 'expected Int, got Byte'
rejects_expr '(cond true 2)' 'cond needs a default'
rejects_expr '(do (while 1 ()) 1)' 'expected Bool, got Int'
rejects_expr '(do (and true 1) 1)' 'expected Bool, got Int'
rejects_expr '(do (= "a" "b") 1)' 'cannot compare (Ptr Byte)'
rejects_expr '(do (= 1 \a) 1)' 'expected Int, got Byte'
rejects_expr '(do (let [x 1] (set! x true)) 1)' 'expected Int, got Bool'
rejects_expr '(let [x] 1)' 'bad let bindings'
rejects_expr '(let [x (f 1)] 1)' 'cannot bind Unit'
rejects_expr '(do (let [x 1] x) x)' 'unbound symbol: x'
rejects_expr '(do (set! p 1) 1)' 'cannot set!: p'
rejects_expr '(do (set! s 1) 1)' 'cannot set!: s'
rejects_expr '(do (set! g true) 1)' 'expected Int, got Bool'
rejects_expr '(Pointer.get 1 2)' 'expected a pointer, got Int'
rejects_expr '(do (Pointer.set! s 0 true) 1)' 'expected Int, got Bool'
rejects_expr '1234567890123456789' 'integer literal too large'
rejects_expr '12ab' 'bad number'
rejects_expr '\bogus' 'unknown character name'

rejects '(def x 1' '1: unclosed bracket'
rejects '
"abc' '2: unclosed string'
rejects ')' '1: unexpected character'
rejects '1' '1: bad top-level form'
rejects '(nope)' '1: unknown top-level form: nope'
rejects '(def x (f))' '1: def needs a literal or (static T n)'
rejects '(def x (static Int 0))' '1: bad static'
rejects '(def x 1)
(def x 2)' '2: already defined: x'
rejects '(sig f Int)' '1: expected (Fn [args] ret)'
rejects '(sig f (Fn [Unit] Int))' '1: bad type'
rejects '(sig f (Fn [] (Ptr Unit)))' '1: bad type'
rejects '(sig f (Fn [] Int))' '1: sig without defn: f'
rejects '(def f 1) (defn f [] 1)' '1: already defined: f'
rejects '(defn f [x] x) (defn f [y] y)' '1: already defined: f'
rejects '(defn f x 1)' '1: bad parameters'
rejects '(sig f (Fn [] Int)) (defn f [x] 1)' '1: parameters do not match sig'
rejects '(sig f (Fn [] Int)) (defn f [] 1) (defn f [] 1)' '1: already defined: f'
rejects '(sig f (Fn [] (Ptr Byte))) (defn f [] "\q")' '1: unknown string escape'

# Ownership. a : (Array Int) is a parameter, so owned by the function.
owned="$heap(deftype P [x Int xs (Array Int)]) (deftype S A (B [Int (Array Int)]))
(sig use (Fn [(Ref (Array Int))] Int)) (defn use [r] 0)
(sig eat (Fn [(Array Int)] Int)) (defn eat [a] 0)
(sig same (Fn [(Ref Int) (Ref Int)] (Ref Int))) (defn same [a b] a)
(sig f (Fn [(Array Int) (Ref (Array Int)) S Bool] Int)) (defn f [a r s c]
"
rejects_owned() {
    rejects "$owned$1)" "7: $2"
}

# Must type check: the ownership rules may not be stricter than this.
accepts_owned() {
    accepts "$owned$1)"
}
accepts_owned '(if c (eat a) (eat a))'
accepts_owned '(cond c (eat a) (not c) 0 (eat a))'
accepts_owned '(let [b [1]] (do (eat b) (set! b [2]) (eat b)))'
accepts_owned '(let [b [1]] (do (while c (do (eat b) (set! b [2]))) (eat b)))'
accepts_owned '(+ (let [r2 &a] (use r2)) (eat a))'
accepts_owned '(+ @(same (Array.nth &a 0) (Array.nth r 0)) (eat a))'
rejects_owned '(+ (eat a) (eat a))' 'used after move: a'
rejects_owned '(+ (eat a) (use &a))' 'used after move: a'
rejects_owned '(let [b a] (use &a))' 'used after move: a'
rejects_owned '(do (if c (eat a) 0) (use &a))' 'used after move: a'
rejects_owned '(do (if c 0 (eat a)) (use &a))' 'used after move: a'
rejects_owned '(do (when c (eat a)) (use &a))' 'used after move: a'
rejects_owned '(do (and c (= (eat a) 0)) (use &a))' 'used after move: a'
rejects_owned '(do (while c (eat a)) 0)' 'moved in a loop: a'
rejects_owned '(do (while (= (eat a) 0) ()) 0)' 'moved in a loop: a'
rejects_owned '(let [p (P.init 1 a)] (use &a))' 'used after move: a'
rejects_owned '(let [r2 &a] (+ (eat a) (use r2)))' 'still borrowed: a'
rejects_owned '(let [e (Array.nth &a 0)] (+ (eat a) @e))' 'still borrowed: a'
rejects_owned '(let [b [1] e (Array.nth &b 0)] (do (set! b [2]) @e))' 'still borrowed: b'
rejects_owned '(let [b [1] e (same (Array.nth &b 0) (Array.nth r 0))] (do (set! b [2]) @e))' 'still borrowed: b'
rejects_owned '(let [b [1] e (if c (Array.nth &b 0) (Array.nth r 0))] (do (set! b [2]) @e))' 'still borrowed: b'
rejects_owned '@(same (Array.nth &a 0) &(eat a))' 'still borrowed: a'
rejects_owned '@(let [b [1]] (Array.nth &b 0))' 'reference outlives the value it borrows'
rejects_owned '@(if c (Array.nth &[1] 0) (Array.nth r 0))' 'reference outlives the value it borrows'
rejects_owned '(let [r2 r] (do (set! r2 &a) 0))' 'cannot set!: r2'
rejects_owned '(match-ref &s (S.B n xs) (match s (S.B m _) m _ @n) _ 0)' 'still borrowed: s'
rejects_owned '(match s (S.B n _) n)' 'match does not cover: A'
rejects_owned '(match s (S.B n) n _ 0)' 'wrong number of arguments: S.B'
rejects_owned '(match s (S.C n) n _ 0)' 'not a pattern for S'
rejects_owned '(match &s _ 0)' 'match needs a value, use match-ref for (Ref S)'
rejects_owned '(match-ref s _ 0)' 'match-ref needs a reference, got S'
rejects_owned '(match c _ 0)' 'cannot match Bool'
rejects_owned '(eat r)' 'expected (Array Int), got (Ref (Array Int))'
rejects_owned '(use a)' 'expected (Ref (Array Int)), got (Array Int)'
rejects_owned '(do (Array.aset! &[a] 0 [1]) 0)' 'needs an owner, cannot be used here: (Array Int)'
rejects_owned '(do (P.set-xs! &(P.init 1 a) [1]) 0)' 'needs an owner, cannot be used here: (Array Int)'
rejects_owned '(do (P.y &(P.init 1 a)) 0)' 'unknown function: P.y'
rejects_owned '(eat [1 true])' 'expected Int, got Bool'
rejects_owned '(do [r] 0)' 'cannot store in an array: (Ref (Array Int))'
rejects_owned '(do &r 0)' 'cannot borrow a reference'
rejects_owned '@1' 'expected a reference, got Int'
rejects_owned '(let [b [1] x (let [r2 &b] r2)] (do (set! b [2]) (use x)))' 'still borrowed: b'
rejects_owned '(let [b [1] e (if c (Array.nth r 0) (Array.nth &b 0))] (do (set! b [2]) @e))' 'still borrowed: b'
rejects_owned '(let [p (P.init 1 a) xs (P.xs &p)] (do (set! p (P.init 1 [1])) (use xs)))' 'still borrowed: p'
rejects_owned '@(Array.nth &a (eat a))' 'still borrowed: a'
rejects_owned '(do (Array.aset! &a 0 (eat a)) 0)' 'still borrowed: a'
rejects_owned '(let [p (P.init 1 a)] (do (P.set-x! &p (let [q p] 1)) 0))' 'still borrowed: p'
rejects_owned '(do (Pointer.get (Array.unsafe-raw &[a]) 0) 0)' 'needs an owner, cannot be used here: (Array Int)'
rejects_owned '(do (Pointer.set! (Array.unsafe-raw &[a]) 0 [1]) 0)' 'needs an owner, cannot be used here: (Array Int)'
rejects_owned '(do (set! a [1]) 0)' 'cannot set!: a'

# The variants of a sum overlap, so replacing one is no better than moving it
# while a reference points inside, even when it owns nothing.
plain='(deftype Q (I [Int]) (T [(Ptr Byte)])) (deftype W [n Int q Q]) (deftype E Lo Hi)
'
rejects_plain() {
    rejects "$heap$plain(defn f [] $1)" "3: $2"
}
accepts_plain() {
    accepts "$heap$plain(defn f [] $1)"
}
rejects_plain '(let [s (Q.T "x")] (match-ref &s (Q.T p) (do (set! s (Q.I 1)) @p) _ "y"))' 'still borrowed: s'
rejects_plain '(let [w (W.init 1 (Q.T "x")) q (W.q &w)] (do (set! w (W.init 1 (Q.I 1))) @q))' 'still borrowed: w'
rejects_plain '(let [w (W.init 1 (Q.T "x"))] (W.set-q! &w (Q.I 1)))' 'cannot be replaced in place: Q'
rejects_plain '(let [xs [(Q.T "x")]] (Array.aset! &xs 0 (Q.I 1)))' 'cannot be replaced in place: Q'
rejects_plain '(let [xs [(W.init 1 (Q.I 1))]] (Array.aset! &xs 0 (W.init 1 (Q.I 1))))' 'cannot be replaced in place: W'
accepts_plain '(let [s (Q.T "x")] (do (match-ref &s (Q.T p) @p _ "y") (set! s (Q.I 1)) s))'
accepts_plain '(let [w (W.init 1 (Q.I 1)) q (W.q &w)] (do (W.set-n! &w 2) @q))'
accepts_plain '(let [es [(E.Lo)] e (Array.nth &es 0)] (do (Array.aset! &es 0 (E.Hi)) @e))'
accepts_plain '(let [x 1 r &x] (do (set! x 2) @r))'

rejects "(register f (Fn [] Int) \"\")" '1: bad register'
rejects "$(head -c 3000 /dev/zero | tr '\0' '(')" '1: nested too deeply'
rejects "$(head -c 3000 /dev/zero | tr '\0' '&')" '1: nested too deeply'

# Closures. As above, a : (Array Int) is owned, r is a reference and n an Int.
rejects_closure() {
    rejects "$heap(sig use (Fn [(Ref (Array Int))] Int)) (defn use [r] 0)
(sig eat (Fn [(Array Int)] Int)) (defn eat [a] 0)
(sig call (Fn [(Fn [] Int)] Int)) (defn call [g] (g))
(sig once (Fn [(Fn [Int] Int)] Int)) (defn once [g] (g 1))
(sig get (Fn [(Array Int)] (Fn [] (Ref Int)))) (defn get [a] (the (Fn [] (Ref Int)) (fn [] (Array.nth &a 0))))
(sig f (Fn [(Array Int) (Ref (Array Int)) Int Bool] Int)) (defn f [a r n c]
$1)" "8: $2"
}
id='(the (Fn [Int] Int) (fn [x] x))'
rejects_closure '(let [g (fn [x] x)] 0)' 'cannot infer type, use the'
rejects_closure '(the Int (fn [x] x))' 'expected Int, got (Fn [_] _)'
rejects_closure '(call (fn [x] x))' 'expected (Fn [] Int), got (Fn [_] _)'
rejects_closure '(call (fn x 1))' 'bad parameters'
rejects_closure '(call (fn [] 1 2))' 'wrong number of arguments: fn'
rejects_closure '(once (fn [1] 2))' 'expected a name'
rejects_closure '(call (fn [] true))' 'expected (Fn [] Int), got (Fn [] Bool)'
rejects_closure '(call (fn [] nope))' 'unbound symbol: nope'
rejects_closure '(call once)' 'expected (Fn [] Int), got (Fn [(Fn [Int] Int)] Int)'
rejects_closure '(do (= call call) 0)' 'cannot compare (Fn [(Fn [] Int)] Int)'
rejects_closure '(call (fn [] (eat a)))' 'cannot move out of a closure: a'
rejects_closure '(call (fn [] (call (fn [] (use &a)))))' 'cannot move out of a closure: a'
rejects_closure '(call (fn [] (do (set! n 1) n)))' 'cannot set!: n'
rejects_closure '(call (fn [] (use r)))' 'cannot capture a reference: r'
rejects_closure '(let [e (Array.nth &a 0)] (call (fn [] @e)))' 'cannot capture a reference: e'
rejects_closure '(let [e (Array.nth &a 0)] (+ (call (fn [] (use &a))) @e))' 'still borrowed: a'
rejects_closure '(+ (call (fn [] (use &a))) (use &a))' 'used after move: a'
rejects_closure '(+ (eat a) (call (fn [] (use &a))))' 'used after move: a'
rejects_closure '(do (if c (call (fn [] (use &a))) 0) (use &a))' 'used after move: a'
rejects_closure '(do (while c (call (fn [] (use &a)))) 0)' 'moved in a loop: a'
rejects_closure "(let [g $id] (g (once g)))" 'still borrowed: g'
rejects_closure "(let [g $id] (g (do (set! g $id) 1)))" 'still borrowed: g'
rejects_closure "(let [g $id] (+ (once g) (g 1)))" 'used after move: g'
rejects_closure "(let [g $id] (g))" 'wrong number of arguments: g'
rejects_closure "($id)" 'wrong number of arguments'
rejects_closure "(let [g $id] (g true))" 'expected Int, got Bool'
rejects_closure "(let [g $id] (do (Array.aset! &[g] 0 $id) 0))" 'needs an owner, cannot be used here: (Fn [Int] Int)'
rejects_closure '(let [g (get a) e (g)] (do (set! g (get [1])) @e))' 'still borrowed: g'
rejects_closure '(let [g (get a) e (g)] (+ (eat [(once (fn [x] @((get [x])))) 2]) (+ (call (fn [] @(g))) @e)))' 'still borrowed: g'
rejects_closure '@(let [g (get a)] (g))' 'reference outlives the value it borrows'
rejects_closure '(call (fn [] @((the (Fn [(Array Int)] (Ref Int)) (fn [x] (Array.nth &x 0))) [1])))' 'reference outlives the value it borrows'
rejects_closure '(let [use 1] (use r))' 'expected a function, got Int'
rejects_closure '(let [if (the (Fn [Bool Int Int] Int) (fn [x y z] 7))] (if c 1 true))' 'expected Int, got Bool'
rejects '(sig f (Fn [Int] (Fn [] Int)))
(defn f [n] (the (Fn [] Int)
  (fn [] n)))' '3: capturing needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)'
rejects '(def x (static (Fn [] Int) 4))' '1: needs an owner, cannot be used here: (Fn [] Int)'

rejects '(deftype T [x T])' '1: type must be defined earlier, or used through Array: T'
rejects '(deftype T [x (Ref Int)])' '1: bad type'
rejects '(deftype T [x Int x Int])' '1: already defined: x'
rejects '(deftype T A A)' '1: already defined: A'
rejects '(deftype T A) (deftype T B)' '1: already defined: T'
rejects '(deftype Int A)' '1: already defined: Int'
rejects '(deftype T [x])' '1: bad deftype'
rejects '(deftype T (A Int))' '1: bad deftype'
rejects '(deftype Ref A)' '1: already defined: Ref'
# Generic data types.
rejects '(deftype (T) [x Int])' '1: bad deftype'
rejects '(deftype (T Int) [x Int])' '1: bad deftype'
rejects '(deftype (T 1) [x Int])' '1: expected a name'
rejects '(deftype (T a a) [x a])' '1: already defined: a'
rejects '(deftype (T a) [x b])' '1: bad type'
rejects '(deftype T [x a])' '1: bad type'
rejects '(deftype (T a) [x (Ref a)])' '1: bad type'
# What a type holds directly comes first, also what it holds as a type argument.
rejects '(deftype (T a) [x a y (T a)])' '1: type must be defined earlier, or used through Array: T'
rejects '(deftype T [x (Box Int)]) (deftype (Box a) [x a])' '1: type must be defined earlier, or used through Array: Box'
rejects '(deftype (Box a) [x a]) (deftype T [x (Box T)])' '1: type must be defined earlier, or used through Array: T'
rejects '(deftype (Box a) [x a]) (deftype (Two a b) [x Int y (Box b)]) (deftype T [x (Two Int T)])' '1: type must be defined earlier, or used through Array: T'
accepts '(deftype (Far a) [x (Ptr a)]) (deftype (Two a b) [x a y (Far b)]) (deftype T [x (Two Int T)])'
rejects '(deftype (T a) [x a y (Ptr (T (Ptr a)))])
(sig f (Fn [(T Int)] Int)) (defn f [t] 0)' '2: endless instances, polymorphic recursion: T'
accepts '(deftype (T a) [x a y (Ptr (T Int))])
(sig f (Fn [(T (Ptr Int))] Int)) (defn f [t] 0)'
maybe='(deftype (Maybe a) Nothing (Just [a])) (deftype (Also a) Nothing (Just [a])) (deftype (Box a) [x a]) (deftype P [x Int])
'
for type in Maybe '(Maybe)' '(Maybe Int Int)'; do
    rejects "$maybe(sig f (Fn [$type] Int)) (defn f [m] 0)" '2: wrong number of type arguments: Maybe'
    rejects "$maybe(defn f [m] (the $type m))" '2: wrong number of type arguments: Maybe'
done
# Deep types take no longer than long ones.
deep=Int
for i in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32; do
    deep="(Fn [(Box $deep)] Int)"
done
accepts "$maybe(sig f (Fn [$deep] Int)) (defn f [g] 0)"
rejects "$maybe(sig f (Fn [(P Int)] Int)) (defn f [p] 0)" '2: wrong number of type arguments: P'
rejects "$maybe(sig f (Fn [(P)] Int)) (defn f [p] 0)" '2: wrong number of type arguments: P'
rejects "$maybe(sig f (Fn [(Maybe Unit)] Int)) (defn f [m] 0)" '2: bad type'
rejects "$maybe(sig f (Fn [(Maybe (Ref a))] Int)) (defn f [m] 0)" '2: bad type'
rejects "$maybe(sig f (Fn [(Maybe (Ref Int))] Int)) (defn f [m] 0)" '2: bad type'
rejects '(sig f (Fn [(Array (Ref Int))] Int)) (defn f [m] 0)' '1: bad type'
rejects "$maybe(defn main [] (let [y 1] (match (Maybe.Just &y) _ 0)))" '2: bad type: (Maybe (Ref Int))'
rejects "$maybe(defn main [] (match (Maybe.Just ()) _ 0))" '2: bad type: (Maybe Unit)'
rejects "$maybe(defn main [] (match (Maybe.Nothing) _ 0))" '2: cannot infer type, use the'
accepts "$maybe(defn main [] (match (the (Maybe Int) (Maybe.Nothing)) _ 0))"
rejects "$maybe(sig f (Fn [(Maybe Int)] Int)) (defn f [m] 0)
(defn main [] (f (Maybe.Just \\a)))" '3: expected (Maybe Int), got (Maybe Byte)'
rejects "$maybe(sig f (Fn [(Maybe a)] (Also a)))
(defn f [m] m)" '3: expected (Also a), got (Maybe a)'
rejects "$maybe(sig f (Fn [(Maybe a)] (Maybe b)))
(defn f [m] m)" '3: expected (Maybe b), got (Maybe a)'
rejects "$maybe(defn f [m] (match m (Maybe.Just x) x (Also.Just y) y))" '2: not a pattern for (Maybe _)'
rejects "$maybe(defn f [m] (match m (Maybe.Just x) x))" '2: match does not cover: Nothing'
rejects "$maybe(defn f [b] (Box.y b))" '2: unknown function: Box.y'
rejects "$maybe(defn main [] (Box.set-x (Box.init 1) true))" '2: expected Int, got Bool'
rejects "$maybe(defn f [x] (f (Box.init x)))" '2: expected _, got (Box _)'
# Whether an instance is managed depends on its type arguments.
rejects "$heap$maybe(defn eat [m] 0) (defn twice [m] (+ (eat m) (eat m)))
(defn main [] (+ (twice (Maybe.Just 1)) (twice (Maybe.Just [1]))))" '3: used after move: m, in twice (Fn [(Maybe (Array Int))] Int) from line 4'
rejects "$heap$maybe(def x (static (Box (Array Int)) 4))" '3: needs an owner, cannot be used here: (Box (Array Int))'
accepts "$heap$maybe(def x (static (Box (Ptr Int)) 4))"
rejects "$maybe(sig f (Fn [(Ref (Box (Maybe Int)))] Unit))
(defn f [b] (Box.set-x! b (Maybe.Nothing)))" '3: cannot be replaced in place: (Maybe Int)'
rejects '(def x (static (Array Int) 4))' '1: needs an owner, cannot be used here: (Array Int)'
rejects '(sig f (Fn [] (Ref Int))) (defn f [] &1)' '1: reference outlives the value it borrows'
rejects '(sig f (Fn [(Array Int)] Int))
(defn f [x] 1)' '1: Array needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)'

# Inference. Without a sig there is no gen to report first, so inference does.
rejects '(defn f [x] (+ x true))' '1: expected Int, got Bool'
rejects '(defn f [x] (if x 1 \a))' '1: expected Int, got Byte'
rejects '(defn f [] nope)' '1: unbound symbol: nope'
rejects '(defn f [] (nope 1))' '1: unknown function: nope'
rejects '(defn f [x] (f [x]))' '1: expected _, got (Array _)'
rejects '(defn f [x] (x x))' '1: expected _, got (Fn [_] _)'
rejects '(defn f [p] (= "a" p))' '1: cannot compare (Ptr Byte)'
rejects '(defn f [x] &&x)' '1: cannot borrow a reference'
rejects '(defn f [x] (the Nope x))' '1: bad type'
rejects '(defn g [] (f 1))
(defn f [x] (+ x true))' '2: expected Int, got Bool'
rejects '(defn a [n] (if (= n 0) 0 (b n)))
(defn b [n] (a [n]))' '2: expected Int, got (Array _)'
rejects '(defn id [x] x)
(defn main [] (id))' '2: wrong number of arguments: id'
rejects '(defn id [x] x)
(defn main [] (do (id ()) 0))' '2: bad type: (Fn [Unit] Unit)'
rejects '(defn addr [x] &x)
(defn main [] (let [y 1] @@(addr &y)))' '2: bad type: (Fn [(Ref Int)] (Ref (Ref Int)))'
rejects '(defn main [x] 0)' '1: cannot infer type, use the'
rejects '(defn f [] (f))
(defn main [] (do (f) 0))' '2: cannot infer type, use the'
rejects "$heap(defn main [] (let [xs []] 0))" '2: cannot infer type, use the'
rejects "$heap(defn f [n] (if (= n 0) 0 (g n [])))
(defn g [n xs] (f (- n 1)))" '2: cannot infer type, use the'
rejects "$heap(defn main [] (let [xs [] y 1] (Array.length &(Array.push-back xs &y))))" '2: bad type: (Array (Ref Int))'
rejects "$heap(sig wrap (Fn [a] (Array a)))
(defn wrap [x] [x])
(defn main [] (let [y 1] (Array.length &(wrap &y))))" '4: bad type: (Fn [(Ref Int)] (Array (Ref Int)))'
rejects '(deftype M N (J [Int]))
(defn f [m] (match m (M.J x) x))' '2: match does not cover: N'
rejects '(deftype P [x Int])
(defn f [p] (P.y p))' '2: unknown function: P.y'
# A sig is checked, not widened or narrowed.
rejects '(sig id (Fn [a] a))
(defn id [x] (+ x 1))' '2: expected Int, got a'
rejects '(sig f (Fn [a] b))
(defn f [x] x)' '2: expected b, got a'
rejects '(sig f (Fn [a] (Array (Ref a))))' '1: bad type'
rejects '(register f (Fn [a] Int))' '1: bad type'
rejects '(sig f (Fn [a] a))
(defn main [] (f 1))' '1: sig without defn: f'
rejects '(sig main (Fn [a] Int)) (defn main [x] 0)' '1: cannot infer type, use the'
# What a generic function may do with its arguments depends on the instance.
rejects "$heap(defn same [a b] (= a b))
(defn main [] (if (same 1 2) 1
  (if (same [1] [2]) 2 3)))" '2: cannot compare (Array Int), in same (Fn [(Array Int) (Array Int)] Bool) from line 4'
rejects "$heap(defn eat [xs] 0)
(defn twice [xs] (+ (eat xs) (eat xs)))
(defn main [] (+ (twice 1) (twice [1])))" '3: used after move: xs, in twice (Fn [(Array Int)] Int) from line 4'
rejects "$heap(defn first [xs] (Array.nth xs 0))
(defn eat [xs] 0)
(defn main [] (let [xs [1 2] r (first &xs)] (+ (eat xs) @r)))" '4: still borrowed: xs'
rejects '(deftype M N (J [Int]))
(defn g [m] (match m _ 0))
(defn main [] (g 1))' '2: cannot match Int, in g (Fn [Int] Int) from line 3'
rejects "$heap(sig f (Fn [a Int] Int))
(defn f [x n] (if (= n 0) 0 (f [x] (- n 1))))
(defn main [] (f 1 3))" '3: endless instances, polymorphic recursion: f'
# alloc and dealloc are inferred, but have to come out concrete.
rejects '(def heap (static Byte 64)) (defn alloc [n] (Pointer.add heap n)) (defn dealloc [p] ())
(defn main [] (Array.length &[1]))' '2: Array needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)'
# fn: typed here, generated elsewhere.
rejects '(defn f [x] (fn [y] (+ y true)))' '1: expected Int, got Bool'
rejects '(defn f [] (fn x 1))' '1: bad parameters'
rejects '(defn g [] (the (Fn [Int] Byte) (f 1)))
(defn f [x] (fn [y] (+ y x)))' '1: expected (Fn [Int] Byte), got (Fn [Int] Int)'
rejects '(defn apply [f x] (f x))
(defn g [h] (+ (apply h 1) (apply h \a)))' '2: expected Int, got Byte'
rejects '(defn apply [f x] (f x))
(defn g [] (apply (fn [a b] a) 1))' '2: expected (Fn [_] _), got (Fn [_ _] _)'
rejects '(defn f [g] (+ (g 1) (g 1 2)))' '1: wrong number of arguments: g'
rejects '(defn f [x] (let [g 1] (g x)))' '1: cannot call this'
# Linker names: one C function may have two names, with one type.
rejects '(register a (Fn [] Int) "f") (register b (Fn [Int] Int) "f")' '1: registered with another type than: a'
rejects '(register a (Fn [] Int) "f")
(register f (Fn [Int] Int))' '2: registered with another type than: a'
rejects '(register f (Fn [] Int) "main")' '1: linker name is reserved: main'
rejects '(register f (Fn [] Int) ".alloc")' '1: linker name is reserved: .alloc'
rejects '(register slarp.f (Fn [] Int))' '1: linker name is reserved: slarp.f'

# Types and call chains far larger than the source.
dup='(sig dup (Fn [(Ref a)] (Fn [a a] Int))) (defn dup [x] (fn [p q] 1))'
chain() { i=0; while [ $i -lt $1 ]; do printf 'x%d (dup &x%d) ' $((i + 1)) $i; i=$((i + 1)); done; }
accepts "$dup (defn main [] (let [x0 1 $(chain 15)] 0))"
rejects "$dup (defn main [] (let [x0 1 $(chain 40)] 0))" '1: type too large'
rejects "$dup (defn f [x0] (let [$(chain 40)] 0))" '1: type too large'
deep=$(printf '%900s' '' | sed 's/ /(+ 1 /g')
rejects "$(i=0; while [ $i -lt 40 ]; do printf '(defn f%d [x] %s(f%d x)%s)' $i "$deep" $((i + 1)) "$(printf '%900s' '' | tr ' ' ')')"; i=$((i + 1)); done)
(defn f40 [x] x)" '1: calls nest too deeply to infer, add a sig'

# main is called by the system, whatever inference makes of it.
main_type='main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got'
rejects '(defn main [] ())' "1: $main_type (Fn [] Unit)"
rejects '(defn main [f] (f 1))' '1: cannot infer type, use the'
rejects '(defn main [f] (+ 1 (f 1)))' "1: $main_type (Fn [(Fn [Int] Int)] Int)"
rejects '(defn main [n b] (if b n 1))' "1: $main_type (Fn [Int Bool] Int)"
rejects '(sig main (Fn [Int (Ptr (Ptr Byte)) Int] Int)) (defn main [n v x] n)' "1: $main_type (Fn [Int (Ptr (Ptr Byte)) Int] Int)"

# Include. An error in an included file names it; these run in the repository
# root without the driver, so that is where names are looked up.
rejects_in() { # source, file:line: message
    [ "$part" = programs ] && return
    actual=$(printf '%s' "$1" | $compiler 2>&1; echo "exit $?")
    check "$1" "slarp: $2
exit 1" "$actual"
}
rejects '(def x 1)
(include "nope.slarp")' '2: include not found: nope.slarp'
rejects '(include "/nope/nope.slarp")' '1: include not found: /nope/nope.slarp'
rejects '(include "tests")' '1: cannot read: tests'
rejects '(include)' '1: bad include'
rejects '(include one.slarp)' '1: bad include'
rejects '(include "")' '1: bad include'
rejects '(include "a" "b")' '1: bad include'
rejects '(sig f (Fn [] Int)) (defn f [] (include "tests/include/one.slarp"))' '1: unknown function: include'
rejects '(include "tests/include/one.slarp")
(def one 2)' '2: already defined: one'
# The same file again, also with ./ or ../ in front, is not read again.
rejects '(include "tests/include/one.slarp") (include "tests/include/one.slarp")
(include "./tests/include/one.slarp") (def x nope)' '2: def needs a literal or (static T n)'
rejects "(include \"$PWD/tests/include/one.slarp\") (include \"$PWD/tests/include/one.slarp\")
(def one 2)" '2: already defined: one'
# Paths are compared as written: with .. further on, it is another file.
rejects_in '(include "tests/include/one.slarp")
(include "tests/include/../include/one.slarp")' 'tests/include/../include/one.slarp:line 1: already defined: one'
rejects_in '(include "tests/include/bad.slarp")' 'tests/include/bad.slarp:line 3: unbound symbol: nope'
rejects_in '(def x 1)
(include "tests/include/bad-outer.slarp")' 'tests/include/bad.slarp:line 3: unbound symbol: nope'
rejects_in '(include "tests/include/missing.slarp")' 'tests/include/missing.slarp:line 2: include not found: nope.slarp'
rejects_in '(include "tests/include/unclosed.slarp")' 'tests/include/unclosed.slarp:line 3: unclosed bracket'
rejects_in '(include "tests/include/lonely.slarp")' 'tests/include/lonely.slarp:line 2: sig without defn: lonely'
rejects_in '(include "tests/include/lonely.slarp") (defn lonely [xs] 1)' 'tests/include/lonely.slarp:line 2: Array needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)'
# What the driver exports: the program's own path, and a directory to fall back on.
actual=$(printf '%s' '(include "include/bad.slarp")' | SLARP_FILE=tests/x.slarp $compiler 2>&1; echo "exit $?")
check 'SLARP_FILE' 'slarp: tests/include/bad.slarp:line 3: unbound symbol: nope
exit 1' "$actual"
actual=$(printf '%s' '(include "x.slarp") (include "../tests/x.slarp") (def x nope)' |
    SLARP_FILE=tests/x.slarp $compiler 2>&1; echo "exit $?")
check 'SLARP_FILE itself' 'slarp: line 1: def needs a literal or (static T n)
exit 1' "$actual"
actual=$(printf '%s' '(include "bad.slarp")' | SLARP_STD=tests/include $compiler 2>&1; echo "exit $?")
check 'SLARP_STD' 'slarp: tests/include/bad.slarp:line 3: unbound symbol: nope
exit 1' "$actual"

# Compile DIR/NAME.slarp, run it with the remaining arguments and the stdin of
# the caller, and compare stdout, stderr and exit code with DIR/NAME.out.
program() {
    [ "$part" = errors ] && return
    dir=$1 name=$2
    shift 2
    rm -f "build/$dir-$name"
    SLARPC=$compiler ./slarp "$dir/$name.slarp" -o "build/$dir-$name" < /dev/null
    check "$dir/$name" "$(cat "$dir/$name.out")" "$("build/$dir-$name" "$@" 2>&1; echo "exit $?")"
}
for name in std linkage include together loud; do
    (program tests $name < /dev/null; exit $failed) & pids="$pids $!"
done
(program examples fizzbuzz < /dev/null; exit $failed) & pids="$pids $!"
(program examples primes 60 < /dev/null; exit $failed) & pids="$pids $!"
# More than one buffer full.
(yes 'the quick brown fox' | head -n 20000 | { program examples wc; exit $failed; }) & pids="$pids $!"
(echo 'from stdin' | { program examples cat tests/include/one.slarp - examples/nope; exit $failed; }) & pids="$pids $!"
(printf 'the quick brown fox is on a slippery carp\n' | { program examples words; exit $failed; }) & pids="$pids $!"
[ "$part" = errors ] || count=$((count + 10))

for pid in $pids; do
    wait "$pid" || failed=1
done
[ $failed = 0 ] && echo "ok: $count checks ($compiler)"
exit $failed
