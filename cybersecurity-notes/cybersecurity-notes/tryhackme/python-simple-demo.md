# TryHackMe: Python Simple Demo

**Platform:** TryHackMe (Premium) | **Path:** Pre Security | **Date:** 2026-12-22

## Summary
My first look at a Python program: a **"Guess the Number"** game. The computer picks a secret number from 1 to 20, and the player keeps guessing until they find it. I read the code and learned how loops and conditions work.

## The main parts of the code

| Part | What it does |
|---|---|
| `import random` | Brings in tools for picking random numbers |
| `random.randint(1, 20)` | Picks a random whole number from 1 to 20 (both ends included) and stores it as the secret |
| `while guess != secret:` | A **loop**. It repeats the code inside until the guess equals the secret |
| `input("Take a guess: ")` | Asks the user to type something. It always returns **text** (a string) |
| `text.isdigit()` | True only if all characters are digits |
| `int(text)` | Converts text to a number |
| `tries = tries + 1` | Adds 1 to the counter each time |
| `if / elif / else` | The **conditions**. They give hints: "Too low", "Too high", or "You got it" |

## What I learned
- **Loops (iteration):** a loop repeats code. Here it runs as many times as the player needs to guess correctly.
- **Conditional statements:** `if / elif / else` lets the program choose what to do based on the guess.
- `input()` returns text, so I must convert it with `int()` before comparing numbers.
- The program checks `isdigit()` first, so typing a letter does not crash it. It just asks again. This is **input validation**.

## Still unclear
- What happens if the user types a negative number or a decimal. (`isdigit()` would reject `-5` and `3.5`, so I think it prints the "whole number" message.)

## Security takeaway
- **Never trust user input.** The program checks the input before using it. Many security bugs (like SQL injection) happen because input is used without checking.
