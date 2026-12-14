🚩 Bandit Level 18 → Level 19

## Objective
The password for the next level is in a file called `readme` in the home directory. But someone modified `.bashrc` so that I get **logged out right after logging in with SSH**. I had to find a way to read the file without using the normal login shell.

## Key Concepts Covered
- **Reading the manual (`man ssh`):** The manual explains options and behavior, and it had the answer.
- **Running a remote command with SSH (`ssh user@host "command"`):** A command given at the end of the `ssh` line is executed on the remote machine instead of opening a login shell.
- **`.bashrc`:** A file that runs when a shell starts. Here, it was changed to log me out immediately.
- **Testing with a safe command first (`ls -al`):** Checking that the idea works before running the real command.

## Step-by-Step Solution & Methodology

**1. Reading the instructions and the note from the previous level**
The instructions say the password is in the `readme` file in the home directory, and that someone modified `.bashrc` to log me out when I log in with SSH. At the bottom of the Level 17 → 18 page there was a note: if I see `Byebye!` when logging in to `bandit18`, it is related to the next level.

**2. Trying a normal login (and seeing the problem)**
```
ssh -p 2220 bandit18@bandit.labs.overthewire.org
```
After entering the password, the Bandit welcome screen showed, but at the end it printed:

```
Byebye!
Connection to bandit.labs.overthewire.org closed.
```

The connection closed **before I could use the shell**, so I could not run `ls` or `cat` normally.

**3. Thinking about a way around it**
If I cannot use the shell after logging in, maybe I can **run the command at the same time as the SSH login**, before the shell is used. I wondered how to run a command on the remote host instead of using a login shell.

**4. Checking the manual**
```
man ssh
```
In the manual I found this idea: if a command is specified, it is executed on the remote host **instead of a login shell**. The command can have extra arguments, and they are sent to the server to be executed. So I can put a command inside the `ssh` line, and it should bypass the logout.

**5. Testing the idea with a safe command**
```
ssh bandit18@bandit.labs.overthewire.org -p 2220 "ls -al"
```
It worked. I saw the Bandit welcome screen, then the list of files with permissions, dates, and so on, based on the `ls -al` command I added.

**6. Reading the password file**
```
ssh bandit18@bandit.labs.overthewire.org -p 2220 "cat readme"
```
This printed the password for the next level.

## What I Learned
- `ssh user@host "command"` runs one command on the remote machine without opening an interactive shell.
- `-p 2220` is the port of the Bandit server (not the default port 22).
- Testing with a harmless command first (`ls -al`) before the real one is a good habit.
- The manual (`man`) often has the answer. I should check it before searching elsewhere.

## Security Takeaway
Running commands over SSH without a shell is common in automation and scripts, but attackers can use it too, so SSH logs should be monitored. It also shows that a restriction placed in `.bashrc` is a weak control, because it can be bypassed by specifying a command at login.
