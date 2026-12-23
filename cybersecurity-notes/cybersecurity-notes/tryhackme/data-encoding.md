# TryHackMe: Data Encoding

**Platform:** TryHackMe (Premium) | **Path:** Pre Security | **Date:** 2026-12-22

## Summary
A computer only knows 0s and 1s. It does not know what the letter `M` means. So engineers agreed on "rulebooks" that map numbers to characters. This room explains ASCII, why it was not enough, and what went wrong when people tried to fix it.

## ASCII
- In 1963 engineers made one of the first major rulebooks: **ASCII** (American Standard Code for Information Interchange).
- It gives a number from **0 to 127** to every English letter, digit, and punctuation mark.
- Codes **0 to 31 and code 127** are **control characters**. They are not letters, they are commands (like a new line).
- The letters follow a pattern, in alphabetical order:
  - Uppercase: `A` = 65, `B` = 66, `C` = 67, up to `Z` = 90
  - Lowercase: `a` = 97, `b` = 98, `c` = 99, and so on

## Why hexadecimal is used in security
Hex is easier to read than binary and helps avoid misreading long strings of 0s and 1s.

## The problem with ASCII
ASCII has only 128 slots, and they are for American (English) characters. There was no room for letters like Spanish `ñ`, French `é`, German `ü`, or Polish `ł`.

## The fix: expansion rulebooks
Engineers used the extra slots (128 to 255):
- **ISO-8859-1 (Latin-1):** Western Europe (Spanish, French, German, and others)
- **ISO-8859-2 (Latin-2):** Central and Eastern Europe (Polish, Czech, Hungarian, and others)

## The glitch
Both expansion packs use **the same extra slots for different letters**. If I write a Spanish word with `ñ` in Latin-1 and someone opens it with Latin-2, the computer looks up the number in the **wrong dictionary** and shows `ń` instead. I checked this: the number for `ñ` in Latin-1 is hex `F1`, and in Latin-2 the same `F1` is `ń`. The text gets scrambled.

This is the reason **UTF-8 / Unicode** was created: one big universal rulebook for every language and emoji.

## Still unclear
- How UTF-8 works. (Short answer I looked up, to verify later: Unicode gives every character one number, and UTF-8 is a way to store that number in 1 to 4 bytes. English letters still use 1 byte, same as ASCII. `ñ` uses 2 bytes, `€` uses 3 bytes, and an emoji uses 4 bytes.)

## Security takeaway
- A wrong encoding scrambles text. In security, the way a program decodes data matters. Attackers sometimes hide malicious input by encoding it in a different form so that filters do not recognize it.
- When I read logs or captured data, I should know which encoding it uses before I trust what I see.
