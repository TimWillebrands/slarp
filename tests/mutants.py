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
    ("generic data: number of arguments","  (and (= (chain-len (type-args n)) (params-of d))\n","  (and true\n"),
    ("generic data: arguments are stored","(or (= k ty-fn) (not (is-ref p)))","true"),
    ("generic data: same name","(or (not data) (= (tm-arg a) (tm-arg b)))","true"),
    ("generic data: same arguments","(do (set! ok (unify (tm-param a i) (tm-param b i))) (set! i (+ i 1)))","(do (when (not data) (set! ok (unify (tm-param a i) (tm-param b i)))) (set! i (+ i 1)))"),
    ("generic data: unknown parameter","(or (or (= x t-unit) (= (tm-kind-of x) ty-ref)) (> sv-count (params-of t)))","(or (= x t-unit) (= (tm-kind-of x) ty-ref))"),
    ("generic data: parameter names","              (when (not (is-tyvar p)) (die (line-of f) \"bad deftype\"))\n".replace("              (","          (do (",1),"          (do\n"),
    ("generic data: pattern of the type","(if (= (member-type s) (def-of t))","(if true"),
    ("data: defined earlier","(when (not (Pointer.get type-defined d))\n","(when false\n"),
    ("data: held through an argument","          (Pointer.set! param-inline (+ (Pointer.get type-param t) (Pointer.get tm-b r)) true)\n","          ()\n"),
    ("data: argument not held","(do (when (Pointer.get param-inline (+ (Pointer.get type-param d) i))\n","(do (when true\n"),
    ("data: endless instances","        (when (>= same max-depth)\n          (die-sym inf-line","        (when false\n          (die-sym inf-line"),
    ("data: managed by a field","(when (managed ft) (Pointer.set! type-managed t true))","()"),
    ("data: overlaps by a field","(or (= (ty-kind t) ty-sum) (overlaps ft))","(= (ty-kind t) ty-sum)"),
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
            # A broken compiler can print any bytes, so they need not be UTF-8.
            built = subprocess.run(["./slarp", "mutant.slarp", "-o", "build/mutant"], cwd=tree,
                                   env={**os.environ, "SLARPC": compiler}, capture_output=True,
                                   text=True, errors="replace", timeout=60)
            if built.returncode:
                return "stale", name, "does not build: " + built.stderr.strip()[:200]
            # Programs are slow to build, so only for what the errors do not catch.
            for part in ["errors", "programs"]:
                tests = subprocess.run(["tests/run.sh", "build/mutant", part], cwd=tree,
                                       capture_output=True, text=True, errors="replace", timeout=60)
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
