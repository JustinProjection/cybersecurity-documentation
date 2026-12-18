# TryHackMe: Linux CLI Basics

**Platform:** TryHackMe (Premium) | **Path:** Pre Security | **Date:** 2026-12-17

## Summary
My first room using the Linux **terminal**. The terminal is a text-based way to control a Linux system. Instead of clicking, I type commands that tell the computer exactly what to do. The mission was to find hidden files and collect basic system information.

## Commands I used

| Command | What it does |
|---|---|
| `ls` | List the files in the current folder |
| `ls -al` | List everything, including **hidden** files (names that start with a dot) |
| `find ~ -name <file>` | Search my home folder (and the folders inside it) for a file by name |
| `cd <path>` | Move to a folder |
| `cat <file>` | Print what is inside a file |
| `uname -a` | Show system info (kernel, architecture, platform) |
| `df -h` | Show disk usage in a human-readable format |

## What I did

**Mission 1: find `mission_brief.txt`**
1. `ls`, then `ls -al` to see the hidden items too.
2. `find ~ -name mission_brief.txt` printed the full path. The path went through a `.research` folder. The **dot at the start** means the folder is hidden, which is why a normal `ls` did not show it.
3. `cd` into that folder, `ls` to confirm the file was there, then `cat` to read it.

![Finding a hidden file with find, cd, ls, and cat](images/linux-cli-01-find-hidden-file.png)

I made a small mistake here. I typed the wrong path first and got `No such file or directory`, and I misspelled the filename in `ls` once. Reading the error message told me exactly what was wrong, so I fixed it. Typos in paths are normal. Tab completion would help.

**Mini challenge: find `day1_report.txt`**
Same pattern, but this time without step-by-step help: `find`, `cd` to the folder, `cat`. Then I ran `uname -a` and `df -h` to gather system info.

![Mini challenge, uname -a and df -h](images/linux-cli-02-challenge-uname-df.png)

*I covered the room's flag text in these screenshots.*

## What I learned
- `find` also looks inside hidden folders, so I do not need to open folders one by one.
- A dot at the start of a name means hidden. `ls -al` shows it, plain `ls` does not.
- `uname -a` and `df -h` are the first commands for "what machine am I on and how full is it".
- Error messages tell me what went wrong, so I should read them before retrying.

## Still unclear
- The other `find` options (search by size, by date, by owner).
- How to read all the columns of `df -h` (what the `tmpfs` rows mean).

## Security takeaway
- **Hidden does not mean secure.** Anyone with a terminal can see hidden files with `ls -al` or `find`.
- When I investigate a machine, these basics (who am I, what system is this, where are files) are the first steps in both a SOC investigation and a pentest.
- A **SOC analyst** also needs to move around Linux servers fast to read logs, and that is exactly the skill practiced here.
