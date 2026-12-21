🚩 Bandit Level 19 → Level 20

## Objective
In the home directory there is a **setuid binary** called `bandit20-do`. It lets me run a command as another user (`bandit20`). I had to use it to read the password for the next level, which is stored in a file that only `bandit20` can read.

## Key Concepts Covered
- **setuid:** A special permission bit. When a file with setuid is executed, the program runs with the permissions of the **file's owner**, not the person who ran it. The change is only for that running program, so it is temporary.
- **Reading permissions with `ls -al`:** The `s` in `-rwsr-x---` is in the place of the owner's `x`. It means the file is **executable and setuid** at the same time.
- **Real user vs effective user:** My real user stays `bandit19`. While the program runs, its **effective user (EUID)** is `bandit20`.
- **Testing with a safe command (`whoami`):** Checking who I am running as before running the real command.

## Step-by-Step Solution & Methodology

**1. Studying setuid first**
Before doing anything, I read about how setuid works. My understanding: it temporarily gives a user the permissions of the file's owner while the program runs. It only works when the file has the execute permission, and the `s` shows both are present.

**2. Looking at the file**
```
ls
ls -al
```
The home directory has one file, `bandit20-do`. Its permissions are:
```
-rwsr-x---  1  bandit20  bandit19
```
How I read it:
- Owner is `bandit20`, so the effective user will be `bandit20` when it runs.
- Group is `bandit19`, and the group has `r-x`, so I (in group `bandit19`) can execute it.
- Others have `---`, so nobody else can run it.

**3. Running it with no arguments**
```
./bandit20-do
```
It printed a help message: "Run a command as another user. Example: `./bandit20-do whoami`".

**4. Testing with `whoami`**
```
./bandit20-do whoami
```
The result was `bandit20`. This confirmed that the command runs as `bandit20`, not as me.

**5. Reading the password file**
The passwords for Bandit are stored in `/etc/bandit_pass/`, one file per user. Only that user can read their own file. So I ran `cat` through the binary:
```
./bandit20-do cat /etc/bandit_pass/bandit20
```
It printed the password for the next level. (Not posted here on purpose.)

## What I Learned
- setuid makes a program run with the **owner's** permissions, only while that program runs.
- The `s` in the permissions means setuid and execute together (a capital `S` would mean setuid without execute).
- Running a command through `bandit20-do` works because the **effective user** is `bandit20`, even though I am still `bandit19`.
- Checking with `whoami` first is a safe way to confirm what is happening.
- Group permissions decide who is allowed to run it. Here only the `bandit19` group can.

## Still unclear
- `whoami` shows the effective user. I want to learn how to see both the real and effective user (I think the `id` command shows this).
- How to find all the setuid files on a system (I think `find / -perm -4000 2>/dev/null`).

## Security Takeaway
setuid is powerful and dangerous. If a setuid program is owned by a high-privilege user (like `root`) and lets me run **any command**, like `bandit20-do` does, then anyone who can run it gets those privileges. That is a **privilege escalation** path. Defenders should audit setuid files regularly and only keep the ones that are really needed. This is the same idea as the Linux privilege escalation I practiced in TryHackMe's Operating System Security room, but here the door is a permission setting and not a weak password.
