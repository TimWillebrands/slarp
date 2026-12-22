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
for name in basics ownership sums closures functions infer; do
    (runs $name; exit $failed) & pids="$pids $!"
done
heap='(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
'
main='(sig main (Fn [] Int)) (defn main [] '
(traps bounds-high "$heap$main @(Array.nth &[1 2] 2))"; exit $failed) & pids="$pids $!"
(traps bounds-low "$heap$main @(Array.nth &[1 2] -1))"; exit $failed) & pids="$pids $!"
(traps bounds-moved "$heap(sig e (Fn [(Array Int)] Int)) (defn e [x] 0)
$main (let [x [1]] (do (set! x (the (Array Int) [])) @(Array.nth &x 0))))"; exit $failed) & pids="$pids $!"
[ "$part" = errors ] || count=9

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

# Modules. A name means what it does where it was written: in its own module,
# in one around that, at the top level, or in a module in use.
mod='(defmodule M (private a T) (def a 1) (deftype T [x Int]) (defn make [] (T.init a))
  (defn first [t] @(T.x t)) (defmodule In (defn get [] a)) (defmacro peek [] `a))
'
accepts "$mod(defn main [] (+ (M.In.get) (+ (M.peek) (M.first &(M.make)))))"
rejects "$mod(defn main [] M.a)" '3: private: M.a'
rejects "$mod(use M) (defn main [] a)" '3: private: M.a'
rejects "$mod(defn main [] (set! M.a 2))" '3: private: M.a'
rejects "$mod(defn main [] @(M.T.x &(M.make)))" '3: private: M.T'
rejects "$mod(defn main [] (M.first &(M.T.init 1)))" '3: private: M.T'
rejects "$mod(sig f (Fn [M.T] Int))" '3: private: M.T'
rejects "$mod(defmodule Mx (defn get [] M.a))" '3: private: M.a'
accepts "$mod(defmodule M (defn again [] a))"
accepts "$mod(defmodule M.Deep (defn get [] M.a))"
rejects '(private x) (def x 1)' '1: private outside a module'
# A local is not the private name that a module in use has. Nor is a type, or
# the word that begins a top-level form.
accepts '(defmodule M (private f) (defn f [x] x)) (use M) (defn app [f] (f 4))'
rejects '(defmodule M (private f) (defn f [x] x)) (use M)
(defn app [] (f 4))' '2: private: M.f'
accepts '(defmodule M (private Fn) (defn Fn [] 1)) (use M) (sig f (Fn [] Int)) (defn f [] 0)'
rejects '(defmodule M (private Fn) (defn Fn [] 1)) (use M)
(defn f [] (Fn))' '2: private: M.Fn'
accepts '(defmodule M (private use) (defn use [] 1)) (use M) (defn main [] 0)'
rejects '(defmodule M (private frob) (defn frob [] 1)) (use M)
(frob)' '2: unknown top-level form: frob'
rejects '(defmodule A (defn frob [] 1)) (defmodule B (defn frob [] 1)) (use A B)
(frob)' '2: unknown top-level form: frob'
accepts '(defmodule A (defn def [] 1)) (defmodule B (defn def [] 1)) (use A B) (def x 1)'
rejects '(defmodule M (private m) (defmacro m [] 1)) (use M)
(defn f [] (m))' '2: private: M.m'
# Private is for the module that says so, whatever is in the name.
accepts '(defmodule M (private In.a) (defmodule In (def a 1)) (defn f [] In.a))'
rejects '(defmodule M (private In.a) (defmodule In (def a 1)) (defn f [] In.a))
(defn main [] M.In.a)' '2: private: M.In.a'
# And it counts from the start, also inside a do.
rejects '(M.m)
(defmodule M (do (private m)) (defmacro m [] `(def x 1)))' '1: private: M.m'
accepts '(defmodule M (do (private m)) (defmacro m [] `(def x 1)) (m))'
rejects '(defmodule M (private nope) (def x 1))' '1: unbound symbol: M.nope'
accepts '(defmodule M (private x) (def x 1))'
rejects '(defmodule M (private))' '1: bad top-level form'
rejects '(defmodule M (private 1))' '1: expected a name'
two='(defmodule A (defn f [] 1) (defn g [] 1)) (defmodule B (defn f [] 2))
'
rejects "$two(use A B) (defn main [] (f))" '2: ambiguous, in more than one used module: f'
accepts "$two(use A B) (defn main [] (+ (A.f) (+ (B.f) (g))))"
accepts "$two(use A) (defmodule C (use B) (defn h [] (f)))" # the nearest use decides
accepts "$two(use A B) (defn f [] true) (defn main [] (if (f) 1 2))" # as does the top level
accepts "$two(use A B) (defn h [f] (f))" # and a local
accepts '(defmodule A (defn Ref [] 1)) (defmodule B (defn Ref [] 1)) (use A B) (sig f (Fn [(Ref Int)] Int)) (defn f [x] @x)'
rejects '(defmodule A (defmacro m [] 1)) (defmodule B (defn m [] 2)) (use A B)
(defn f [] (m))' '2: ambiguous, in more than one used module: m'
rejects "$two(use A B) (defn main [] (if (f) 1 2))" '2: ambiguous, in more than one used module: f'
rejects "$two(use A) (defn main [] (if (f) 1 2))" '2: expected Bool, got Int'
rejects '(use Nope)
(defn main [] 0)' '1: unknown module: Nope'
rejects '(defmodule A (use A.B) (def x 1))' '1: unknown module: A.B'
accepts '(defmodule M) (use M) (defn main [] 0)'
# The name of a module is looked up as any name: from the inside out.
accepts '(defmodule A (defmodule B (defn f [] 3)) (use B) (defn g [] (f)))'
accepts '(defmodule B (defn f [] true)) (defmodule A (defmodule B (defn f [] 3)) (use B) (defn g [] (+ 1 (f))))'
rejects '(defmodule B (defn f [] true)) (defmodule A (defmodule B (defn f [] 3))) (use B)
(defn g [] (+ 1 (f)))' '2: expected Int, got Bool'
accepts '(deftype P [x Int]) (use P Array Pointer Int Byte) (defn f [] @(x &(init 1)))'
rejects '(use)' '1: bad top-level form'
rejects '(use "A")' '1: expected a name'
rejects '(defmodule)' '1: bad top-level form'
rejects '(defmodule "M" (def x 1))' '1: bad top-level form'
# A use is for the module or the file it is in.
rejects "$two(defmodule C (use A) (defn h [] (g)))
(defn main [] (g))" '3: unknown function: g'
accepts "$two(defmodule C (use A) (defn h [] (g)))
(defn main [] (C.h))"
rejects '(include "std/std.slarp") (include "tests/modules/shapes.slarp")
(def x (static Shape 1))' '2: bad type'
accepts '(include "std/std.slarp") (include "tests/modules/shapes.slarp")
(def x (static Shapes.Shape 1))'
# Inside its module a name needs no prefix, and a local still wins.
rejects '(defmodule M (def x true) (defn f [] (let [y x] (+ y 1))))' '1: expected Int, got Bool'
accepts '(defmodule M (def x true) (defn f [x] (let [y x] (+ y 1))))'
accepts '(defmodule M (def x true) (defn f [] (let [x 1] (+ x 1))))'
accepts '(defmodule M (def x true) (defn f [] ((fn [x] (+ x 1)) 1)))'
# A type variable is not a name of the module, and only what a type has is in it.
accepts '(defmodule M (def a 1) (sig id (Fn [a] a)) (defn id [x] x) (defn f [] (id true)))'
accepts '(deftype P [x Int]) (defn top [] 1) (defmodule P (defn f [p] (+ (top) @(x p))))'
rejects '(defmodule M (def x true) (defn f [] (+ (let [x 1] x) x)))' '1: expected Int, got Bool'
rejects '(defmodule M (deftype T [x Int]) (defn f [] (T.y 1)))' '1: unknown function: T.y'
rejects '(defmodule M (def x 1)) (defn main [] x)' '1: unbound symbol: x'
rejects '(defmodule M (def x 1) (def x 2))' '1: already defined: M.x'
rejects '(defmodule M (def x 1)) (def M.x 2)' '1: already defined: M.x'
rejects '(defmodule M (include "tests/include/one.slarp"))' '1: unknown top-level form: include'
rejects '(defmodule M (defn f [] 1))
(defn main [] (M.g))' '2: unknown function: M.g'
# A use that a macro wrote means the module that the macro sees.
used='(defmodule Lib (defmodule Helper (defn f [] 1))
  (defmacro mk [n] `(defmodule %n (use Helper) (defn g [] (+ 1 (f))))))
(defmodule Helper (defn f [] true))
'
accepts "$used(Lib.mk N)"
rejects "$used(defmodule N (use Helper) (defn g [] (+ 1 (f))))" '4: expected Int, got Bool'
# A built-in type keeps its name, as a built-in form does.
rejects "(defmodule M (defmacro Ptr [x] 'Int)) (use M)
(register malloc (Fn [Int] (Ptr Byte)))
(defn main [] (+ (malloc 8) 0))" '3: expected Int, got (Ptr Byte)'
accepts '(defmodule M (private Ref) (defmacro Ref [x] 1)) (use M) (sig f (Fn [(Ref Int)] Int)) (defn f [x] @x)'
accepts "(defmacro Num [] 'Int) (defn f [Num] (the (Num) Num))"
accepts '(defmodule M (deftype Int [x Bool]) (sig f (Fn [] Int)) (defn f [] 0)) (use M) (sig g (Fn [] Int)) (defn g [] 0)'
rejects '(defmodule M (deftype Int [x Bool]) (sig f (Fn [] M.Int)) (defn f [] 0))' '1: expected M.Int, got Int'
# A local with a dot in its name is still a local, and not what x means.
accepts '(defmodule M (def x true) (defn f [M.x] (if x M.x 0)) (defn g [] (f 1)))'
rejects '(defmodule M (def x true) (defn f [M.x] (+ x M.x)))' '1: expected Int, got Bool'
# Only main itself is main.
accepts '(defmodule M (defn main [] true))'
rejects '(defmodule M (register f (Fn [] Int) "main"))' '1: linker name is reserved: main'

# Macros.
rejects '(defmacro m [a b] a)
(defn main [] (m 1))' '2: wrong number of arguments: m'
rejects '(defmacro m [a b] a)
(defn main [] (m 1 2 3))' '2: wrong number of arguments: m'
rejects '(defmacro m [a :rest more] a)
(defn main [] (m))' '2: wrong number of arguments: m'
accepts '(defmacro m [a :rest more] a)
(defn main [] (+ (m 1) (m 1 2 3)))'
rejects '(defndynamic f [a] a) (defmacro m [] (f 1 2))
(defn main [] (m))' '1: wrong number of arguments: f, in macro m from line 2'
rejects '(defmacro m [x] (car x))
(defn main []
  (m 1))' '1: bad argument in macro: car, in macro m from line 3'
accepts '(defmacro m [x] (car x))
(defn main [] (m (1)))'
rejects '(defmacro m [x] (car x))
(defn main [] (m ()))' '1: bad argument in macro: car, in macro m from line 2'
rejects '(defmacro m [x] (cdr x)) (defn main [] (m []))' '1: bad argument in macro: cdr, in macro m from line 1'
rejects '(defmacro m [x] (nth x 2)) (defn main [] (m [1 2]))' '1: bad argument in macro: nth, in macro m from line 1'
rejects '(defmacro m [x] (nth x -1)) (defn main [] (m [1 2]))' '1: bad argument in macro: nth, in macro m from line 1'
rejects '(defmacro m [x] (+ x 1)) (defn main [] (m y))' '1: bad argument in macro: +, in macro m from line 1'
rejects '(defmacro m [x] (/ 1 x)) (defn main [] (m 0))' '1: bad argument in macro: /, in macro m from line 1'
rejects '(defmacro m [x] (mod 1 x)) (defn main [] (m 0))' '1: bad argument in macro: mod, in macro m from line 1'
rejects '(defmacro m [x] (if x 1 2)) (defn main [] (m 0))' '1: bad argument in macro: if, in macro m from line 1'
rejects '(defmacro m [x] (not x)) (defn main [] (m 0))' '1: bad argument in macro: not, in macro m from line 1'
rejects '(defmacro m [x] `(+ %@x)) (defn main [] (m 0))' '1: bad argument in macro: unquote-splicing, in macro m from line 1'
rejects '(defmacro m [x] (Symbol.concat x [])) (defn main [] (m a))' '1: bad argument in macro: Symbol.concat, in macro m from line 1'
rejects '(defmacro m [x] (macro-error x)) (defn main [] (m a))' '1: bad argument in macro: macro-error, in macro m from line 1'
rejects '(defmacro m [x] (car x 1)) (defn main [] (m a))' '1: wrong number of arguments: car, in macro m from line 1'
rejects '(defmacro m [x] (cons x)) (defn main [] (m a))' '1: wrong number of arguments: cons, in macro m from line 1'
rejects '(defmacro m [x] (gensym x)) (defn main [] (m a))' '1: wrong number of arguments: gensym, in macro m from line 1'
rejects '(defmacro m [x] (Symbol.concat)) (defn main [] (m a))' '1: wrong number of arguments: Symbol.concat, in macro m from line 1'
rejects '(defmacro m [x] (if x 1)) (defn main [] (m a))' '1: wrong number of arguments: if, in macro m from line 1'
rejects '(defmacro m [x] (cond false 1 false 2)) (defn main [] (m a))' '1: cond needs a default, in macro m from line 1'
rejects '(defmacro m [x] (let [y] y)) (defn main [] (m a))' '1: bad let bindings, in macro m from line 1'
rejects '(defmacro m [x] (let [1 2] 3)) (defn main [] (m a))' '1: expected a name, in macro m from line 1'
rejects '(defmacro m [x] (1 2)) (defn main [] (m a))' '1: cannot call this, in macro m from line 1'
rejects '(defmacro m [] nope)
(defn main [] (m))' '1: unbound symbol: nope, in macro m from line 2'
rejects '(defmacro m [] (nope 1))
(defn main [] (m))' '1: unknown function: nope, in macro m from line 2'
# A macro body can make a call of a macro, not call one.
rejects '(defmacro one [] 1) (defmacro m [] (one))
(defn main [] (m))' '1: unknown function: one, in macro m from line 2'
accepts '(defmacro one [] 1) (defmacro m [] `(one))
(defn main [] (m))'
# A defndynamic sees its own parameters, not those of its caller.
rejects '(defndynamic f [] x) (defmacro m [x] (f))
(defn main [] (m 1))' '1: unbound symbol: x, in macro m from line 2'
rejects '(defndynamic f [] 1)
(defn main [] (f))' '2: unknown function: f'
rejects '(defmacro m [x] (if (int? x) x (macro-error "m wants a number")))
(defn main [] (+ (m 1)
  (m y)))' '3: m wants a number'
rejects '(defmacro m [] `(m))
(defn main [] (m))' '2: macro expands without end'
rejects '(defmacro m [] `(+ 1 (m)))
(defn main [] (m))' '2: nested too deeply'
rejects '(defmacro m [] `(do (m)))
(m)' '2: nested too deeply'
rejects '(defndynamic f [x] (f x)) (defmacro m [] (f 1))
(defn main [] (m))' '1: nested too deeply, in macro m from line 2'
# A macro cannot go deeper than a program can be written, in its templates or
# in what it builds, and it does not compare without end.
amps=$(i=0; while [ $i -lt 500 ]; do printf '&'; i=$((i + 1)); done)
rejects "(defndynamic f [] \`$amps%(f))
(defmacro m [] (f))
(defn main [] (m))" '1: nested too deeply, in macro m from line 3'
accepts '(defndynamic f [n] (if (= n 0) 1 `&&&&%(f (- n 1))))
(defmacro m [] (length [(f 9)]))
(defn main [] (m))'
deep='(defndynamic f [n x] (if (= n 0) [[[[[[[[[[[[[[[[[[[[[[[[x]]]]]]]]]]]]]]]]]]]]]]]] (f (- n 1) (f (- n 1) x))))
'
rejects "$deep(defmacro m [] (f 12 0))
(defn main [] (m))" '3: nested too deeply, in macro m from line 3'
rejects "$deep(defmacro m [] (length [(str (f 12 0))]))
(defn main [] (m))" '3: nested too deeply, in macro m from line 3'
rejects "$deep(defmacro m [] (if (= (f 12 0) (f 12 0)) 1 0))
(defn main [] (m))" '3: nested too deeply, in macro m from line 3'
accepts "$deep(defmacro m [] (if (= (f 3 0) (f 3 0)) (length [(str (f 3 0))]) (f 3 0)))
(defn main [] (m))"
accepts '(defndynamic f [n x] (if (= n 0) (= x x) (f (- n 1) (list x x))))
(defmacro m [] (if (f 64 0) 7 9))
(defn main [] (m))'
[ "$part" = programs ] || check 'comparing without end' 'slarp: input too large, a compiler table is full
exit 1' "$(printf '%s' '(defndynamic g [n x] (if (= n 0) x (g (- n 1) (list x x))))
(defmacro m [] (if (= (g 64 0) (g 64 0)) 7 9))
(defn main [] (m))' | $compiler 2>&1; echo "exit $?")"
# and, or and cond are as strict as they are in a program.
rejects '(defmacro m [] (and true 42))
(defn main [] (m))' '1: bad argument in macro: and, in macro m from line 2'
rejects '(defmacro m [] (or false 42))
(defn main [] (m))' '1: bad argument in macro: or, in macro m from line 2'
accepts '(defmacro m [] (if (and true (or false true)) 1 2)) (defn main [] (m))'
rejects '(defmacro m [] (cond true 42 false 0))
(defn main [] (m))' '1: cond needs a default, in macro m from line 2'
accepts '(defmacro m [] (cond false 42 true 5 0)) (defn main [] (m))'
# A number is one that can be written.
rejects '(defmacro m [] (+ 999999999999999999 1))
(defn main [] (m))' '1: bad argument in macro: +, in macro m from line 2'
rejects '(defmacro m [] (- -999999999999999999 1))
(defn main [] (m))' '1: bad argument in macro: -, in macro m from line 2'
rejects '(defmacro m [] (* 4294967296 4294967296))
(defn main [] (m))' '1: bad argument in macro: *, in macro m from line 2'
accepts '(defmacro m [] (+ (* 999999999 1000000000) (- 0 999999999999999999))) (defn main [] (m))'
# %@ is for inside a list.
rejects '(defmacro m [x] `%@x)
(defn main [] (m (1)))' '1: bad argument in macro: unquote-splicing, in macro m from line 2'
accepts '(defmacro m [x] `(+ %@x)) (defn main [] (m (1 2)))'
# The note names the macro, whatever its name. macro-error says its text as it reads.
rejects '(m)
(defmacro m [] (car 1))' '2: bad argument in macro: car, in macro m from line 1'
rejects '(defmacro m [] (macro-error "say \"hi\""))
(defn main [] (m))' '2: say "hi"'
# gensym and x# make names that the program does not have.
accepts '(defmacro m [] `(def %(gensym) 42))
(def #g1 3)
(m)'
accepts '(defmacro m [] `(do (def counter# 42) (defn get [] counter#))) (def counter#1 true)
(m) (defn main [] (+ 0 (get)))'
rejects '(defmacro m [] `(do (def counter# 42) (defn get [] counter#))) (def counter#1 true)
(m) (defn main [] (+ 0 counter#1))' '2: expected Int, got Bool'
rejects '(defmacro when [] 1)' '1: already defined: when'
rejects '(defmacro static [a b] 1)' '1: already defined: static'
rejects '(defndynamic append [a b] 9)' '1: already defined: append'
rejects '(defmodule M (defndynamic car [a] 9))' '1: already defined: M.car'
accepts '(defmacro append [a b] 9) (defn main [] (append 1 2))'
rejects '(defmacro defn [] 1)' '1: already defined: defn'
rejects '(defmacro Array.length [] 1)' '1: already defined: Array.length'
accepts '(defmodule M (defmacro when [] 1)) (defn main [] (M.when))'
rejects '(defmodule M (defmacro defn [a b c] 1))' '1: already defined: M.defn'
rejects '(defmacro M.use [] 1)' '1: already defined: M.use'
# A local hides a macro, as it hides a function.
accepts '(defmacro m [] true) (defn f [m] (+ (m) 1))'
rejects '(defmacro m [] true)
(defn f [] (+ (m) 1))' '2: expected Int, got Bool'
accepts '(defmacro one [] 1) (defmacro m [] `(one)) (defn f [one] (if one (m) 0))'
rejects '(defmacro m [] 1)
(defndynamic m [] 1)' '2: already defined: m'
rejects '(defmacro m [] 1)
(defn m [] 1)' '2: already defined: m'
rejects '(defn m [] 1)
(defmacro m [] 1)' '2: already defined: m'
rejects '(defmacro m x 1)' '1: bad parameters'
rejects '(defmacro m [1] 1)' '1: bad parameters'
rejects '(defmacro m [:rest] 1)' '1: bad parameters'
rejects '(defmacro m [:rest a b] 1)' '1: bad parameters'
rejects '(defmacro m [:rest :rest] 1)' '1: bad parameters'
rejects '(defmacro m [])' '1: wrong number of arguments: defmacro'
rejects '(defndynamic f [] 1 2)' '1: wrong number of arguments: defndynamic'
rejects '(defmacro 1 [] 1)' '1: expected a name'
# Quoting is for macros. Without a form after it, a quote character is a name.
rejects "(defn main [] 'x)" '1: unknown function: quote'
rejects '(defn main [] %x)' '1: unknown function: unquote'
rejects "(defn main [] (+ ' 1))" "1: unbound symbol: '"
# What a macro makes is checked like what is written, on the line of the call.
rejects '(defmacro m [x] `(+ %x true))
(defn main []
  (m 1))' '3: expected Int, got Bool'
rejects '(defmacro m [] (quote (nope)))
(defn main [] (m))' '2: unknown function: nope'
rejects '(defmacro m [] (list (quote do) "\q" 0))
(defn main [] (m))' '2: unknown string escape'
# Also as the value of a global, or the size of its room.
accepts '(defmacro m [] 42) (def x (m)) (def y (static Int (m))) (defmacro room [n] `(static Byte %n))
(def z (room 8)) (defn main [] x)'
rejects '(defmacro m [] (quote y))
(def x (m))' '2: def needs a literal or (static T n)'
rejects '(defmacro m [] 5)
(m)' '2: bad top-level form'
rejects '(defmacro m [] `(frob 1))
(m)' '2: unknown top-level form: frob'
rejects '(do (def x 1) (def x 2))' '1: already defined: x'
accepts '(do) (do (def x 1) (do (def y 2))) (defn main [] (+ x y))'
accepts '(do (defmacro a [] 1)) (defn main [] (a))'
# Each expansion has its own x#, and a macro's names are those of its module.
rejects '(defmacro m [x] `(let [v# %x] v))
(defn main [] (m 1))' '2: unbound symbol: v'
rejects '(defmacro m [x] `(let [v# 1] %x))
(defn f [] (+ 1 (let [v# true] (m v#))))' '2: expected Int, got Bool'
accepts '(defmodule M (def k 1) (defmacro m [] `k)) (def k true) (defn main [] (M.m))'
rejects '(defmodule M (def k 1) (defmacro m [x] `(+ k %x))) (def k true)
(defn main [] (M.m k))' '2: expected Int, got Bool'
accepts '(defmodule M (defmacro m [x] (quote k))) (defmodule M (def k 1)) (def k true) (defn main [] (M.m 1))'
# A local binds the names that were written with it. A local of the caller is
# not what a macro means by that name, wherever the macro is.
accepts '(defmodule M (def k 1) (defmacro m [] `k))
(defn main [] (let [k true] (if k (M.m) 0)))'
accepts '(def k 7) (defmacro m [] `k) (defn f [k] (if k (m) 0))'
accepts '(def k 7) (defmacro m [] `k) (defn f [k] (+ (m) (if k 1 0)))'
rejects '(def k true) (defmacro m [] `k)
(defn f [k] (+ k (m)))' '2: expected Int, got Bool'
# A local of a macro is not what the caller means by that name.
accepts '(defmacro m [x] `(let [k true] (if k %x 0))) (defn f [] (let [k 2] (m k)))'
rejects '(defmodule M (defmacro m [x] `(let [k 1] (+ k %x))))
(defmodule N (def k true) (defn f [] (M.m k)))' '2: expected Int, got Bool'
rejects '(defmacro with-it [x body] `(let [it %x] %body))
(defn main [] (with-it 1 (+ it 1)))' '2: unbound symbol: it'
accepts '(defmacro with [name x body] `(let [%name %x] %body))
(defn main [] (with it 1 (+ it 1)))'
rejects '(defmacro inc! [] `(set! i (+ i 1)))
(defn main [] (let [i 0] (do (inc!) i)))' '2: unbound symbol: i'
accepts '(defmacro inc! [v] `(set! %v (+ %v 1)))
(defn main [] (let [i 0] (do (inc! i) i)))'
# The name a local of a macro gets is not one the program wrote, nor one that
# is in scope, nor, for a local that makes way, one that was used before.
accepts '(defmacro m [x] `(let [k true] (if k %x 0))) (defn f [] (let [k~1 2] (m k~1)))'
accepts '(def k~1 2) (defmacro m [x] `(let [k true] (if k %x 0))) (defn f [] (m k~1))'
accepts '(defmacro m [x y] `(let [k true] (if k %x %y))) (defmacro n [x] `(let [k 1] (+ k %x)))
(defn f [] (m (n 1) 2))'
accepts '(defmacro w [x] `(let [k true] (if k %x 0))) (def k true) (defmacro g [] `k)
(defn f [] (let [k 5] (+ (w k) (if (g) k 0))))'
accepts '(defmacro m [x] `(let [a#b true] (if a#b %x 0))) (defn f [] (let [a#b 5] (m a#b)))'
# A local that the program names like that comes later: the macro's makes way.
accepts '(defmacro m [name] `(let [x 5] (let [%name true] (if %name x 0))))
(defn main [] (m x~1))'
accepts '(defmacro m [name] `(let [x 5] (let [%(Symbol.concat name 1) true] (if %(Symbol.concat name 1) x 0))))
(defn main [] (m x~))'
rejects '(defmacro m [name e] `(let [%name true] %e))
(defn main [] (let [x~1 5] (m x~1 (+ x~1 1))))' '2: expected Int, got Bool'
# A local with the name of a built-in form makes way for the form a macro means.
rejects '(defmacro m [] `+)
(defn main [] (let [+ 5] (m)))' '2: unbound symbol: +'
accepts '(defmacro m [x] `(+ %x 1))
(defn main [] (let [+ 5] (m +)))'
# A built-in form is that also where a local of a macro has its name, and so
# are true and false.
accepts '(defmacro rem [a b] `(let [mod %b] (mod %a mod))) (defn main [] (rem 7 3))'
accepts '(defmacro m [] `(let [true 1] (if true 1 0))) (defn main [] (m))'
# Nor what another macro means by it.
accepts '(defmacro inner [x] `(let [t 1] (+ t %x))) (defmacro outer [] `(let [t true] (inner (if t 1 0))))
(defn f [] (outer))'
accepts '(defmacro deff [name] `(defn %name [x] (+ x 1))) (deff f) (defn main [] (f 1))'
# Also when the macro is made by a macro: what its maker was given stays the
# caller's.
accepts "(def t true) (defmacro gen [n e] \`(defmacro %n [] '(let [t 1] (if %e t 0))))
(gen m t) (defn main [] (m))"
rejects "(defmacro gen [n e] \`(defmacro %n [] '%e))
(gen peek secret)
(defmodule M (private secret) (def secret 9) (defn f [] (peek)))" '3: unbound symbol: secret'
# Nor does it mean a local where the new macro is called, and the locals of the
# new macro are not its own.
accepts "(def rate 3) (defmacro mk [name form] \`(defmacro %name [] '%form)) (mk getrate rate)
(defn main [] (let [rate true] (if rate (getrate) 0)))"
rejects "(defmacro mk [name form] \`(defmacro %name [] '%form)) (mk getrate rate)
(defn main [] (let [rate 100] (getrate)))" '2: unbound symbol: rate'
accepts "(defmacro mk [name form] \`(defmacro %name [] '%form)) (mk one (let [y 1] y))
(defn main [] (let [y true] (if y (one) 0)))"
accepts '(defmacro mk [name params body] `(defmacro %name %params (let [tmp true] %body))) (mk foo [tmp] tmp)
(defn main [] (foo 7))'
rejects '(defmacro mk [name params body] `(defmacro %name %params (let [tmp true] tmp))) (mk foo [tmp] tmp)
(defn main [] (foo 7))' '2: main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got (Fn [] Bool)'
rejects '(defmacro mk [name params body] `(defmacro %name %params (let [tmp true] %body))) (mk foo [arg] tmp)
(defn main [] (foo 7))' '1: unbound symbol: tmp, in macro foo from line 2'
# A name with # is new in every expansion of the new macro too.
accepts "(defmacro mk [name] \`(defmacro %name [n a]
  (cond (= n 0) a
        (= n 2) (list 'let (array 't# 5) (list '%name 1 't#))
        (list 'let (array 't# true) (list 'if 't# a 0)))))
(mk w) (defn main [] (w 2 0))"
rejects "(defmacro mk [name] \`(defmacro %name [] (list 'let (array 't# true) (list '+ 't# 1))))
(mk w) (defn main [] (w))" '2: expected Int, got Bool'
# What the caller wrote means what it means there, wherever a macro puts it.
accepts '(def k 1) (defmodule M (def k true)) (defmacro wrap [x] `(defmodule M (defn get [] %x)))
(wrap k) (defn main [] (+ 0 (M.get)))'
rejects '(defmodule M (private s) (def s 9)) (defmacro wrap [x] `(defmodule M (defn get [] %x)))
(wrap M.s)' '2: private: M.s'
rejects '(defmodule M (private s) (def s 9)) (defmacro wrap [x] `(defmodule M (defn get [] %x)))
(wrap s)' '2: unbound symbol: s'
# What a macro wrote, and what means nothing where the macro is, is looked up
# where it ended up. So a macro can define something and use it, in any module.
accepts '(defmacro counter [] `(do (def n 0) (defn bump [] (set! n (+ n 1)))))
(defmodule A (counter)) (defn main [] (do (A.bump) A.n))'
accepts '(defmacro counter [] `(do (def n# 0) (defn bump [] (set! n# (+ n# 1)))))
(defmodule A (counter)) (defn main [] (do (A.bump) 0))'
# What a macro defines is first of all for what it wrote with it, whatever else
# has that name: at the top level, or in a module in use.
accepts '(def n true) (defmacro counter [] `(do (def n 0) (defn bump [] (set! n (+ n 1)))))
(defmodule A (counter))'
accepts '(defmacro mkm [n v] `(defmodule %n (def s %v) (defn g [] (set! s %v)))) (mkm Q true) (mkm R 2)
(use Q) (defn main [] (do (R.g) 0))'
accepts '(defmacro mkm [n v] `(defmodule %n (def s %v) (defn g [] (set! s %v)))) (mkm Q true) (mkm R 2)
(use Q R) (defn main [] (do (R.g) 0))'
accepts '(defmacro mkt [n] `(defmodule %n (deftype T [v Int]) (defn make [] (T.init 1)))) (mkt Q) (mkt R) (use Q)
(sig keep (Fn [R.T] R.T)) (defn keep [t] t) (defn main [] (let [t (keep (R.make))] 0))'
accepts '(defmacro mkm [n] `(defmodule %n (private s) (def s 1) (defn g [] s))) (mkm Q) (use Q)
(defn main [] (g))'
rejects '(defmacro mkm [n] `(defmodule %n (private s) (def s 1) (defn g [] s))) (mkm Q) (use Q)
(defn main [] s)' '2: private: Q.s'
# What another macro defined there is not that: its own place comes first.
rejects '(def n true) (defmacro a [] `(def n 0)) (defmacro b [] `(do (def other 0) (defn f [] (+ n 1))))
(defmodule A (a) (b))' '2: expected Int, got Bool'
accepts '(defmacro a [] `(def n 0)) (defmacro b [] `(do (def other 0) (defn f [] (+ n 1))))
(defmodule A (a) (b))'
rejects '(defmodule M (defmacro m [] `secret) (private secret) (def secret 1) (defmacro leak [x] x))
(defn main [] (+ (M.m) (M.leak M.secret)))' '2: private: M.secret'

# The macros of the library say what they need.
rejects '(include "std/std.slarp")
(defn main [] (do (for [i 0] ()) 0))' '2: for needs [name from to]'
rejects '(include "std/std.slarp")
(defn main [] (do (foreach x ()) 0))' '2: foreach needs [name &array]'
rejects '(include "std/std.slarp")
(defn unless [] 1)' '2: already defined: unless'
rejects '(include "std/std.slarp")
(defn main [] (-> 1 ()))' '2: -> needs a function in every step'

# Macros and modules are gone before any code is made: the same MLIR as the
# program without them.
same_mlir() {
    [ "$part" = programs ] && return
    check "$1" "$(printf '%s' "$2" | $compiler 2>&1)" "$(printf '%s' "$1" | $compiler 2>&1)"
}
same_mlir '(defmodule M (def k 3) (defn f [x] (* k x)) (defmacro twice [x] `(f (f %x))))
(use M)
(defmacro unless [c body] `(when (not %c) %body))
(defmacro defpair [a b] `(do (def %a 1) (def %b 2)))
(defpair one two)
(defn main [] (let [n one] (do (unless (> n 5) (set! n (twice (+ n two)))) n)))' '(def M.k 3) (defn M.f [x] (* M.k x))
(def one 1) (def two 2)
(defn main [] (let [n one] (do (when (not (> n 5)) (set! n (M.f (M.f (+ n two))))) n)))'

# A program without macros has the symbols it always had, so the names that
# are made from their numbers stay the same.
[ "$part" = programs ] || check 'symbols without macros' '.thunk1' "$(printf '%s' '(defn inc [x] (+ x 1)) (defn app [f] (f 1)) (defn main [] (app inc))' | $compiler | grep -o '\.thunk[0-9]*' | sort -u)"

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
for name in std linkage include together loud modules macros; do
    (program tests $name < /dev/null; exit $failed) & pids="$pids $!"
done
(program examples fizzbuzz < /dev/null; exit $failed) & pids="$pids $!"
(program examples primes 60 < /dev/null; exit $failed) & pids="$pids $!"
# More than one buffer full.
(yes 'the quick brown fox' | head -n 20000 | { program examples wc; exit $failed; }) & pids="$pids $!"
(echo 'from stdin' | { program examples cat tests/include/one.slarp - examples/nope; exit $failed; }) & pids="$pids $!"
(printf 'the quick brown fox is on a slippery carp\n' | { program examples words; exit $failed; }) & pids="$pids $!"
[ "$part" = errors ] || count=$((count + 12))

for pid in $pids; do
    wait "$pid" || failed=1
done
[ $failed = 0 ] && echo "ok: $count checks ($compiler)"
exit $failed
