# TryHackMe: JavaScript Simple Demo

**Platform:** TryHackMe (Premium) | **Path:** Pre Security | **Date:** 2026-12-22

## Summary
The same "Guess the Number" game, but in **JavaScript**. This helped me compare two languages doing the same job.

## Variables
- `let` declares a variable that can change. It is the standard way nowadays.
- `const` is for values that are **fixed** and cannot be changed later (like the value of pi).

## How the random number is made
```js
const secret = Math.floor(Math.random() * 20) + 1;
```

| Step | What it does | Example |
|---|---|---|
| `Math.random()` | A random decimal from 0 (included) up to 1 (not included) | 0.232 |
| `* 20` | Stretches the range to 0 up to (almost) 20 | 4.64 |
| `Math.floor(...)` | Removes the decimal part and keeps the whole number | 4 |
| `+ 1` | Shifts 0-19 to **1-20** | 5 |

## `await`
`await rl.question(...)` tells the program: **wait here** until the user types an answer, then continue. Without it the program would not wait for the input.

## Python vs JavaScript (what I noticed)

| | Python | JavaScript |
|---|---|---|
| Variable | `secret = ...` | `const` / `let` |
| Loop | `while guess != secret:` | `while (guess !== secret)` |
| Else if | `elif` | `else if` |
| Convert text to number | `int(text)` | `parseInt(text, 10)` |
| Blocks | indentation | curly braces `{ }` |

## A bug I found by testing
The JavaScript version does **not** check if the input is a number, but the Python version does. I tested this with Node.js: if I type letters, `parseInt` gives `NaN` ("not a number"). Every comparison with `NaN` is false, so the program reaches the final `else` and prints **"You got it"**, even though the guess was wrong. The loop keeps going because `NaN !== secret` is true. So the message is misleading.

A fix would be to check `Number.isNaN(guess)` first and ask again.

## Still unclear
- How `await` and `async` really work inside (what a Promise is).
- Why the code uses `try / finally` and `rl.close()` (I think it closes the input properly even when something goes wrong).

## Security takeaway
- Missing input validation can make a program behave wrongly in ways the developer did not expect. This is the same lesson as the Python room, and it is behind many real vulnerabilities.
