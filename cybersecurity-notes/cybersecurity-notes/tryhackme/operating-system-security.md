# TryHackMe: Operating System Security (Breaking In)

**Platform:** TryHackMe (Premium) | **Path:** Pre Security | **Date:** 2026-12-17

## Summary
My first "hacking" lab. I played the attacker against a Linux lab machine that TryHackMe provides, from the **AttackBox** (a browser-based attacker machine). The scenario: we were hired to test a company's security. At the client's office we saw a sticky note near a screen with two words on it, a username and a password-looking word. I tested whether it was a real login.

> This was done only inside TryHackMe's own lab. I never run this on systems I do not have permission to test.

## The attack chain, step by step

1. **Started two machines:** the AttackBox (my attacker terminal) and the target lab machine.
2. **Tried the sticky-note login over SSH.** `ssh <user>@<target IP>` opens a secure remote shell. The first time, SSH said it could not verify the host and asked me to confirm. I typed `yes`, which saved the host key. The password from the sticky note worked.

![SSH login to the target](images/os-security-01-ssh-login.png)

3. **Checked who I am** with `whoami`, then `ls` to list the files in the home folder.
4. **Found files with sensitive content.** A file holding a password, plus a note about **password reuse**. The lesson in the note: if a password is reused across services, one breach exposes everything.
5. **Found the other users.** `ls /home` shows one folder per user account. In a real job, usernames come from a login page, an email signature, a staff directory, or a conversation with the client.
6. **Guessed the passwords of the other users using a list of common passwords.** The room pointed me to the [NCSC list of the 100,000 most common passwords](https://www.ncsc.gov.uk/blog-post/passwords-passwords-everywhere), a table made by the UK National Cyber Security Centre from passwords that showed up in real data breaches. TryHackMe gave me the top 20 of that table, and I tried them one by one for each user. This works because many people choose a password that is on that list. I will not write which one worked here.

   I can log in as the other users in two ways:
   - From outside: `ssh <user>@<IP>` and try one password at a time.
   - From inside a logged-in account: `su - <user>`. **`su`** means *substitute user* (switch user), and the **`-`** starts a fresh **login shell** as that user (their environment and home folder).

![Repeated su - linda attempts](images/os-security-02-su-linda-attempts.png)

![Repeated su - johnny attempts until one worked](images/os-security-03-su-johnny-attempts.png)

   Every wrong attempt printed `su: Authentication failure`. Those failures are exactly what a defender would see in the logs.

7. **Read the shell history as Johnny.** `history` lists the commands a user typed before. In Johnny's history I saw this pattern:
   - line 7: `su - root` (he tried to become root)
   - line 8: **something that is not a command** (it was the root password)
   - line 9: `su - root` again

   What happened: when `su - root` asks for a password, the typing is hidden and is not saved. But Johnny typed the password at the normal prompt by mistake, so the shell saved it as if it were a command. Then he ran `su - root` again and entered the password correctly. Because it was stored in `history`, I could read it. The commands after line 9 (`whoami`, `ls`) are him checking that he was now root.

![history output (I covered the line that has the password)](images/os-security-04-history.png)

8. **Became root.** `su - root` with the password I found in the history gave me the highest privileges. The prompt changed from `$` to `#`, which is how I know I am root.

![su - root and ls /root (flag covered)](images/os-security-05-su-root.png)

*I covered the password and the flag in these screenshots on purpose. Posting them would spoil the room and would also show real credentials.*

## Linux privilege escalation: the big idea
I started as a normal user and ended up as root without any exploit. I only used **bad password habits**:
`sticky note` -> `reused password` -> `other users' accounts` -> `password in history` -> `root`.

## What I learned
- `ssh` is how I log in remotely, and the first connection asks me to trust the server's key.
- `su -` switches users and loads that user's own environment.
- `history` is a goldmine for an attacker, and also for a defender who wants to see what someone did.
- A common password can be guessed from a public list in minutes.
- Weak, reused, or written-down passwords are enough to take over a whole system.
- The `$` and `#` prompts tell me whether I am a normal user or root.

## Still unclear
- What the SSH host-key fingerprint really protects against (I think it is a man-in-the-middle check, but I want to read more).
- I guessed the top 20 by hand. A real attacker automates this with a bigger wordlist (the full list has 100,000), and I want to learn the tools for that in a later room.
- Where failed `su` attempts are logged (I think `/var/log/auth.log`).

## Security takeaway (blue team view)
- **Do not use a common password.** If it is in the NCSC top 100,000, a guessing attack finds it fast, even by hand.
- **Never reuse passwords** and never write them on sticky notes. Use a password manager.
- **Never type a password in the command line.** It lands in `history`.
- Use **MFA** and lock accounts after repeated failures, so the guessing I did would be blocked.
- Disable direct root login and limit who can use `su` or `sudo`. That is **least privilege**.
- In a SOC, many `Authentication failure` lines followed by one success from the same source is a classic sign of a **password-guessing attack** and should raise an alert.
