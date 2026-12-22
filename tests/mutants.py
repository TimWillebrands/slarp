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

    ("borrow check: env","(and (<= (Pointer.get env-lo i) e) (>= (Pointer.get env-hi i) e))","false"),
    ("borrow check: moved locals","(when (and (not (Pointer.get env-moved i))\n","(when (and true\n"),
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
    ("read ref keeps inner borrow","                (widen-inner v (Pointer.get env-in-lo e) (Pointer.get env-in-hi e)))\n","                ())\n"),
    ("ref: inner borrow","            (widen-inner v (Pointer.get env-lo e) (Pointer.get env-hi e))\n",""),
    ("ref: member keeps inner borrow","        (widen-inner v (Pointer.get val-in-lo from) (Pointer.get val-in-hi from)))))","        ())))"),
    ("copy borrows","(do (absorb-inner v r) v)","v"),
    ("copy does not borrow the original","(do (absorb-inner v r) v)","(do (absorb-value v r) v)"),
    ("ref: unmoved","(do (check-unmoved e (line-of n))\n              (emit-ref","(do (emit-ref"),
    ("set!: borrow check","                  (when (or (managed (type-of v)) (or (overlaps (type-of v)) (borrows (type-of v))))\n                    (check-unborrowed e (line-of n)))\n",""),
    ("set!: borrower is borrowed","(or (overlaps (type-of v)) (borrows (type-of v)))","(overlaps (type-of v))"),
    ("set!: older only","(when (>= (Pointer.get val-hi v) e)","(when false"),
    ("set!: borrows","                  (widen-local e v)\n",""),
    ("while: again","(when (/= (borrow-sum) borrowed)","(when false"),
    ("while: until nothing changes","              (gen-while n a)\n","              (gen-loop n a)\n"),
    ("while: lambdas once","              (set! lambda-count lambdas)\n",""),
    ("while: slots once","              (set! out-len out-mark)\n",""),
    ("set!: drop old","                  (emit-drop (Pointer.get env-val e) (type-of v))\n",""),
    ("set!: type","(do (expect v (Pointer.get env-type e) (line-of n))\n","(do\n", *ALONE),
    ("set!: revives","                  (Pointer.set! env-moved e false))",")"),
    ("if: result borrows then","(do (borrow-from v x) (borrow-from v y) v)","(do (borrow-from v y) v)"),
    ("if: result borrows else","(do (borrow-from v x) (borrow-from v y) v)","(do (borrow-from v x) v)"),
    ("call: result borrows args","                    (absorb-argument r (Pointer.get arg-val i))))","                    ()))"),
    ("call: C may return anything","(if (= (Pointer.get sym-fn s) 0)\n                    (absorb","(if false\n                    (absorb"),
    ("call: only what fits","(if (and (is-ref (type-of x)) (not (points-into (type-of v) (ty-arg (type-of x)))))","(if false"),
    ("call: into parts","(or (or (= into -1) (is-part (ty-arg t) into)) (find-borrow (ty-arg t) into))","(or (or (= into -1) (= (ty-arg t) into)) (find-borrow (ty-arg t) into))"),
    ("call: what an arg points to","    (absorb-inner v x)\n    (absorb-value v x)","    ()\n    (absorb-value v x)"),
    ("absorb: args","            (absorb-value v (Pointer.get arg-val arg-count))","            ()"),
    ("push-back: pending array","array (push-arg (gen a)) t (type-of array)]\n    (do\n      (check-array n t)\n      (let [x ","array (gen a) t (type-of array)]\n    (do\n      (check-array n t)\n      (let [x "),
    ("aset: pending array","array (push-arg (gen a)) t (type-of array)]\n    (do\n      (check-array n t)\n      (let [i ","array (gen a) t (type-of array)]\n    (do\n      (check-array n t)\n      (let [i "),
    ("set-field: pending","v (push-arg (gen-as a t (line-of n)))","v (gen-as a t (line-of n))"),
    ("match: field borrows","                      (absorb-value v r)\n",""),
    ("nth: result borrows","(do (set! arg-count base) (borrow-from v r) v)","(do (set! arg-count base) v)"),
    ("nth: pending array","r (push-arg (gen-array-ref n a))\n        i","r (gen-array-ref n a)\n        i"),
    ("field: result borrows","(do (borrow-from v r) v))))","v)))"),
    ("match-ref: binding borrows","(do (borrow-from fp r) (bind-value (value name) fp))","(bind-value (value name) fp)"),
    ("match: zero moved field","(do (when (managed ft) (emit-store (emit-zero ft) fp))\n","(do\n"),
    ("aset!: managed","    (do\n      (check-in-place n t)\n      (let [i (gen-as (next a) t-int","    (do\n      (let [i (gen-as (next a) t-int"),
    ("aset!: pending array","r (push-arg (gen-array-ref n a)) t (ty-arg","r (gen-array-ref n a) t (ty-arg"),
    ("aset: drop old","(do (emit-drop p (ty-arg t)) (emit-store x p) (absorb","(do (emit-store x p) (absorb"),
    ("set-field!: managed","      (check-in-place n (Pointer.get field-type f))\n",""),
    ("set-field!: pending","r (push-arg (gen-as a (make-type ty-ref t) (line-of n)))","r (gen-as a (make-type ty-ref t) (line-of n))"),
    ("set-field: drop old","(do (emit-drop p ft) (emit-store x p) (absorb","(do (emit-store x p) (absorb"),
    ("Pointer.get managed","    (do (check-raw n t) (emit-load p t))","    (emit-load p t)"),
    ("Pointer.set! managed","    (do (check-raw n t)\n        (emit-store (gen-as","    (do (emit-store (gen-as"),
    ("exhaustive","            (when (not covered)\n","            (when false\n"),
    ("call: arg types","(push-arg (gen-as arg (param-of t (- arg-count base)) (line-of n)))","(push-arg (gen arg))", *ALONE),
    ("return type","(do (expect v ret (line-of f))\n","(do\n", *ALONE),
    ("compare: same types","            (expect y t (line-of n))\n            (emit-binary t-bool","            (emit-binary t-bool", *ALONE),
    ("discard: drop","(do (drop-value v) (scope-end depth 0 (line-of n)))","(scope-end depth 0 (line-of n))"),
    ("no refs in raw memory","(do (when (is-ref t) (die (line-of n) \"bad type\"))","(do"),
    ("no borrows in raw memory","      (when (borrows t) (die-type (line-of n) \"holds a reference, cannot be used here: \" t))","      ()"),
    ("no ref to ref","  (do (when (is-ref t) (die (line-of n) \"cannot borrow a reference\"))\n","  (do\n", *ALONE),
    ("struct managed","(when (managed ft) (Pointer.set! type-managed t true))","()"),
    ("params immutable","                      (Pointer.set! env-mut (- env-count 1) false))\n                  (push-env (value p) v t false false))\n                (set! p (next p))\n                (set! v (+ v 1))))))\n      (let [v (gen (next params))]\n        (if (= ret t-unit)\n          (do (drop-value v)\n              (scope-end 0 0","                      ())\n                  (push-env (value p) v t false false))\n                (set! p (next p))\n                (set! v (+ v 1))))))\n      (let [v (gen (next params))]\n        (if (= ret t-unit)\n          (do (drop-value v)\n              (scope-end 0 0"),
    ("sum: drop by tag","                (do (emit-if-variant tag t v)\n","                (do (emit-if (emit-const t-bool 1))\n"),
    ("struct: element size","(Pointer.set! type-size t (round-up size (Pointer.get type-align t)))","(Pointer.set! type-size t size)"),
    ("sum: set! while borrowed","(or (overlaps (type-of v)) (borrows (type-of v)))","(borrows (type-of v))"),
    ("sum: in place","(when (overlaps t) (die-type (line-of n) \"cannot be replaced in place: \" t))","()"),
    ("sum: overlaps is inherited","(or (= (ty-kind t) ty-sum) (overlaps ft))","(= (ty-kind t) ty-sum)"),
    ("closure: captures stay","        (when (managed t) (check-not-captured e (line-of n)))\n",""),
    ("closure: borrows captures","(absorb-args (emit-insert f (gen-captures n q) 1) base)","(do (set! f (emit-insert f (gen-captures n q) 1)) (set! arg-count base) f)"),
    ("closure: result borrows from where it does","          (do (absorb-inner v r)\n","          (do\n"),
    ("closure: keeps what it owns","(when (>= (Pointer.get val-hi v) 0)","(when false"),
    ("closure: type does not tell","        (= (ty-kind t) ty-fn) true\n        (is-ref t)","        (= (ty-kind t) ty-fn) false\n        (is-ref t)"),
    ("closure: pending callee","r (push-arg (gen-callee n head))","r (gen-callee n head)"),
    ("closure: result borrows","(do (absorb-argument v (Pointer.get arg-val i)) (set! i (+ i 1)))","(set! i (+ i 1))"),
    ("closure: drop captures","(do (when (managed t) (emit-drop (emit-env-member p q (+ i 2)) t))\n","(do\n"),
    ("closure: environment padding","(set! at (+ (round-up at (align-of t)) (size-of t)))","(set! at (+ at (size-of t)))"),
    ("closure: environment size","(let [i (Pointer.get lambda-cap q) end (+ i (Pointer.get lambda-caps q)) at 16]","(let [i (Pointer.get lambda-cap q) end (+ i (Pointer.get lambda-caps q)) at 0]"),
    ("main: type","(when (and (= (Pointer.get sym-kind s) g-fn) (sym-is s \"main\")) (check-main s))","()"),
    ("inference: recursion","(if together 0 mp-keep)","mp-keep"),
    ("inference: kept error","          (do (report-deferred) (die (line-of n) \"cannot infer type, use the\")))\n        t)))","          (die (line-of n) \"cannot infer type, use the\"))\n        t)))"),
    ("inference: sig is general","          (= (tm-kind-of a) tk-gen) false\n","          (= (tm-kind-of a) tk-gen) true\n"),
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
            # A broken compiler can make them print freed memory, which is not always text.
            for part in ["errors", "programs"]:
                tests = subprocess.run(["tests/run.sh", "build/mutant", part], cwd=tree, capture_output=True,
                                       text=True, errors="replace", timeout=60)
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
