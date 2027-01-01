--- name: verify-slarp description: Verify the Slarp compiler, add test cases, and judge failures of ./nob.slarp test, mutants or lean. Use after
changing src/, nob.slarp, std/, tests or formal, or when asked whether Slarp works. ---

# Verify Slarp

Work in your own worktree. Another session's `./nob.slarp` replaces `./slarp` under your run.
A new worktree has no `./slarp` yet: make one with `node bootstrap/slarp.mjs`.

| Step | Run | Pass |
| --- | --- | --- |
| 1 | `./nob.slarp` | Exit 0. The compiler reproduces itself. |
| 2 | `./nob.slarp test` | `ok: N checks` |
| 3 | `./nob.slarp mutants` (half a minute to 6 min, depending on the computer. After that 10 to 30 s) | `ok: N of N mutants killed` |
| 4 | `./nob.slarp lean` (25 s, `elan`) | `ok: N programs, 0 differences` |
| 5 | `./nob.slarp docs-test` | `ok: N programs in N pages` |
| 6 | `./nob.slarp os-test` (4 min in CI, `qemu`) | `ok: SlarpOS does what it should` |
| 7 | `./nob.slarp native-test 1 2000` (25 s) | `ok: N programs, 2000 random ones and itself, 0 failed` |
| 8 | `./nob.slarp wasm-test` (10 s, `node`) | `ok: N programs, 1000 random ones and the compiler as WebAssembly, 0 failed` |
| 9 | `./nob.slarp windows-test` (1 min, `wine`) | `ok: N checks, 0 failed` |
| 10 | `./nob.slarp gpu-test` (15 s) | `the same on` your graphics processor, and `ok: 400 random shaders and those of tests/shaders/, 0 failed` |
| 11 | `./slarp x.slarp; echo $?` | The output and exit code you expect from a program that uses your change |

Step 6 compiles and runs programs in the emulator, so it takes much longer on a laptop that runs on its battery, and stops while the laptop sleeps. Plug it in
and keep it awake, on macOS with `caffeinate -i ./nob.slarp os-test`. While you work, play one session with `./nob.slarp os-test shell`.

CI runs `./nob.slarp` with `test`, `mutants`, `lean`, `docs-test`, `check-bootstrap`, `os-test`, `native-test`, `wasm-test` and `gpu-test` on arm64 Linux, and
`test`, `docs-test`, `native-test` and `gpu-test` on x86-64 Linux too. On Windows it runs `slarp.exe tests/windows.slarp`, with a `slarp.exe` that it made on
Linux. That runs the checks of step 9 and those that Wine cannot do. Wine loads programs that Windows refuses, so after a change to
`src/native/pe.slarp` or `runtime/windows-*.slarp` only that job shows that it works. Steps 6, 7, 8 and 9 are for changes to `slarpos/`, `runtime/`,
`src/native/`, to the code that the compiler generates, and to `std/`. The back end in `src/native/` reads that code as text. If the compiler
generates an instruction that it did not generate before, add it in `reader.slarp`. After a change to `src/native/` or `runtime/`, try both processors
and all systems: `./slarp com x.slarp --target linux-x64` works anywhere, and so does every other target. A program for the other processor runs in
QEMU (`qemu-aarch64`, `qemu-x86_64`), and one for Windows in Wine. Step 10 is for changes to
`src/native/gpu/`, `src/compiler/shaders.slarp` and `modules/gpu/`, and to the steps of the back end that make a function smaller. CI does it with a driver that uses the processor, and has
no Mac: run it on one yourself, because only that tests the shaders for Metal. Steps 3 and 4 are for changes to types, moves, borrows, scopes, drops, their tests
or `formal/`.

## Run a part

While you work on one thing, run only the checks for it. Run all steps before you say it works.

| Run | Runs only |
| --- | --- |
| `./nob.slarp test errors` | The cases of `tests/errors.md`. Also `scripts` and `programs`. |
| `./nob.slarp test Modules` | The checks with that word in their name or in the error they expect. A case of `tests/errors.md` is called `tests/errors.md:LINE Its heading`, a program `tests/NAME`. With more words, it runs the checks that have any of them. A word that fits no check is an error. |
| `./nob.slarp test errors "private outside"` | The cases that expect that error. |
| `./nob.slarp mutants borrow` | The mutants with that in their name. |
| `./nob.slarp docs-test modules` | The programs of the pages with that in their path. |
| `./nob.slarp os-test shell` | The sessions of `slarpos/tests/` with that in their name. `programs` is for the programs of `tests/`, compiled and run on SlarpOS. |

The script keeps its results, so a second run is quicker than the first.

- `./nob.slarp` does nothing if the source is the same as the last time. It skips the last stage when your change does not change the code that the compiler generates.
- `./nob.slarp test` keeps the executable of a test program while its IR stays the same.
- `./nob.slarp mutants` remembers in `build/noticed.txt` which case noticed each mutant, and tries that one first.
- `./nob.slarp clean` forgets all of this.

`./nob.slarp speed` shows how fast the programs of the back end are next to those of the bootstrap. Run it after a change to `src/native/`, with nothing
else running, and keep a new step only if it helps each time. `./nob.slarp speed 10 OTHER/slarp` compares with another one.

`JOBS=3` sets how many programs run at once. Without it that is half the processors.

## Add a case

The tests are programs in `tests/`, and what they check is mostly data.

- An error: a row or a block in `tests/errors.md`. The top of that file says how it works. The message and line have to be exact.
- Something a rule must not reject: the same, with `accepted` instead of the message.
- A warning of `slarp check`: a block in the same file, with the complete warning. The program can have functions next to it that should get none.
- A check that stops a program when it runs, with its message: `tests/stopped.slarp`.
- The output of a test that fails: a test in `tests/fails.slarp`, or in `tests/fails-bare.slarp` for a program without arrays. `slarp test` has to
  print the `.out` next to it. Mutants see these too.
- Something about safe code: put the line `; plugin.slarp` after the program. What comes after that line goes in that file, for an
  `(include-safe "plugin.slarp")` above it.
- A program that runs: `tests/NAME.slarp` and `tests/NAME.out`, which ends in its exit code or `trapped`. Its output on stderr counts too. Add it to
  `programs` in `tests/programs.slarp`. It runs as a script and as an executable.
- A function in `std/` that calls C: add nothing if it is not for safe code. `tests/authority.slarp` finds it, and fails if safe code can use it. If
  safe code should be able to use it, `(offer ...)` it and add it to `exceptions` in that file, with a reason and all C functions that it reaches.
- What safe code can do with a `Files` or `Programs`: `tests/safe/agent.slarp`, which `tests/capabilities.slarp` runs.
- Something about the `slarp` command: `special-checks` in `tests/cases.slarp`. About `check`, `sigs`, `look`, `eval`, `test`, `fmt`, `lint` or `editor`:
  `tests/commands.slarp`, whose output has to be `tests/commands.out`.
- A rule of `slarp fmt`: `tests/style/rough.slarp`, which has to become `tests/style/smooth.slarp`. A rule of `slarp lint`: what it finds in
  `tests/style/findings.slarp`, and what is close to that and fine in `tests/style/fine.slarp`. Mutants do not change these two commands.
  After a change to the layout, run `git ls-files '*.slarp' | xargs ./slarp fmt` and put `tests/style/rough.slarp` back: step 2 fails if a file here has
  another layout. Then look for stale entries in `tests/mutants.md`, and in `all-broken` of `tests/orders.slarp`.
- A function of a vector: `tests/vectors.slarp`, which compares each one, in all lanes, with the same operation done one by one. Run it for each
  target. A new type or operation also goes in `tests/random.slarp`: every second random program has vectors.
- Something in a shader: a kernel in `tests/shaders/compute.slarp`, or a picture in `tests/shaders/pictures.slarp`. Both sides have to say the same, so the
  test needs no answers. A new kind of step or memory also goes in `tests/random-shaders.slarp`. What the compiler says about a shader is in
  `tests/errors.md`, and what the back end says in `special-checks`. An instruction of the V3D goes in `tests/shaders/words.txt`, with the text that Mesa gives for it.
- Something in `std/` or `runtime/` that works on eight bytes at a time: `tests/bytes.slarp`, which compares it with the same operation done one by
  one, for every length and every distance from a multiple of 8. No vectors there: the kernel uses these files, and `slarpos/build.slarp` stops if it
  has an instruction with such a register.
- Something that the back end got wrong: a line in `tests/machine.slarp`. Read the numbers from memory, or the compiler works out the result itself.
- The values that a WebAssembly module and its host exchange, or a program that cannot be a module: `boundary-source` or `refusals` in `tests/wasm.slarp`.
- A difference on Windows: `tests/windows/system.slarp`, with its output next to it. If Wine cannot do it, as with links, `tests/windows/links.slarp`.
  A message of the compiler about a program for Windows does not need Windows: `special-checks`.
- An instruction for the assembler: a line in `tests/assembler.txt`, with its number from the manual of ARM or from another assembler. For an x86-64
  in `tests/assembler-x64.txt`, with its bytes.
- The contents of the file of a shared library: `tests/libraries.slarp`, which reads the one for each system. `tests/outside.slarp` loads the one for this system.
- An example in `docs/` with `asm` in it: start it with `; on aarch64` or `; on x86-64`, and give one for each. Only the one for this processor runs.
- Something in `std/threads.slarp`: a small program with two or three threads in `tests/orders/runs.slarp`, that `tests/orders.slarp` runs in every
  order of its steps, and a way to break the library in `all-broken` of that file, that the program has to notice. `./slarp tests/orders.slarp loud WORD`
  runs one, and says what each thread did if something is wrong. What it does with real threads goes in `tests/threads.slarp` or `tests/lanes.slarp`.
- Something about SlarpOS: a session in `slarpos/tests/`, exactly as you would see it. The top of `slarpos/test.slarp` says how.

A new checker rule also needs an entry in `tests/mutants.md` that removes the rule. If the model covers that part of the language, change `check` in
`formal/Slarp/Model.lean` and repair the proof.

## Judge a failure

- `stale` mutant. The compiler source changed under the entry. Update the entry. Delete it only if the rule is gone.
- `SURVIVED` mutant. No test covers that rule. Add a case.
- `control failed`. `./nob.slarp test` fails too. Fix that first.
- `broken` mutant. The change does not compile. The output has the reason.
- `stale` with `is not inside one function`. A mutant can change more than one function, with a `diff` block for each.
- A difference in `./nob.slarp lean`. Decide from `docs/ownership.md` which side is wrong. Do not bend the model to agree. Reproduce with the same
  seed: `./nob.slarp lean SEED`.
- `timed out after 60 s`, or `timed out` for a compiler under `mutants`. The program hangs. That never counts as `trapped`, and neither does
  `killed by signal N`. `TIMEOUT=5 ./nob.slarp test` sets another limit in seconds. A computer that goes to sleep halfway also causes it.
- `FAILED: N mistakes in tests/errors.md`, or in a page of `docs/`, before any test runs. The lines above it look like a case but do not have the
  exact form, so they would not be tested. Write them as the top of `tests/errors.md` says.
- A failure in `./nob.slarp docs-test`. The page and the compiler disagree. Find out which one is right before you change the page.
- A random program that `./nob.slarp native-test` says is wrong. Run that one alone with the command that it gives. The program is in `build/run-native/`, with its
  output in the `.txt` files. Make it smaller by hand, or with a script that replaces an expression by one of its parts, as long as the two outputs still differ.
- `./nob.slarp gpu-test` says that a random shader is wrong. The program is in `build/run-shaders/`: run it again, or compile it with another `--gpu`.
  `./slarp shaders x.slarp -o folder` writes the code. `v3d` in the name of a file is the simulated chip, which also stops at an instruction that breaks a rule of the real one.
- `./nob.slarp wasm-test` says that a program is wrong. If `CompileError` is in its text, the module is not valid: Node.js says at which byte. The files are
  in `build/run-wasm/`: `node build/run-wasm/host.js build/run-wasm/NAME.wasm` runs one again. Those with `-plain` went through `Wasm.dispatch`.
- `slarp:` with a line of IR. The back end does not accept the IR of the front end. One of the two is wrong, never the program.
- `./slarp` crashes or is missing. Make it again with `node bootstrap/slarp.mjs`.

## Know what is covered

`formal/Slarp/Sound.lean` proves `program_safe` about the model, not about the compiler. `tests/conformance.slarp` compares the two on random programs. That is testing.
`formal/Slarp/Lanes.lean` proves `no_data_race` and `same_answer` about another model, with threads. No random programs compare that one with
`src/compiler/races.slarp`. When you change a rule there, change `check` in that file too, and its examples. `docs/ownership.md#is-it-true` says what it leaves out.

The model of `Sound.lean` has `Int`, `Bool`, `(Array Int)`, `Intx2`, references to them, locals, temporaries, `let`, `do`, `if`, `while`, `set!`, `@`, `&`, `+`, `<`,
`Array.length`, `Array.nth`, `Array.push-back`, `Intx2.splat`, `Intx2.load` and `Intx2.sum`.

It does not have the rest, so `./nob.slarp lean` says nothing about numeric types other than `Int`, all other vectors and their operations, such as
`store!`, numeric literals, `cast`, the `bit-` operators, `Pointer.address` and `Pointer.at`, `process.slarp`, the commands `check`, `sigs`, `look`,
`eval` and `test`, `deftype`, generic data types, `match`, nested arrays, `Array.aset`, setters, parameters, `cond`, `when`, `and`, `or`, raw
pointers, inference, generic functions, closures, references inside data types, arrays and closures, drop functions (`implement drop`), `include`,
`include-safe`, `offer`, what safe code can reach, modules, sealed modules, macros, `show`, volatile access, `asm`, `export` and `std/`.

`tests/outside.slarp` checks that the compiler keeps volatile accesses, that C can call an exported function and load a shared library, and which
functions a program for a bare machine needs from outside. That list is also in `docs/freestanding.md`. The part with C is the only test that needs a
C compiler, `cc`.

`tests/authority.slarp` reads `std/` as text, so it does not see a name that a macro makes with `Symbol.concat`. The compiler does see it.

Nothing covers these:

- the message of a place that is never reached (`trap-never`)
- the colours and the indentation of `slarp editor` in an editor. `docs-test` only checks that each form has a colour. After a change to `src/editor.slarp`, open
  a file in Neovim, Vim and VS Code. `gg=G` in Vim has to change nothing in a file that `slarp fmt` made
- a full disk, or a system without room for a process, for `Files.write` and `Programs.output`
- the compiler's table limits in `check-room`. The one for nodes has cases in `tests/cases.slarp`
- the example of a kernel in `docs/freestanding.md` is only compiled. Boot it by hand after a change to it
- the smallest integer divided by -1 in trusted code. In safe code it stops the program, and `tests/safe.slarp` covers that
- a real Raspberry Pi 4. The tests run in the emulator, which shows no mistakes with caches and no late errors of devices. The kernel from Slarp's own
  back end never ran on one. `docs/os.md#on-a-real-raspberry-pi-4` says how to try that
- the V3D of a real Raspberry Pi 4. `gpu-test` runs its code in a program that stands in for it, and nothing starts it on a Pi
- a graphics card of AMD, Intel or NVIDIA. Vulkan is tested with the driver of Mesa that uses the processor, and Metal on Apple silicon
- `asm` for another processor than aarch64 and x86-64. The assembler knows no other
- a program that is too large for the tables of `src/native/`. The back end stops with a message
- 64-bit overflow
- platforms other than arm64 macOS, arm64 Linux, x86-64 Linux and x86-64 Windows. CI has no Mac, so macOS is only tested when you run the steps on one. There
  `tests/outside.slarp` also loads a shared library
- programs and libraries for a Mac with an Intel processor. `tests/libraries.slarp` reads such a library, and nothing runs one. After a change to
  `macho.slarp` or to the code for an x86-64, do that by hand on a Mac with Rosetta:
  `./slarp com x.slarp --target macos-x64 -o build/x && arch -x86_64 build/x`
