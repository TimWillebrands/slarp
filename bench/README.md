# Does this help an agent?

22 small tasks for a coding agent that writes Slarp, with checks that the agent does not see. With them you compare two *arms*: two versions of
the compiler or of `docs/`. Do agents solve more tasks with the new one, or the same tasks with fewer tool calls and tokens?

`bench.slarp` never calls a model. You start the agents yourself, with [the loop below](#run-an-experiment). That costs money: with 2 arms and 3 rounds it is 132 runs.

Run everything from the root of the repository, after `./nob.slarp`.

## Run an experiment

1. Build each arm in a worktree of its own. Change **one thing** between the two: the compiler, or a page. An arm needs `slarp`, `docs/`, `std/` and `runtime/`.

2. Make a plan. It copies the arms, so what somebody builds later is not in the experiment. In each of the 3 rounds every task comes once for each arm, in random order. `7` is the seed of that order.

   ```sh
   ./bench/bench.slarp plan build/bench/lookup 3 7 base=../slarp new=../slarp-lookup
   ```

   With names of tasks behind it, it only takes those. Do that first, with one round, to see that everything works.

3. Run them all. Choose the model, the effort and the permissions once, and leave them the same for both arms. Everything that this loop makes for an agent is in a directory with only a number for a name, outside of the repository.

   ```sh
   EXP=$PWD/build/bench/lookup WORK=$(mktemp -d /tmp/work.XXXXXX)
   MODEL=opus EFFORT=high
   while IFS="$(printf '\t')" read -r id task arm <&3; do
     [ -s "$EXP/$id.score" ] && continue
     rm -rf "$WORK/$id"
     ./bench/bench.slarp prepare "$task" "$EXP/arms/$arm" "$WORK/$id" || break
     (cd "$WORK/$id" && claude -p "Do the task in TASK.md." \
       --model "$MODEL" --effort "$EFFORT" --safe-mode --strict-mcp-config --no-session-persistence \
       --permission-mode acceptEdits --allowedTools "Bash Read Edit Write Glob Grep" --disallowedTools "Agent WebFetch WebSearch" \
       --output-format stream-json --verbose </dev/null >"$EXP/$id.jsonl")
     ./bench/bench.slarp score "$task" "$WORK/$id" >"$EXP/$id.score"
   done 3<"$EXP/plan.tsv"
   ```

   You can stop it and start it again with the same `EXP` and `WORK`: it goes on with the first run without a score. It has no limit on time or money. `claude` has `--max-budget-usd` for that. Use it for both arms or for none.

4. Look at the result.

   ```sh
   ./bench/bench.slarp summary build/bench/lookup   # by arm, and by task
   ./bench/bench.slarp runs build/bench/lookup      # each run, with the reason why it failed
   ```

### Read the result

- All numbers are counts. `5 in 2 of 4` is a sum of 5 over the two runs of which it is known. `unknown` is not 0: there is no log, or it ends before the line with the totals. Do not compare two sums
  over different numbers of runs.
- `ended in an error` is about the agent, not about its answer: a limit on use, for example. Remove the `.score` of such a run and do it again, for whatever arm it is.
- `saw the benchmark` counts logs with `bench/tasks` in them. Read those. The agent may have found the answers.
- `model` has to be the same for both arms.
- Compare tool calls and tokens for tasks that both arms solve. An agent that gives up is cheap.
- Agents differ a lot from run to run. A few tasks more or less in three rounds say nothing. Decide before you look how much is enough, and do more rounds if it is close.
- Tokens in are all that the model read in all its turns, also what came from the cache.

## The commands

| Command | Does |
| --- | --- |
| `tasks` | Prints the names |
| `plan EXPERIMENT ROUNDS SEED ARM=ROOT ... [TASK ...]` | Makes the directory of an experiment, with a copy of each arm and `plan.tsv` |
| `prepare TASK ROOT DIRECTORY` | Makes a new directory for an agent: `TASK.md`, the files of the task, and `slarp`, `docs/`, `std/` and `runtime/` of that root. It refuses a directory in a git repository |
| `score TASK DIRECTORY` | Prints a line: the task, `pass` or `fail`, why, and the fingerprint of the benchmark. Tabs in between |
| `summary EXPERIMENT`, `runs EXPERIMENT` | Reads `plan.tsv`, and `ID.score` and `ID.jsonl` for each run |
| `check [TASK ...]` | [Checks the benchmark](#check-the-benchmark) |

`score` takes only the files that are the answer. It puts those next to the hidden checks in a new directory, and runs `slarp test` there. The compiler is that of commit `8e20972`, with its `std/`, whatever arm the
answer comes from. It is made once, in `build/bench/`. All of this is a `fail`:

- A file of the answer that is not there, or is a symlink.
- A file that the agent had to leave alone, and that is not what it was.
- An answer that does not compile, a check that is not true, that crashes, or in which the answer calls `exit`.
- A process that computes for more than 5 seconds, or checks that take more than about 30 seconds together.

The fingerprint is a hash of all tasks, the checks, `bench.slarp` and the commit of that compiler. `summary` refuses to add up scores with different ones.

## Check the benchmark

```sh
./bench/bench.slarp check
```

This needs no model. For every task it looks whether the agent gets no more than it should, whether nothing done is a `fail`, whether the solution in `reference/` passes, also with functions named as in `judge.slarp`, and whether every solution in `wrong/`
fails for the reason in its `why`. It scores each twice, and wants the same result. Then it makes the summary of `sample/`, logs that were written by hand. It ends with `ok: 22 tasks`. That takes about a minute (64 s on an M4 Pro that others were using too).

## The tasks

Each is a directory in `tasks/`:

| Path | What |
| --- | --- |
| `task.md` | The text for the agent. `prepare` adds the rules that hold for each task |
| `answers` | The names of the files that are the answer. What else is in `start/` has to stay as it is |
| `start/` | What the agent begins with |
| `hidden/` | `check.slarp`, with functions `test-...`. It can use what is in `judge.slarp`, by the full name: `Judge.text` |
| `reference/` | A good answer |
| `wrong/NAME/` | What to change in the good answer for a wrong one, and in `why` what the reason has to say |

They are frozen. A change of a task after a run makes that run worthless, and a task that is dropped because it did not go well makes all of them worthless. Fix a mistake in a task before an experiment, not
during one. When you add one, do not think of what an arm is good at. Say everything that the checks look at in `task.md`.

## What it cannot say

- The tasks are small, and there are 22. They say little about work on a large program. Six are repairs, and most of those have more than one mistake, so they weigh more here than in real life.
- An arm with another language or a new function in `std/` cannot use that: the compiler that judges does not know it. Such a change needs a new commit in `bench.slarp`, and with that a new benchmark.
- Nothing locks the agent in. It works outside of the repository and nothing in its directory says where that is, but a program that searches the whole disk finds it. So does one that gets this repository from the internet, once `bench/`
  is in there. Better is a machine or a user without the repository and without a network, but for the model.
- `score` runs what the agent wrote, with your permissions.
- The one who wrote the tasks also wrote the answers. No agent has done them yet, so nobody knows how hard they are.
