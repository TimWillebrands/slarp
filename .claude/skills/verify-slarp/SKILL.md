---
name: verify-slarp
description: Verify the Slarp compiler end to end, covering the self-host fixpoint, language behaviour, type and ownership errors, and whether the tests would notice a broken checker rule. Use after changing src/slarpc.slarp, slarp, the Makefile or tests, or when asked whether Slarp works.
---

# Verify Slarp

Needs `make`, an LLVM with MLIR (`brew install llvm` or `LLVM=/prefix`), and
Python 3 for steps 3 and 4. Step 4 also needs `elan` (`brew install elan-init`),
which downloads the Lean version in `formal/lean-toolchain` on first use.
Otherwise no network, accounts or fixtures outside the repository.

`build/` is shared state. If another session may be working in this checkout,
verify a copy, so neither run changes the other's compiler:

```sh
dir=$(mktemp -d) && git clone -q . "$dir/slarp" && cd "$dir/slarp"   # committed state
git -C "$OLDPWD" diff HEAD | git apply --allow-empty                 # plus tracked edits
```

New untracked files have to be copied by hand. Delete `$dir` afterwards.

## Steps

1. `make` compiles the compiler with itself. Pass: exit 0. The `cmp` in the
   Makefile fails with `differ` when stage 2 does not reproduce itself.
2. `make test`. Pass: exit 0 and `ok: N checks (build/slarpc)`. A failure prints
   `FAIL <case>` with the expected and actual text.
3. `make mutants` (about a minute). Pass: exit 0 and `ok: N of N mutants killed`.
   Needed after changing the type or ownership checker, or `tests/run.sh`.
4. `make lean` (about 20 seconds). Pass: exit 0, `Build completed successfully`
   and `ok: N programs, 0 differences`. Needed after changing types, moves,
   borrows, scopes, drops or `formal/`. Try other programs with `make lean SEED=2`.
5. Drive the change itself: write a program that uses it, then
   `./slarp x.slarp -o build/x && build/x; echo $?`. Check output and exit code,
   and a neighbouring program that must still be rejected.

Reset with `make clean`; it removes only `build/`.

## Adding a case

In `tests/run.sh`: `rejects`, `rejects_expr` and `rejects_owned` check the exact
message, line, exit code 1 and empty output. `accepts_owned` only type checks.
`traps` needs a runtime trap. `runs NAME` compares output and exit code with
`tests/NAME.out`. A new checker rule needs a rejected case, an accepted
neighbour, and an entry in `tests/mutants.py` that removes the rule.

## The Lean model

`formal/Slarp/Model.lean` models the checker and what compiled code does with
memory, for a core of the language. `formal/Slarp/Sound.lean` proves
`program_safe`: a program the model accepts never uses a moved value, follows a
dangling reference or frees twice, and has freed everything when it finishes.

The proof says nothing about the compiler by itself. `tests/conformance.py`
connects them: on random programs the compiler has to report the model's exact
error, or accept the program and compute the model's result without leaks. That
is testing, not proof.

- A difference: decide from the README which side is wrong. Do not adjust the
  model only to make it agree; if the proof then fails, the compiler rule is unsound.
- Changing a rule: change `check` in the model with it and repair the proof.
- Modelled: `Int` `Bool` `(Array Int)`, references to them, locals, temporaries,
  `let` `do` `if` `while` `set!` `@` `&`, `Array.length` `nth` `push-back`, one
  function that takes an array and one that returns one of its references.
- Not modelled: `deftype` and `match`, nested arrays, `aset` and setters, function
  parameters, `cond` `when` `and` `or`, raw pointers, 64-bit overflow, and the
  translation to LLVM. Only `tests/run.sh` covers those.

## Feature map

Last checked at 4fa442f. Owners are functions in `src/slarpc.slarp`.

| ID | Behaviour | Owner | Evidence |
| --- | --- | --- | --- |
| boot | Compiler reproduces itself | `Makefile`, `slarp` | `make` |
| read | Lexing, brackets, literals | `read-form` | `rejects`, `basics` |
| top | `sig` `defn` `def` `register` `deftype` | `check-top`, `declare`, `define` | `rejects`, `basics` |
| type | Expression types | `expect`, `gen-*` | `rejects_expr`, mutants |
| move | Use after move, branches, loops | `check-unmoved`, `moves-*`, `check-loop-moves` | `rejects_owned`, `accepts_owned`, mutants, Lean |
| borrow | No move or replacement of a borrowed managed value | `check-unborrowed`, `borrow-from` | same |
| escape | A reference does not outlive its owner | `scope-end` | same |
| drop | Freed exactly once, copies are deep | `emit-drop`, `emit-copy`, `gen-set` | `ownership`: poisoning allocator, `LIVE`, `BAD FREE` |
| match | Exhaustive, by value and by reference | `check-exhaustive`, `bind-pattern` | `rejects_owned`, `ownership` |
| bounds | Out-of-bounds access traps | `.nth` | `traps` |

Not covered: trap when `alloc` returns null, compiler table limits
(`check-room`), integer division by zero, `Pointer.*` misuse (unchecked by
design), platforms other than macOS on arm64.

## Troubleshooting

- `stale` from `mutants`: the compiler source changed under an entry. Update the
  entry in `tests/mutants.py`; do not delete it unless the rule is gone.
- `SURVIVED`: no test covers that rule. Add a case; the mutant is not the bug.
- `control failed`: `make test` fails too. Fix that first.
- `mlir-opt: No such file`: LLVM is missing or has no MLIR. Not a product failure.
- A failed compile leaves the previous executable in place. Chain with `&&`.
