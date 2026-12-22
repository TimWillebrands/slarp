# Slarp

Read `README.md` for the language, the layout and bootstrapping.
Topics are in `docs/*.md`: find yours in `docs/README.md`, and list new ones there.

## Check your work

- Run a program that uses what you changed. Look at its output and exit code.
- Follow `.agents/skills/verify-slarp/SKILL.md` to run the checks, add cases or judge a failure. CI runs all of them on every push.

## Rules

- Give every new checker rule a rejected case, an accepted neighbour and a mutant.
- When the proof breaks, suspect the rule. Never weaken `program_safe` or a test to get to green.
- Work in your own git worktree. Sessions that share a checkout overwrite each other's `build/`.
- Leave edits you did not make alone, and keep them out of your commits.

## Cootje roles

Roles that are not listed follow the worker.

| Role | Harness | Model | Effort |
| --- | --- | --- | --- |
| worker | claude-code | anthropic/opus | high |
| reviewer | claude-code | anthropic/default | high |
| review panel, seat 1 | codex | openai/gpt-6.3-astra | high |
