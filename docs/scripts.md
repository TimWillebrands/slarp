# Scripts

A script copies files, starts other programs and looks at what they say. Slarp has `std/script.slarp` for that, so that you need no
`sh`, make or Python next to it: the types are checked before anything runs, and nothing has to be installed but `slarp`.

```clojure
(include "std.slarp")
(include "script.slarp")

(defn main [argc argv]
  (let [args (Script.begin argc argv) folder (temp-folder)]
    (do (write-text [&folder "/a.txt"] &(str "carp\neel\n"))
        (write-text [&folder "/b.txt"] &(str "bream\n"))
        (foreach [file &(files-like [&folder "/*.txt"])]
          (say (Path.stem file) ": " (Array.length &(String.lines &(read-text file))) " lines"))
        0)))
```

```text
a: 2 lines
b: 1 lines
```

A script stops at the first thing that goes wrong, says what, and gives an exit code that is not 0. There is no `set -e` to forget.

## Begin

`main` takes the arguments of C, and `(Script.begin argc argv)` gives them as an `(Array (Array Byte))`, without the name of the script. It also
makes sure that a script that is stopped takes its programs and its temporary folders with it. Do this first.

| Form | Does |
| --- | --- |
| `(Script.name)` | The name of the script, without `.slarp` |
| `(Script.folder)` | The folder that it is in, wherever you start it from. `(go-to (Script.folder))` goes there |
| `(Script.system)` | `macos`, `linux` for an ARM processor, `linux-x64` or `windows-x64` |
| `(Script.argument &args 0 "all")` | An argument, or this if there are not so many |
| `(say "made " n " files")` | Writes a line to stdout. It takes any number of values, as [`str`](data-types.md#str) does |
| `(warn "no " &path)` | The same to stderr, with the name of the script in front |
| `(die "no " &path)` | The same, and stops the script with exit code 1 |
| `(add! text "a" n)` | Adds these parts to the end of a variable with a String |

## Paths

Where a form below takes a path, write a `"literal"`, `&text` for a String that you have, `text` for a reference to one, or `[&folder "/" n ".txt"]` for one that has parts.

| Form | Gives |
| --- | --- |
| `(is-there path)` `(is-file path)` `(is-folder path)` `(is-link path)` `(is-program path)` | A `Bool`. All but `is-link` follow a link. `is-program` says whether you can run it |
| `(size-of path)` `(time-of path)` | Bytes, and when it was last written, in microseconds since 1970. -1 if it is not there |
| `(whole-path path)` | From `/`, without links and `..`. `""` if it is not there |
| `(Path.name p)` `(Path.stem p)` `(Path.ending p)` `(Path.folder p)` | Of `a/b.tar.gz`: `b.tar.gz`, `b.tar`, `.gz` and `a`. These take a reference to a String, and only look at the text |
| `(Path.joined folder p)` | Where `p` leads from that folder: `a/c` for `../c` from `a/b` |
| `(Path.matches name pattern)` | Does it fit a pattern with `*`, `?`, `[a-z]` and `[!a-z]`? |

## Files and folders

Each of these stops the script if it fails.

| Form | Does |
| --- | --- |
| `(read-text path)` | What is in the file, as a String |
| `(write-text path &text)` | Creates or replaces it |
| `(copy-file from to)` `(copy-folder from to)` | With its mode. The new name is `to` itself, also if that is a folder |
| `(move from to)` | Also to another disk |
| `(remove path)` | A file, or a folder with all that is in it. It does not follow links. No error if it is not there |
| `(make-folder path)` | With the folders around it. No error if it is there |
| `(link-to target path)` | Makes `path` a link to `target`, instead of a link that was there |
| `(touch path)` | Makes it if it is not there, and gives it the time of now |
| `(list-folder path)` | The names in it, sorted |
| `(files-in path)` | The paths of all files in it and in its folders, sorted |
| `(folders-in path)` | The paths of all folders in it and in those, each in front of what is in it |
| `(files-like "src/*.c")` | The paths that fit, sorted. None is no error: you get an empty array |
| `(temp-folder)` | Makes an empty folder, that is gone when the script ends. `(temp-folder "build")` makes it in there |
| `(new-folder)` | The same, but it stays. For logs that you want to look at later |
| `(go-to path)` | Works in that folder from now on |

The module `File` has the functions behind them, that give a `Bool` or a `Maybe` instead: `(File.read &path)`. `File.set-mode` changes the
mode, and `File.link-of` says where a link goes. `Folder.files` takes a function that says which folders to skip.

## Programs

[Running programs](library.md#running-programs) says how to write a command, with `sh`, `run` and `pipe`. These come with it:

| Form | Does |
| --- | --- |
| `(must cc -c &file)` | Runs it, and stops the script with the same exit code if it fails |
| `(output-of git rev-parse HEAD)` | What it wrote to stdout, without the newlines at the end. Stops the script if it fails |
| `(has-program "cc")` | Is there a program with this name in `PATH`? |
| `(start sleep 60)` | Starts it and goes on. Its process id |
| `(Script.wait pid ms)` | Waits at most so many milliseconds. `(Maybe.Just code)`, or `Nothing` if it still runs |
| `(Script.stop pid)` | Asks it to stop, and stops it if it does not in five seconds |
| `(Script.is-running pid)` | A `Bool` |
| `(Script.processors)` | How many programs this computer runs at once |
| `(Script.each-apart n most f)` | Calls `(f 0)` up to `(f (- n 1))`, each in a process of its own, and `most` at once. Their exit codes. What `f` changes in memory is lost. Not on Windows |
| `(Script.texts-apart n most f)` | The same for an `f` that gives a text: an array of all the texts. If one stops the script, all stop |

Programs that you `start` stop with the script.

## Only for a while

These change something for their body alone. It is as before after that, whatever the body gives.

| Form | In the body |
| --- | --- |
| `(in-folder path body)` | The script works in that folder |
| `(with-env ["CC" "clang" "V" 1] body)` | These variables of the environment have these values |
| `(with-output path body)` | What it and its programs write to stdout and stderr goes to that file |
| `(all-to-stderr body)` | What goes to stdout goes to stderr. For a script whose output is an answer to another program |
| `(quietly body)` | All that goes to stdout and stderr is lost |
| `(with-input &text body)` | Its programs read that text on stdin |
| `(with-timeout 30 body)` | A program that takes longer than so many seconds is stopped, with exit code 142 |

`(env "HOME")` reads a variable of the environment, and `(env "CC" "cc")` has a value for when it is empty or not there, which can have `[parts]`. `(set-env "CC" "clang")` changes one
for the rest of the script.

`(Script.lock &path false)` holds a file until the script ends or `Script.unlock`, so that only one script at a time does something. It gives -1 if
another has it. With `true` it waits for that one. `(Script.share &path)`
holds it together with all others who share it, and waits only for one that has it alone.

`(now)` is the time in microseconds since 1970, and `(sleep 20)` does nothing for 20 milliseconds.

## Without slarp in your PATH

`#!/usr/bin/env slarp` needs `slarp` in the `PATH` of everybody who runs your script. A project that brings its own compiler can start its scripts with
these two lines instead, and the path from the script to that compiler:

```sh
#!/bin/sh
":" ; exec "$(dirname "$0")/../build/slarp" "$0" "$@"
```

For `sh` the second line starts Slarp. For Slarp it is a line to skip: after a first line with `#!` it skips a second one that starts with `":" ;`.
