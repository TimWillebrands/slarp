#!/usr/bin/env python3
"""Usage: tests/mutants.py COMPILER [NAME-PART]

Checks the tests: breaks one rule of the compiler's type and ownership checker
at a time and requires tests/run.sh to notice. A mutant that survives is a rule
no test covers. "stale" means the source changed: update the entry below.
Works in a temporary directory.
"""
import os, shutil, subprocess, sys, tempfile, time
from concurrent.futures import ThreadPoolExecutor

# Inference finds most type errors too and reports what gen misses. Breaking a
# rule of gen only shows without that.
ALONE = ("            (define f)\n            (report-deferred)", "            (define f)")

# name, source text (must occur exactly once), replacement, and maybe more pairs
MUTANTS = [

    ("borrow check: env","(when (and (<= (Pointer.get env-lo i) e) (>= (Pointer.get env-hi i) e))","(when false"),
    ("borrow check: pending args","(when (and (<= (Pointer.get val-lo v) e) (>= (Pointer.get val-hi v) e))","(when false"),
    ("use after move","(when (Pointer.get env-moved e)\n","(when false\n"),
    ("scope escape","(when (>= (Pointer.get val-hi v) depth)","(when false"),
    ("scope escape off by one","(when (>= (Pointer.get val-hi v) depth)","(when (> (Pointer.get val-hi v) depth)"),
    ("loop moves","(do (when (and (Pointer.get env-moved i) (not (Pointer.get snap (+ base i))))","(do (when false"),
    ("branch swap","            (Pointer.set! env-moved i saved)\n",""),
    ("branch merge","(do (when (Pointer.get snap (+ snap-top i)) (Pointer.set! env-moved i true))","(do (when false (Pointer.set! env-moved i true))"),
    ("move: borrow check","        (when (managed t) (check-unborrowed e (line-of n)))\n",""),
    ("move: zero slot","(do (emit-store (emit-zero t) slot)\n                    (Pointer.set! env-moved e true))","(Pointer.set! env-moved e true)"),
    ("read ref keeps borrow","              (widen-borrow v (Pointer.get env-lo e) (Pointer.get env-hi e))\n",""),
    ("ref: unmoved","(do (check-unmoved e (line-of n))\n              (emit-ref","(do (emit-ref"),
    ("set!: borrow check","                  (when (or (managed (type-of v)) (overlaps (type-of v)))\n                    (check-unborrowed e (line-of n)))\n",""),
    ("set!: drop old","                  (emit-drop (Pointer.get env-val e) (type-of v))\n",""),
    ("set!: type","(do (expect v (Pointer.get env-type e) (line-of n))\n","(do\n", *ALONE),
    ("set!: revives","                  (Pointer.set! env-moved e false))",")"),
    ("if: result borrows then","(do (borrow-from v x) (borrow-from v y) v)","(do (borrow-from v y) v)"),
    ("if: result borrows else","(do (borrow-from v x) (borrow-from v y) v)","(do (borrow-from v x) v)"),
    ("call: result borrows args","(when (is-ref ret) (borrow-from r (Pointer.get arg-val i)))","()"),
    ("nth: result borrows","(do (set! arg-count base) (borrow-from v r) v)","(do (set! arg-count base) v)"),
    ("nth: pending array","r (push-arg (gen-array-ref n a))\n        i","r (gen-array-ref n a)\n        i"),
    ("field: result borrows","(do (borrow-from v r) v))))","v)))"),
    ("match-ref: binding borrows","(do (borrow-from fp r) (bind-value (value name) fp))","(bind-value (value name) fp)"),
    ("match: zero moved field","(do (when (managed ft) (emit-store (emit-zero ft) fp))\n","(do\n"),
    ("aset!: managed","    (do\n      (check-in-place n t)\n      (let [i (gen-as (next a) t-int","    (do\n      (let [i (gen-as (next a) t-int"),
    ("aset!: pending array","r (push-arg (gen-array-ref n a)) t (ty-arg","r (gen-array-ref n a) t (ty-arg"),
    ("aset: drop old","(do (emit-drop p (ty-arg t)) (emit-store x p) (emit-load slot t))","(do (emit-store x p) (emit-load slot t))"),
    ("set-field!: managed","      (check-in-place n (Pointer.get field-type f))\n",""),
    ("set-field!: pending","r (push-arg (gen-as a (make-type ty-ref t) (line-of n)))","r (gen-as a (make-type ty-ref t) (line-of n))"),
    ("set-field: drop old","(do (emit-drop p ft) (emit-store x p) (emit-load slot t))","(do (emit-store x p) (emit-load slot t))"),
    ("Pointer.get managed","    (do (check-raw n t) (emit-load p t))","    (emit-load p t)"),
    ("Pointer.set! managed","    (do (check-raw n t)\n        (emit-store (gen-as","    (do (emit-store (gen-as"),
    ("exhaustive","            (when (not covered)\n","            (when false\n"),
    ("call: arg types","(push-arg (gen-as arg (param-of t (- arg-count base)) (line-of n)))","(push-arg (gen arg))", *ALONE),
    ("return type","(do (expect v ret (line-of f))\n","(do\n", *ALONE),
    ("compare: same types","            (expect y t (line-of n))\n            (emit-binary t-bool","            (emit-binary t-bool", *ALONE),
    ("discard: drop","(do (drop-value v) (scope-end depth 0 (line-of n)))","(scope-end depth 0 (line-of n))"),
    ("no refs in storage","(when (or (= t t-unit) (is-ref t)) (die (line-of n) \"bad type\"))","(when (= t t-unit) (die (line-of n) \"bad type\"))"),
    ("no refs in arrays","(when (or (= t t-unit) (is-ref t)) (die-type (line-of n) \"cannot store","(when (= t t-unit) (die-type (line-of n) \"cannot store", *ALONE),
    ("no ref to ref","  (do (when (is-ref t) (die (line-of n) \"cannot borrow a reference\"))\n","  (do\n", *ALONE),
    ("struct managed","(when (managed ft) (Pointer.set! type-managed t true))","()"),
    ("params immutable","                      (Pointer.set! env-mut (- env-count 1) false))\n                  (push-env (value p) v t false false))\n                (set! p (next p))\n                (set! v (+ v 1))))))\n      (let [v (gen (next params))]\n        (if (= ret t-unit)\n          (do (drop-value v)\n              (scope-end 0 0","                      ())\n                  (push-env (value p) v t false false))\n                (set! p (next p))\n                (set! v (+ v 1))))))\n      (let [v (gen (next params))]\n        (if (= ret t-unit)\n          (do (drop-value v)\n              (scope-end 0 0"),
    ("sum: drop by tag","                (do (emit-if-variant tag t v)\n","                (do (emit-if (emit-const t-bool 1))\n"),
    ("struct: element size","(Pointer.set! type-size t (round-up size (Pointer.get type-align t)))","(Pointer.set! type-size t size)"),
    ("sum: set! while borrowed","(or (managed (type-of v)) (overlaps (type-of v)))","(managed (type-of v))"),
    ("sum: in place","(when (overlaps t) (die-type (line-of n) \"cannot be replaced in place: \" t))","()"),
    ("sum: overlaps is inherited","(or (= (ty-kind t) ty-sum) (overlaps ft))","(= (ty-kind t) ty-sum)"),
    ("closure: captures stay","        (when (managed t) (check-not-captured e (line-of n)))\n",""),
    ("closure: no references","          (do (when (is-ref (Pointer.get env-type e))\n","          (do (when false\n"),
    ("closure: pending callee","r (push-arg (gen-callee n head))","r (gen-callee n head)"),
    ("closure: result borrows","(do (borrow-from v (Pointer.get arg-val i)) (set! i (+ i 1)))","(set! i (+ i 1))"),
    ("closure: drop captures","(do (when (managed t) (emit-drop (emit-env-member p q (+ i 2)) t))\n","(do\n"),
    ("closure: environment padding","(set! at (+ (round-up at (align-of t)) (size-of t)))","(set! at (+ at (size-of t)))"),
    ("closure: environment size","(let [i (Pointer.get lambda-cap q) end (+ i (Pointer.get lambda-caps q)) at 16]","(let [i (Pointer.get lambda-cap q) end (+ i (Pointer.get lambda-caps q)) at 0]"),
    ("main: type","(when (and (= (Pointer.get sym-kind s) g-fn) (sym-is s \"main\")) (check-main s))","()"),
    ("inference: recursion","(if together 0 mp-keep)","mp-keep"),
    ("inference: kept error","          (do (report-deferred) (die (line-of n) \"cannot infer type, use the\")))\n        t)))","          (die (line-of n) \"cannot infer type, use the\"))\n        t)))"),
    ("inference: sig is general","          (= (tm-kind-of a) tk-gen) false\n","          (= (tm-kind-of a) tk-gen) true\n"),
    ("private","                    (not (ns-inside c (Pointer.get sym-off t) (Pointer.get ns-private t)))))","                    false))"),
    ("private: what a type provides","(let [t (if (> (Pointer.get ns-private r) 0) r (ns-member-of r))]","(let [t r]"),
    ("private: for the module that says so","                    (not (ns-inside c (Pointer.get sym-off t) (Pointer.get ns-private t)))))","                    (not (ns-inside c (Pointer.get sym-off t) (last-dot t)))))"),
    ("private: also in a do","            (node-is head \"do\")\n            (let [child (next head)]\n              (while (/= child 0) (do (ns-survey child c) (set! child (next child)))))\n",""),
    ("private: not asked of the head of a list","              (if ns-quiet (set! ns-hushed true) (die-sym line \"private\" hidden)))","              (die-sym line \"private\" hidden))"),
    ("private: only its own module","              (or (= clen len) (= (Pointer.get src (+ coff len)) \\.))))))","              true))))"),
    ("private: has a definition","        (ns-check-privates)\n",""),
    ("use: one module has the name","(do (when (and (>= q 0) (and (>= found 0) (/= q found)))\n","(do (when false\n"),
    ("use: module exists","        (ns-check-uses)\n",""),
    ("use: for its own context","(do (when (= (Pointer.get use-ctx i) level)","(do (when true"),
    ("use: top level first","                (ns-defined s types) s\n",""),
    ("names: local wins","                (if (>= local 0)\n                  (ns-use n local)","                (if false\n                  (ns-use n local)"),
    ("names: a local binds what was written with it","                              (= (Pointer.get ns-bound-mark i) mark))))","                              true)))"),
    ("names: a local of a macro has its own name","          (if (/= mark 0)\n            (Pointer.set! node-val n (ns-new-name (value n) false))","          (if false\n            (Pointer.set! node-val n (ns-new-name (value n) false))"),
    ("names: also one with a made name","          (if (/= mark 0)\n            (Pointer.set! node-val n (ns-new-name (value n) false))","          (if (and (/= mark 0) (= (Pointer.get sym-serial (value n)) 0))\n            (Pointer.set! node-val n (ns-new-name (value n) false))"),
    ("names: a made name makes way for a written one","            (ns-keep-made (value n)))\n","            ())\n"),
    ("names: a form is a form","              (and (= (kind head) k-sym) (/= (classify (value head)) f-call)) (ns-walk-all a)\n",""),
    ("names: true is true","        (cond (and (= k k-sym) (ns-is-literal (value n))) ()\n              (= k k-sym)","        (cond (= k k-sym)"),
    ("names: a built-in type is no macro","                                 (= where in-type) (not (ns-is-type-word (value h)))","                                 (= where in-type) true"),
    ("names: a local is nothing in a type","                                 (= where in-type) (not (ns-is-type-word (value h)))","                                 (= where in-type) (and (not (ns-is-type-word (value h))) (< (ns-bound-at h) 0))"),
    ("use: where a macro wrote it","                            (if (= (Pointer.get node-ctx name) 0) c (Pointer.get node-ctx name)))","                            c)"),
    ("names: not a name in scope","                  (when (or (>= q before) (and (not unused) (not (ns-in-scope q))))","                  (when (or (>= q before) (not unused))"),
    ("names: a new name for a local that makes way","                  (when (or (>= q before) (and (not unused) (not (ns-in-scope q))))","                  (when (or (>= q before) (not (ns-in-scope q)))"),
    ("names: a local makes way for what a macro means","                    (do (ns-keep-free r)\n","                    (do (when (/= (classify r) f-call) (ns-keep-free r))\n"),
    ("names: also for a form","                    (do (ns-keep-free r)\n","                    (do (when (= (classify r) f-call) (ns-keep-free r))\n"),
    ("names: so do its uses","        (while (/= u 0)\n          (do (Pointer.set! node-val u fresh) (set! u (Pointer.get ns-use-next u)))))))","        ())))"),
    ("names: a local hides a macro","                                 (< (ns-bound-at h) 0)))\n                    (ns-head h (line-of n))","                                 true))\n                    (ns-head h (line-of n))"),
    ("names: each expansion its own","          (do (Pointer.set! node-mark c (+ mx-serial 1))\n              (Pointer.set! node-line c mx-line)))","          (do (Pointer.set! node-mark c 2)\n              (Pointer.set! node-line c mx-line)))"),
    ("names: the caller's are the caller's","              (when (= (Pointer.get node-ctx c) 0) (Pointer.set! node-ctx c cur-ctx))\n              (or (= k k-ref) (= k k-copy)) (Pointer.set! node-val c (mx-copy (value n) line))","              ()\n              (or (= k k-ref) (= k k-copy)) (Pointer.set! node-val c (mx-copy (value n) line))"),
    ("names: a macro's can be where it ends up","          (ns-resolve-in s cur-ctx types line 1)\n          r)))))","          r\n          r)))))"),
    ("names: the caller's cannot","                 (and (> mark 0) (not (ns-defined s types))))","                 (and true (not (ns-defined s types))))"),
    ("names: nor what a macro's maker was given","                 (and (> mark 0) (not (ns-defined s types))))","                 (and (/= mark 0) (not (ns-defined s types))))"),
    ("names: what a macro defined is its own first","    (if (>= own 0)\n      own\n","    (if false\n      own\n"),
    ("names: what another defined is not","      (if (and (>= by 0) (= (Pointer.get ns-def-mark by) mark)) q -1))","      (if (>= by 0) q -1))"),
    ("names: nor what the program defined","  (if (and (and (> mark 1) (Pointer.get ns-made-by (mod mark 4096)))","  (if (and (and true true)"),
    ("names: a type a macro defined provides its own","                   types -1\n                   (ns-member-of q))]","                   -1)]"),
    ("names: built-in types","        (and types (ns-is-type-word s)) s\n",""),
    ("names: symbols without macros","      (text-end)\n      (read-top)))","      (text-end)\n      (intern-keywords)\n      (read-top)))"),
    ("use: not asked of a type","                                (if ns-quiet\n                                  (set! ns-hushed true)\n                                  (die-sym line \"ambiguous, in more than one used module\" s)))","                                (die-sym line \"ambiguous, in more than one used module\" s))"),
    ("use: module from the inside out","    (do (while (and (> len 0) (< found 0))\n          (let [before sym-count text (text-begin)]","    (do (while false\n          (let [before sym-count text (text-begin)]"),
    ("use: an empty module","        (while (and (not found) (< i ctx-count))","        (while false"),
    ("names: local ends with its form","              (ns-walk-all head))\n        (set! bound-count depth))))","              (ns-walk-all head)))))"),
    ("names: a type where a type goes","      (and (not types)\n           (or (or (Pointer.get ns-value q)","      (and true\n           (or (or (Pointer.get ns-value q)"),
    ("names: what a type has","      (if (ns-has-member (Pointer.get ns-typeform t) (+ off (+ dot 1))\n                         (- (Pointer.get sym-len q) (+ dot 1)))\n        t\n        -1)","      t"),
    ("names: register keeps the C name","        (when (and (node-is (value f) \"register\") (/= q (value name))) (ns-keep-link f name))\n",""),
    ("macro: names of its module","                    (mx-stamp (next params) c own other))))))))","                    ())))))))"),
    ("macro: what its maker was given is not its own","    (do (cond (= mark own)\n              (do (Pointer.set! node-mark n 1)","    (do (cond true\n              (do (Pointer.set! node-mark n 1)"),
    ("macro: nor a local where it is called","              (= mark 0) (Pointer.set! node-mark n other)\n",""),
    ("macro: its parameters are its maker's or its caller's","                    (mx-stamp params c own other)\n",""),
    ("macro: a name in it is its writer's","                    (not (and (= (Pointer.get dy-sym i) s) (= (Pointer.get dy-mark i) mark))))","                    (/= (Pointer.get dy-sym i) s))"),
    ("macro: a function of the compiler keeps its name","              (when (and (node-is (value f) \"defndynamic\") (/= (dy-classify word) d-call))\n                (die-sym (line-of f) \"already defined\" q))\n",""),
    ("macro: x# is new","        (when (and (> len 1) (= (Pointer.get src (+ (Pointer.get sym-off s) (- len 1))) \\#))","        (when false"),
    ("macro: too many arguments","        (when (< i argc) (die-sym line \"wrong number of arguments\" who)))))","        ())))"),
    ("macro: name is free","          (do (when (or (or (/= (classify q) f-call) (ns-is-top word))","          (do (when (or (or false false)"),
    ("macro: no top-level word in a module","          (do (when (or (or (/= (classify q) f-call) (ns-is-top word))","          (do (when (or (or (/= (classify q) f-call) (ns-is-top q))"),
    ("macro: not also a function","    (do (when (/= (Pointer.get ns-macro q) 0) (die-sym (line-of f) \"already defined\" q))\n","    (do\n"),
    ("macro: defndynamic sees its own","            (set! dy-base saved-count)\n",""),
    ("macro: division by zero","        (= b 0) (do (dy-bad n) n)\n",""),
    ("macro: template depth","    (do (set! dy-depth (+ dy-depth 1))\n        (when (> dy-depth max-dy-depth) (die (line-of t) \"nested too deeply\"))","    (do (set! dy-depth (+ dy-depth 0))\n        (when (> dy-depth max-dy-depth) (die (line-of t) \"nested too deeply\"))"),
    ("macro: depth of what it builds","      (when (> mx-depth max-nesting) (die (line-of n) \"nested too deeply\"))","      ()"),
    ("macro: one list is equal to itself","                    (= (value a) (value b)) true\n",""),
    ("macro: and wants two Bools","              (dy-bool (if (dy-truth n (dy-eval a)) (dy-truth n (dy-eval (next a))) false)))","              (if (dy-truth n (dy-eval a)) (dy-eval (next a)) (dy-bool false)))"),
    ("macro: or wants two Bools","              (dy-bool (if (dy-truth n (dy-eval a)) true (dy-truth n (dy-eval (next a))))))","              (if (dy-truth n (dy-eval a)) (dy-bool true) (dy-eval (next a))))"),
    ("macro: cond has a default","    (do (when (= (mod (chain-len a) 2) 0) (die (line-of n) \"cond needs a default\"))","    (do (when (= a 0) (die (line-of n) \"cond needs a default\"))"),
    ("macro: numbers that can be written","  (do (when (or (> v 999999999999999999) (< v -999999999999999999)) (dy-bad n))","  (do"),
    ("macro: product that fits","        (do (when (and (/= a 0) (/= (/ (* a b) a) b)) (dy-bad n))\n            (dy-result n (* a b)))","        (dy-result n (* a b))"),
    ("macro: splice only in a list","          (dy-tagged t s-splice) (do (dy-bad t) t)\n",""),
    ("macro: note for any name","  (when (>= mx-name 0)","  (when (> mx-name 0)"),
    ("macro: error text as it reads","      (emit-text (value x) (Pointer.get node-len x))","      (emit-source (value x) (Pointer.get node-len x))"),
    ("macro: gensym is new","                  (when (>= q before) (set! found q))))))\n        (Pointer.set! sym-serial found mx-serial)","                  (set! found q)))))\n        (Pointer.set! sym-serial found mx-serial)"),
    ("macro: x# is not a name of the program","                      (if (= (Pointer.get sym-serial q) mx-serial)","                      (if true"),
    ("macro: its literals are on the line of the call","              (Pointer.set! node-line c mx-line)))\n        (cond (= k k-sym)","              ()))\n        (cond (= k k-sym)"),
    ("macro: in the value of a global","              (do (mx-expand rest in-code)\n                  (when (and (= (kind rest) k-list)","              (do\n                  (when (and (= (kind rest) k-list)"),
    ("macro: in the size of a static","                          (when (/= (next t) 0) (mx-expand (next t) in-code))))))","                          ()))))"),
    ("macro: static keeps its name","(or (or (sym-is s \"defmacro\") (sym-is s \"defndynamic\")) (sym-is s \"static\"))","(or (or (sym-is s \"defmacro\") (sym-is s \"defndynamic\")) false)"),
]

root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
source = open(os.path.join(root, "src/slarpc.slarp")).read()


def run(mutant):
    name, *pairs = mutant
    text = source
    for old, new in zip(pairs[::2], pairs[1::2]):
        if text.count(old) != 1:
            return "stale", name, "matches %d times" % text.count(old)
        text = text.replace(old, new)
    with tempfile.TemporaryDirectory() as tree:
        for part in ["tests", "std", "examples"]:
            shutil.copytree(os.path.join(root, part), tree + "/" + part)
        shutil.copy(os.path.join(root, "slarp"), tree)
        os.mkdir(tree + "/build")
        with open(tree + "/mutant.slarp", "w") as f:
            f.write(text)
        try:
            built = subprocess.run(["./slarp", "mutant.slarp", "-o", "build/mutant"], cwd=tree,
                                   env={**os.environ, "SLARPC": compiler}, capture_output=True,
                                   text=True, timeout=60)
            if built.returncode:
                return "stale", name, "does not build: " + built.stderr.strip()[:200]
            # Programs are slow to build, so only for what the errors do not catch.
            for part in ["errors", "programs"]:
                tests = subprocess.run(["tests/run.sh", "build/mutant", part], cwd=tree,
                                       capture_output=True, text=True, timeout=60)
                if tests.returncode:
                    break
        except subprocess.TimeoutExpired:
            return "timeout", name, ""
    if tests.returncode == 0:
        return "SURVIVED", name, ""
    if "FAIL " not in tests.stdout:
        return "broken", name, tests.stderr.strip()[:200]
    return "killed", name, "%d failures" % tests.stdout.count("FAIL ")


with tempfile.TemporaryDirectory() as pinned:
    # A copy, so rebuilding the compiler meanwhile does not mix versions.
    compiler = shutil.copy(sys.argv[1], pinned + "/slarpc")
    part = sys.argv[2] if len(sys.argv) > 2 else ""
    chosen = [("control", "; The Slarp compiler", "; The Slarp compiler")]
    chosen += [m for m in MUTANTS if part in m[0]]
    if len(chosen) == 1:
        sys.exit("no mutant is called " + part)
    start = time.time()
    with ThreadPoolExecutor(max(1, (os.cpu_count() or 2) // 2)) as pool:
        results = list(pool.map(run, chosen))

ok = results[0][0] == "SURVIVED"  # the unbroken compiler must pass
if not ok:
    print("control failed: the unmodified compiler does not pass the tests:", *results[0])
for result, name, detail in results[1:]:
    if result != "killed":
        ok = False
        print("%-8s %s %s" % (result, name, detail))
killed = sum(r[0] == "killed" for r in results)
print("%s: %d of %d mutants killed in %ds" % ("ok" if ok else "FAILED", killed, len(chosen) - 1, time.time() - start))
sys.exit(not ok)
