# TryHackMe: Data Representation

**Platform:** TryHackMe (Premium) | **Path:** Pre Security | **Date:** 2026-12-22

## Summary
This room is about how a computer stores numbers and colors. A computer only understands **bits** (0 and 1). Bits can be grouped and written as **hexadecimal** digits, and I can use numbers to describe colors.

## What I learned
- A bit has two states, on and off (1 and 0).
- **RGB** is three colors: red, green, and blue. If each color is only on or off, that is 2 choices per color. The total is 2 x 2 x 2 = **8 possible colors**. (I first wrote it as "2 + 2 + 2", but it is multiplication, because every choice can combine with every other choice.)
- Bits can be grouped and written as **hexadecimal** digits. This is shorter and easier to read than a long line of 0s and 1s.
- Colors can be written as numbers, so a computer can store them.

## Still unclear
- How many bits are needed for one hex digit, and how to convert between binary and hex by hand. (I think one hex digit is 4 bits, so one byte is 2 hex digits. I will practice this.)
- Real screens use many more than 8 colors. I think each color gets 8 bits (0 to 255), but I need to confirm.

## Security takeaway
- Hex is used all over security work: file signatures, hashes, memory addresses, and packet data. Reading hex quickly is a basic skill for a SOC analyst.
