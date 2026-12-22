#!/usr/bin/env python3
"""Usage: tests/docs.py COMPILER

Checks README.md and docs/. Every ```clojure block is a whole program that must
compile. A ```text block right after it is what the program prints, with exit
code 0, or the error it is rejected with. Compiler messages and library functions
have to be documented, pages listed, and links between pages must work.
"""
import glob, os, re, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor

root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
compiler = os.path.abspath(sys.argv[1])
os.chdir(root)
pages = {p: open(p).read() for p in ["README.md"] + sorted(glob.glob("docs/*.md"))}
failures = []


def blocks(page, text):
    for m in re.finditer(r"^```clojure\n(.*?)^```\n(?:\s*^```text\n(.*?)^```$)?", text, re.M | re.S):
        yield "%s:%d" % (page, text.count("\n", 0, m.start()) + 1), m[1], m[2]


def check(block):
    place, source, expected = block
    with tempfile.TemporaryDirectory() as tree:
        with open(tree + "/x.slarp", "w") as f:
            f.write(source)
        if expected is None or expected.startswith("slarp: "):
            env = {**os.environ, "SLARP_FILE": tree + "/x.slarp", "SLARP_STD": root + "/std"}
            run = subprocess.run([compiler], input=source, env=env, capture_output=True, text=True, timeout=60)
            actual = run.stderr
        else:
            run = subprocess.run(["./slarp", tree + "/x.slarp", "-o", tree + "/x"], capture_output=True,
                                 env={**os.environ, "SLARPC": compiler}, text=True, timeout=60)
            actual = run.stderr
            if run.returncode == 0:
                run = subprocess.run([tree + "/x"], capture_output=True, text=True, timeout=60, stdin=subprocess.DEVNULL)
                actual = run.stdout + ("" if run.returncode == 0 else "exit %d\n" % run.returncode)
    if actual != (expected or ""):
        return "%s\n  expected: %s\n  actual:   %s" % (place, expected or "compiles", actual)


def anchors(text):  # as docs/index.html makes them
    return [re.sub(r"\s", "-", re.sub(r"[^\w\s-]", "", h.strip().lower())) for h in re.findall(r"^##+ (.*)$", text, re.M)]


programs = [b for page, text in pages.items() for b in blocks(page, text)]
with ThreadPoolExecutor(max(1, (os.cpu_count() or 2) // 2)) as pool:
    failures += filter(None, pool.map(check, programs))

source = open("src/slarpc.slarp").read()
messages = re.findall(r'\((?:die|ifail|fatal)[\w-]*[^"\n]*(?:\n\s*)?"([^"]+)"', source)
for message in sorted({re.sub(r"^slarp: |\\n$|:? $", "", m) for m in messages}):
    if message not in pages["docs/errors.md"]:
        failures.append("docs/errors.md does not explain: " + message)
for name in re.findall(r"^\((?:sig|register) ([^\s]+)", open("std/core.slarp").read(), re.M):
    if not name.startswith("c-") and "`%s`" % name not in pages["docs/library.md"]:
        failures.append("docs/library.md does not list: " + name)
for page, text in pages.items():
    if page.startswith("docs/") and page != "docs/README.md" and "(%s)" % page[5:] not in pages["docs/README.md"]:
        failures.append("docs/README.md does not list: " + page)
    prose = re.sub(r"^```.*?^```$", "", text, flags=re.M | re.S)
    for link, anchor in re.findall(r"\]\(([^)#:]*)(?:#([^)]*))?\)", prose):
        target = os.path.normpath(os.path.join(os.path.dirname(page), link)) if link else page
        if not os.path.exists(target):
            failures.append("%s links to a missing file: %s" % (page, link))
        elif anchor and anchor not in anchors(open(target).read()):
            failures.append("%s links to a missing heading: %s#%s" % (page, link, anchor))

for failure in failures:
    print("FAIL " + failure)
if not programs or failures:
    sys.exit(1)
print("ok: %d programs in %d pages" % (len(programs), len(pages)))
