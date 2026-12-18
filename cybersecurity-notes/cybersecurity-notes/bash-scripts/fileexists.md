# fileexists.sh

A script that checks if a file or folder exists. I give it a name, and it prints whether it exists or not. If I give it nothing, it shows how to use it.

I made two versions:
- **Version 1:** checks files only.
- **Version 2:** also checks folders, and exits with an error code when something is wrong.

## How I built it

1. Created the file with `nano fileexists.sh`.
2. First line is `#!/bin/bash` (the shebang). It tells the system which program runs the script.
3. Wrote the logic with `if / elif / else` (this is version 2):

```bash
if [ -z "$1" ]; then
    echo "| REQUIRED FILENAME INPUTS              |"
    echo " Usage: ./fileexists.sh <filename>"
    exit 1
elif [ -f "$1" ]; then
    echo "FILE: $1 Exists (regular file)"
elif [ -d "$1" ]; then
    echo "FOLDER: $1 Exists (directory)"
else
    echo "FILE: $1 not found"
    exit 1
fi
```

4. Made it executable with `chmod +x fileexists.sh`.
5. Made a test file with `touch fileTest.txt` (`touch` creates an empty file if it does not exist).

## How each part works

| Part | Meaning |
|---|---|
| `$1` | The first argument I type after the script name |
| `-z "$1"` | True if `$1` is **empty**, meaning I did not give a name |
| `-f "$1"` | True if a **regular file** with that name exists |
| `-d "$1"` | True if a **directory** (folder) with that name exists |
| `then` | Runs the lines below if the condition above is true |
| `elif` | "Else if". It is checked only if the earlier conditions were false |
| `else` | Runs when none of the conditions above were true |
| `exit 1` | Stops the script and tells whoever ran it that it failed |
| `fi` | Ends the `if` block |

**Why check for empty input first?** So the script runs safely. If I forget the name, it tells me how to use it instead of printing a confusing "not found".

**What `exit 1` does:** the script returns a failure code when the input is missing or the file is not found. Another script or program can read this code and know that something went wrong. `0` means success.

**Why I added `-d`:** version 1 said `not found` for a folder like `/tmp` because `-f` only checks regular files. Version 2 checks folders too.

## Tests (on my Kali VM)

| Command | Result | Exit code |
|---|---|---|
| `./fileexists.sh` | Shows the usage message | 1 |
| `./fileexists.sh fileTest.txt` | `FILE: fileTest.txt Exists (regular file)` | 0 |
| `./fileexists.sh testFile.txt` | `FILE: testFile.txt not found` (the real file is `fileTest.txt`, so this name does not exist) | 1 |
| `./fileexists.sh /etc/passwd` | Exists (regular file) | 0 |
| `./fileexists.sh /tmp` | `FOLDER: /tmp Exists (directory)` | 0 |

**Version 1 screenshots** (these show the older output, without the "(regular file)" text):

![Run with no argument](images/v1-fileexists-01-no-argument.png)

![Run with a file that exists](images/v1-fileexists-02-file-exists.png)

![Run with a file that does not exist](images/v1-fileexists-03-file-not-found.png)

![Run with /etc/passwd](images/v1-fileexists-04-etc-passwd.png)

**Version 2 screenshot:** with a folder (`/tmp`), the script now recognizes it as a directory.

![Run with the /tmp folder](images/v2-fileexists-05-folder-tmp.png)

## What I learned
- `$1` is the first argument, so I can give input in the command itself.
- Checking for empty input first makes a script safer.
- `elif` lets me test more than one condition in order.
- `-f` is for files and `-d` is for folders. They are different tests.
- `exit 1` lets other programs know that my script failed.

## Mistakes I made along the way
- In my notes I once wrote `Fi` with a capital F at the end of the code. Bash is **case-sensitive**, so it must be lowercase `fi`, or the script gives a syntax error.
- I tested `testFile.txt` while the real file was `fileTest.txt`. A small typo in the name gives `not found`.

## Still unclear
- How to read the exit code myself (I think it is `echo $?` right after the script runs).
- Later: take many filenames with `$@` and check each one in a loop.

## Security takeaway
- SOC analysts and admins check that log and config files exist before reading them. A script that does this saves time and avoids errors.
- Checking input first is **input validation**, the same idea behind many security bugs when it is skipped.
- Exit codes matter in automation. A script that quietly returns success when it failed can hide a problem.
