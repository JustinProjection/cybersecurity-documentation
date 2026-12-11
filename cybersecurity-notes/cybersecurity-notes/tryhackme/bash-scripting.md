# TryHackMe: Bash Scripting

**Platform:** TryHackMe | **Difficulty:** Easy | **Date:** 2026-12-10
**Type:** Walkthrough room (free)

## Summary
A beginner room about the basics of bash scripting: syntax, variables, parameters, arrays, and conditionals. The goal is to be able to write small scripts that automate things in the terminal.

## Key concepts (in my own words)
- **Shebang (`#!/bin/bash`)**: the first line of the script. It tells the system to run the file with bash.
- **Variables**: store a value, for example `name="Justin"`, and use it later with `$name`.
- **Parameters / arguments**: values I give when running the script (`./script.sh Alex`). Inside the script, the first is `$1`.
- **Arrays**: a list of values, for example `num=('one' 'two' 'three')`. `${num[@]}` shows all items.
- **Conditionals**: `if / else` lets the script make decisions, for example checking if a number is greater than or equal to another.
- **Making a script executable**: `chmod +x script.sh`, then run it with `./script.sh`.
- **Debug mode**: `bash -x ./script.sh` shows each step as it runs, which helps find mistakes.

## What I did
1. Followed the room and tried the examples in my own Kali VM terminal.
2. Wrote my own script, `vote.sh`, that asks for a name, barangay, and age, then checks if the person is old enough to vote.
3. Wrote `hi.sh` to practice arrays: print all items, remove one with `unset`, then set a new value at that index.
4. Ran each script many times with different inputs, including wrong ones, to see what breaks.

## Problems I ran into
- A typo in a variable name (`ageNotAllowed`) caused `integer expected` and `command not found` errors. I found it by reading the error message and the line number.
- I typed `chomd` instead of `chmod`. The terminal suggested the right command.
- When I entered letters as the age, the script printed a wrong message instead of rejecting the input.

## What I learned
- Reading error messages carefully saves a lot of time.
- Small scripts can automate repeated tasks, which is useful for security work like log checking and simple recon.
- Input should always be checked before being used.

## Security takeaway
Scripts and programs that accept input without checking it can be abused. Input validation is a basic defense, and the same principle applies to web apps (for example, preventing SQL injection).

## Next steps
- Add input validation to `vote.sh`.
- Write a script that loops through common ports and prints the service for each.
- Write a script that checks if a file exists.
