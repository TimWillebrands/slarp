# Slarp

Read `README.md` for the layout. Before you write Slarp, read `docs/cheatsheet.md`: it is not Carp or Clojure.
Before you change the compiler, read `docs/compiler.md` and the page that it names for your part. Other topics are listed in `docs/README.md`.
Slarp is meant for an operating system. `.agents/northstar.md` has the goal and the current design.

## Check your work

- Use the loop of `docs/start.md#the-loop` while you write: `./slarp check`, `sigs`, `eval`, `test` on one file.
- Run `./slarp fmt` on each Slarp file that you wrote. `./nob.slarp test` fails on any other layout.
- Run a program that uses your change. Look at its output and exit code.
- Follow `.agents/skills/verify-slarp/SKILL.md` to run the checks, add cases or judge a failure. CI runs all of them on every push.

## Rules

- Give every new checker rule a rejected case, an accepted neighbour and a mutant.
- Write everything in Slarp, also scripts and tests. The only exceptions are the proof (Lean), the docs viewer, CI and `bootstrap/slarp.mjs`, which
  runs the first compiler.
- Change the docs together with the behaviour. `./nob.slarp docs-test` runs their examples.
- When the proof breaks, suspect the rule. Never weaken `program_safe` or a test to get to green.
- Work in your own git worktree. Sessions that share a checkout overwrite each other's `build/` and `./slarp`.
- Leave edits you did not make alone, and keep them out of your commits.

## Cootje roles

Roles that are not listed follow the worker.

| Role | Harness | Model | Effort |
| --- | --- | --- | --- |
| worker | claude-code | anthropic/opus | high |
| reviewer | claude-code | anthropic/default | high |
| review panel, seat 1 | codex | openai/gpt-6.3-astra | high |
