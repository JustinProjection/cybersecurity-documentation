# TryHackMe: Windows CLI Basics

**Platform:** TryHackMe (Premium) | **Path:** Pre Security | **Date:** 2026-12-17

## Summary
Same idea as the Linux CLI room, but in the **Windows Command Prompt**. The task was to find a hidden file called `task_brief.txt` and read it.

## Commands I used

| Command | What it does | Linux equivalent |
|---|---|---|
| `dir` | List files and folders | `ls` |
| `dir /a` | List **all** items, including hidden | `ls -a` |
| `dir /a:h` | List **only** hidden items | |
| `dir /s <file>` | Search the current folder **and all subfolders** for the file | `find` |
| `cd <path>` | Move to a folder | `cd` |
| `type <file>` | Print what is inside a file | `cat` |
| `whoami` | Show which user I am | `whoami` |
| `hostname` | Show the computer name | `hostname` |

## What I did
1. `dir` to see what was in my folder (`C:\Users\Administrator`).

![dir output](images/windows-cli-01-dir.png)

2. `dir /a` to see everything including hidden folders. A hidden `.research` folder showed up, plus some Windows system items.

![dir /a output](images/windows-cli-02-dir-a.png)

3. `dir /a:h` to see only the hidden ones.

![dir /a:h output](images/windows-cli-03-dir-a-h.png)

4. `dir /s task_brief.txt` searched all subfolders and printed the folder that holds the file. I first tried `cd "220 task_brief.txt"` by mistake (I used the file size from the output as the name) and got "The system cannot find the path specified". After that I copied the real folder path from the `Directory of` line, used `cd` on it, and checked with `dir`.

![dir /s search and the cd mistake](images/windows-cli-04-dir-s-search.png)

5. `type task_brief.txt` printed the file. Then I ran `whoami`, `hostname`, and `systeminfo`.

![type command output](images/windows-cli-05-type-file.png)

*I covered the room's flag text in this screenshot.*

## What I learned
- `/a` is the flag for "show all", and `/s` means "include subfolders".
- The path I need is on the line that says `Directory of ...`. The numbers in the list are sizes, not names.
- Linux and Windows do the same jobs with different commands. I can map them to each other.

## Still unclear
- The `<JUNCTION>` entries (I think they are shortcuts to other folders, but I have not confirmed it).
- What most of the `systeminfo` output means.

## Security takeaway
- Hidden files are easy to find on **both** Linux and Windows.
- `whoami`, `hostname`, and `systeminfo` are common first commands after getting access to a machine, and also the ones a defender runs when investigating one.
- Attackers use hidden folders to hide tools or data, so spotting hidden items matters for a blue team too.
