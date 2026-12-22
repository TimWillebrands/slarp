#!/usr/bin/env python3
"""Usage: tests/conformance.py COMPILER CASES [SEED [COUNT]]

Compares the compiler with its Lean model (formal/): CASES prints random
programs with the model's verdict. The compiler has to give the same error, or
accept the program. Accepted programs are also run, on an allocator that poisons
freed blocks and never reuses them, and have to give the same result with
nothing leaked and nothing freed twice.
"""
import os, shutil, subprocess, sys, tempfile, time
from collections import Counter
from concurrent.futures import ThreadPoolExecutor

root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PRELUDE = """
(register write (Fn [Int (Ptr Byte) Int] Int))
(def heap (static Byte 64000000)) ; blocks of 640, byte 0 is 1 while in use
(def allocs 0)
(def live 0)
(def bad 0)
(sig alloc (Fn [Int] (Ptr Byte)))
(defn alloc [size]
  (let [block (Pointer.add heap (* allocs 640))]
    (do (when (or (> size 600) (>= allocs 100000)) (set! bad (+ bad 1000000)))
        (set! allocs (+ allocs 1))
        (set! live (+ live 1))
        (Pointer.set! block 0 (Int.to-byte 1))
        (Pointer.add block 16))))
(sig dealloc (Fn [(Ptr Byte)] Unit))
(defn dealloc [p]
  (let [i 0]
    (do (when (/= (Pointer.get p -16) (Int.to-byte 1)) (set! bad (+ bad 1)))
        (Pointer.set! p -16 (Int.to-byte 0))
        (set! live (- live 1))
        (while (< i 600) (do (Pointer.set! p i (Int.to-byte 119)) (set! i (+ i 1)))))))
(def digit (static Byte 1))
(sig print-int (Fn [Int] Unit))
(defn print-int [n]
  (cond (< n 0) (do (write 1 "-" 1) (print-int (- 0 n)))
        (< n 10) (do (Pointer.set! digit 0 (Int.to-byte (+ n 48))) (write 1 digit 1) ())
        (do (print-int (/ n 10)) (print-int (mod n 10)))))
(sig report (Fn [Int] Unit))
(defn report [n]
  (do (print-int n) (write 1 " " 1) (print-int live) (write 1 " " 1) (print-int bad) (write 1 "\\n" 1)
      (set! live 0) (set! bad 0) (set! allocs 0)))
(sig eat (Fn [(Array Int)] Int))
(defn eat [a]
  (let [i 0 n 0]
    (do (while (< i (Array.length &a)) (do (set! n (+ n @(Array.nth &a i))) (set! i (+ i 1)))) n)))
(sig least (Fn [(Ref Int) (Ref Int)] (Ref Int)))
(defn least [a b] (if (< @a @b) a b))
"""
MAIN = PRELUDE + "(sig main (Fn [] Int)) (defn main [] "
LINE = MAIN.count("\n") + 1


def compile_one(case):
    verdict, detail, program = case
    r = subprocess.run([compiler], input=MAIN + program + ")", capture_output=True, text=True)
    want = "slarp: line %d: %s\n" % (LINE, detail) if verdict == "reject" else ""
    if (r.returncode, r.stderr) == (int(verdict == "reject"), want):
        return None
    return "%s\n  model:    %s\n  compiler: %s" % (
        program, want.strip() or verdict, r.stderr.strip() or "accepted (exit %d)" % r.returncode)


def build_and_run(name, source):
    path = os.path.join(work, name)
    with open(path + ".slarp", "w") as f:
        f.write(source)
    subprocess.run([root + "/slarp", path + ".slarp", "-o", path], check=True,
                   env={**os.environ, "SLARPC": compiler})
    return subprocess.run([path], capture_output=True, text=True, timeout=60)


def run_values(numbered):
    name, cases = numbered
    source = PRELUDE + "".join("(sig p%d (Fn [] Int)) (defn p%d [] %s)\n" % (i, i, c[2])
                               for i, c in enumerate(cases))
    source += "(sig main (Fn [] Int)) (defn main [] (do %s 0))" % " ".join(
        "(report (p%d))" % i for i in range(len(cases)))
    r = build_and_run(name, source)
    got = r.stdout.split("\n")[:-1]
    bad = ["%s\n  model:    %s, 0 live, 0 bad\n  compiled: %s" % (c[2], c[1], g)
           for c, g in zip(cases, got) if g != c[1] + " 0 0"]
    if r.returncode or len(got) != len(cases):
        bad.append("%s stopped after %d of %d programs, exit %d: %s" % (
            name, len(got), len(cases), r.returncode, cases[min(len(got), len(cases) - 1)][2]))
    return bad


def run_trap(numbered):
    name, case = numbered
    code = build_and_run(name, MAIN + case[2] + ")").returncode
    return [] if code < 0 else ["%s\n  model:    trap\n  compiled: exit %d" % (case[2], code)]


seed = sys.argv[3] if len(sys.argv) > 3 else "1"
count = sys.argv[4] if len(sys.argv) > 4 else "6000"
start = time.time()
with tempfile.TemporaryDirectory() as work, ThreadPoolExecutor(max(1, (os.cpu_count() or 2) // 3)) as pool:
    # A copy, so rebuilding the compiler meanwhile does not mix versions.
    compiler = shutil.copy(sys.argv[1], work + "/slarpc")
    out = subprocess.run([sys.argv[2], seed, count], capture_output=True, text=True, check=True).stdout
    everything = [line.split("\t") for line in out.splitlines()]
    cases = [c for c in everything if c[1] != "unsupported"]
    seen = Counter(c[0] for c in cases)
    failures = ["%s\n  the model itself says %s" % (c[2], c[0]) for c in cases if c[0] in ("stuck", "leak")]
    failures += filter(None, pool.map(compile_one, cases))
    if not failures:  # Running programs the two disagree on proves nothing more.
        values = [c for c in cases if c[0] == "value"]
        chunks = [("values%d" % i, values[i:i + 150]) for i in range(0, len(values), 150)]
        traps = [("trap%d" % i, c) for i, c in enumerate([c for c in cases if c[0] == "trap"][:5])]
        for bad in list(pool.map(run_values, chunks)) + list(pool.map(run_trap, traps)):
            failures += bad

for f in failures[:10]:
    print("FAIL", f)
kinds = len({c[1].split(": v")[0] for c in cases if c[0] == "reject"})
if not failures and (seen["value"] < len(cases) / 20 or kinds < 10):
    failures.append("")
    print("too few accepted programs or kinds of error to mean anything")
print("%s: %d programs, %d differences (seed %s; %d rejected with %d kinds of error, %d run, "
      "%d trap, %d endless) in %ds" % ("FAILED" if failures else "ok", len(cases), len(failures), seed,
      seen["reject"], kinds, seen["value"], seen["trap"], seen["timeout"], time.time() - start))
sys.exit(bool(failures))
