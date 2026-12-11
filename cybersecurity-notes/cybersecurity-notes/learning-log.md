# Learning Log

## Dec 10, 2026

**What I did**
- Set up this GitHub repo.
- Finished the TryHackMe **Bash Scripting** room.
- Wrote two bash scripts on my Kali VM: `vote.sh` (input and if/else) and `hi.sh` (arrays).
- Studied **TCP vs UDP** and why DNS queries use UDP.
- Practiced **subnetting** (/10, /20, /29).

**What I learned**
- A bash script needs `#!/bin/bash` on top and `chmod +x` before I can run it with `./script.sh`.
- Error messages tell me exactly what is wrong. My typo `ageNotAllowed` showed up in the error, and that's how I found it.
- A script should not trust user input. When I typed letters as the age, my script gave a wrong result instead of rejecting it. This is the same idea behind many real attacks (like SQL injection).
- TCP is reliable but slower (handshake, ACKs, retransmission). UDP is fast but gives no guarantee.
- In subnetting, the broadcast address is the *last* address of a subnet, so it is `network + block size - 1`.

**What is still unclear / to improve**
- I keep forgetting the `-1` when computing the broadcast address.
- My `vote.sh` has no input validation yet.

**Next**
- Script for looping through common ports.
- Script that checks if a file exists.
- TryHackMe Pre Security room + writeup.
- Professor Messer 1.1 and 1.2.
