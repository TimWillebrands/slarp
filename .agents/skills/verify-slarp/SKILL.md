---
name: verify-slarp
description: Verify the Slarp compiler, add test cases, and judge failures of make test, make mutants or make lean. Use after changing src/slarpc.slarp, slarp, the Makefile, tests or formal, or when asked whether Slarp works.
---

# Verify Slarp

Work in your own worktree. Another session's `make` replaces `build/slarpc` under your run.

| Step | Run | Pass |
| --- | --- | --- |
| 1 | `make` | Exit 0. The compiler reproduces itself. |
| 2 | `make test` | `ok: N checks` |
| 3 | `make mutants` (1 min, Python 3) | `ok: N of N mutants killed` |
| 4 | `make lean` (25 s, Python 3 and `elan`) | `ok: N programs, 0 differences` |
| 5 | `make docs-test` (Python 3) | `ok: N programs in N pages` |
| 6 | `./slarp x.slarp -o build/x && build/x; echo $?` | The output and exit code you expect from a program that uses your change |

CI runs `make test`, `make mutants`, `make lean`, `make docs-test` and `make check-bootstrap` on arm64 Linux.
Steps 3 and 4 are for changes to types, moves, borrows, scopes, drops, their tests or `formal/`.
Keep the `&&` in step 6. A failed compile leaves the previous executable in place.

## Add a case

Use the helpers in `tests/run.sh`.

- `rejects`, `rejects_expr` and `rejects_owned` check the exact message, line and exit code.
- `accepts_owned` only type checks.
- `traps` needs a runtime trap.
- `runs NAME` compares output and exit code with `tests/NAME.out`.

A new checker rule also needs an entry in `tests/mutants.py` that removes the rule. If the model covers that part of the language, change `check` in `formal/Slarp/Model.lean` and repair the proof.

## Judge a failure

- `stale` mutant. The compiler source changed under the entry. Update the entry. Delete it only if the rule is gone.
- `SURVIVED` mutant. No test covers that rule. Add a case.
- `control failed`. `make test` fails too. Fix that first.
- A difference in `make lean`. Decide from `docs/ownership.md` which side is wrong. Do not bend the model to agree. Reproduce with the same `SEED=n`.
- A failure in `make docs-test`. The page and the compiler disagree. Find out which one is right before you change the page.
- `mlir-opt: No such file`. LLVM is missing or has no MLIR. This is not a compiler bug.

## Know what is covered

`formal/Slarp/Sound.lean` proves `program_safe` about the model, not about the compiler. `tests/conformance.py` compares the two on random programs. That is testing.

The model has `Int`, `Bool`, `(Array Int)`, references to them, locals, temporaries, `let`, `do`, `if`, `while`, `set!`, `@`, `&`, `Array.length`, `Array.nth` and `Array.push-back`.

Only `tests/run.sh` covers `deftype`, `match`, nested arrays, `Array.aset`, setters, parameters, `cond`, `when`, `and`, `or`, raw pointers, inference, generic functions, closures, references inside data types, arrays and closures, `include` and `std/`.

Nothing covers these.

- the trap when `alloc` returns null
- the compiler's table limits in `check-room`
- integer division by zero
- 64-bit overflow
- platforms other than arm64 macOS and arm64 Linux
