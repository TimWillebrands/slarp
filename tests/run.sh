#!/bin/sh
# Usage: tests/run.sh COMPILER
cd "$(dirname "$0")/.." || exit 1
compiler=$1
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
    actual=$(printf '%s' "$1" | $compiler 2>&1; echo "exit $?")
    check "$1" "slarp: line $2
exit 1" "$actual"
}

# Same, for an expression as the body of an Int function on line 2.
rejects_expr() {
    rejects "(register f (Fn [Int] Unit)) (def g 1) (def s (static Int 4)) (sig main (Fn [Int] Int))
(defn main [p] $1)" "2: $2"
}

# Compile and run tests/NAME.slarp and compare with tests/NAME.out.
runs() {
    SLARPC=$compiler ./slarp "tests/$1.slarp" -o "build/$1"
    check "$1" "$(cat "tests/$1.out")" "$("build/$1"; echo "exit $?")"
}

# Must compile, but be stopped by a runtime check (signal, so exit code > 128).
traps() {
    printf '%s' "$2" > "build/$1.slarp"
    SLARPC=$compiler ./slarp "build/$1.slarp" -o "build/$1"
    code=$("build/$1" 2>/dev/null; echo $?)
    [ "$code" -gt 128 ] && code=trapped
    check "$1" trapped "$code"
}

# Executables take a while to build, so each runs in its own process.
mkdir -p build
pids=
for name in basics ownership; do
    (runs $name; exit $failed) & pids="$pids $!"
done
heap='(register alloc (Fn [Int] (Ptr Byte)) "malloc") (register dealloc (Fn [(Ptr Byte)] Unit) "free")
'
main='(sig main (Fn [] Int)) (defn main [] '
(traps bounds-high "$heap$main @(Array.nth &[1 2] 2))"; exit $failed) & pids="$pids $!"
(traps bounds-low "$heap$main @(Array.nth &[1 2] -1))"; exit $failed) & pids="$pids $!"
(traps bounds-moved "$heap(sig e (Fn [(Array Int)] Int)) (defn e [x] 0)
$main (let [x [1]] (do (set! x (the (Array Int) [])) @(Array.nth &x 0))))"; exit $failed) & pids="$pids $!"
count=5

rejects_expr 'true' 'expected Int, got Bool'
rejects_expr '"s"' 'expected Int, got (Ptr Byte)'
rejects_expr '()' 'expected Int, got Unit'
rejects_expr 'nope' 'unbound symbol: nope'
rejects_expr 'f' 'unbound symbol: f'
rejects_expr '(nope 1)' 'unknown function: nope'
rejects_expr '(g)' 'unknown function: g'
rejects_expr '((f) 1)' 'cannot call this'
rejects_expr '[1]' 'expected Int, got (Array Int)'
rejects_expr '[]' 'empty array needs a type: (the (Array T) [])'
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
rejects '(defn f [] 1)' '1: defn without sig: f'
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
    actual=$(printf '%s' "$owned$1)" | $compiler 2>&1 >/dev/null; echo "exit $?")
    check "$1" "exit 0" "$actual"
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

for pid in $pids; do
    wait "$pid" || failed=1
done
[ $failed = 0 ] && echo "ok: $count checks ($compiler)"
exit $failed
