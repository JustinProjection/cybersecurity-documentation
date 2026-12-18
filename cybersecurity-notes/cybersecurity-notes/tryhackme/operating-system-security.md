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
6. **Guessed the passwords of the other users.** Two ways:
   - From outside: `ssh <user>@<IP>` and try one password at a time.
   - From inside a logged-in account: `su - <user>`. **`su`** means *substitute user* (switch user), and the **`-`** starts a fresh **login shell** as that user (their environment and home folder).

![Repeated su - linda attempts](images/os-security-02-su-linda-attempts.png)

![Repeated su - johnny attempts until one worked](images/os-security-03-su-johnny-attempts.png)

   Every wrong attempt printed `su: Authentication failure`. Those failures are exactly what a defender would see in the logs.

7. **Read the shell history as the new user.** `history` lists the commands the user typed before. One user had **typed a password into the terminal as if it were a command**, so it was saved in the history. The line right after a `su - root` attempt was that password.

![history output (I covered the line that has the password)](images/os-security-04-history.png)

8. **Became root.** `su - root` with that password gave me the highest privileges. The prompt changed from `$` to `#`, which is how I know I am root.

![su - root and ls /root (flag covered)](images/os-security-05-su-root.png)

*I covered the password and the flag in these screenshots on purpose. Posting them would spoil the room and would also show real credentials.*

## Linux privilege escalation: the big idea
I started as a normal user and ended up as root without any exploit. I only used **bad password habits**:
`sticky note` -> `reused password` -> `other users' accounts` -> `password in history` -> `root`.

## What I learned
- `ssh` is how I log in remotely, and the first connection asks me to trust the server's key.
- `su -` switches users and loads that user's own environment.
- `history` is a goldmine for an attacker, and also for a defender who wants to see what someone did.
- Weak, reused, or written-down passwords are enough to take over a whole system.
- The `$` and `#` prompts tell me whether I am a normal user or root.

## Still unclear
- What the SSH host-key fingerprint really protects against (I think it is a man-in-the-middle check, but I want to read more).
- How a real attacker would guess passwords faster than typing one by one (wordlists, brute force). I will learn that in a later room.
- Where failed `su` attempts are logged (I think `/var/log/auth.log`).

## Security takeaway (blue team view)
- **Never reuse passwords** and never write them on sticky notes. Use a password manager.
- **Never type a password in the command line.** It lands in `history`.
- Use **MFA** and lock accounts after repeated failures, so the guessing I did would be blocked.
- Disable direct root login and limit who can use `su` or `sudo`. That is **least privilege**.
- In a SOC, many `Authentication failure` lines followed by one success from the same source is a classic sign of a **password-guessing attack** and should raise an alert.
