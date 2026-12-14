🚩 Bandit Level 17 → Level 18

## Objective
Find the password for the next level. There are two files in the home directory, `passwords.old` and `passwords.new`. The password is in `passwords.new`, and it is the **only line that changed** between the two files.

## Key Concepts Covered
- **Reading the instructions first (Bandit level page):** The wording of the task gives hints about which command to use.
- **Listing and viewing files (`ls`, `cat`):** `ls` shows what is inside the home directory. `cat` displays the content of a file.
- **Comparing files (`diff`):** Compares two files line by line and shows only the lines that are different.

## Step-by-Step Solution & Methodology

**1. Reading the level instructions**
Before touching the terminal, I read the instructions for this level on the Bandit website, so I knew exactly what I was looking for.

**2. Logging in to the level**
I connected to the level using SSH:

```
ssh bandit17@bandit.labs.overthewire.org -p 2220
```

**3. Checking the files in the home directory**
I used `ls` to see what was inside the home directory. I saw the two files from the instructions: `passwords.old` and `passwords.new`.

**4. Trying `cat` (and why it was not enough)**
Out of curiosity, I used `cat` on both files to see their content. `cat` prints everything inside a file, but there were too many lines, so I could not find the changed line by eye.

**5. Using `diff` to find the difference**
I went back to the instructions. Since only one line changed between the two files, I needed a command that **compares two files**. That is `diff`:

```
diff passwords.old passwords.new
```

`diff` showed the lines that were different in each file:
- Lines starting with `<` are from the **first** file (`passwords.old`).
- Lines starting with `>` are from the **second** file (`passwords.new`).

The password is the line from `passwords.new` (the `>` line). I used it to log in to the next level.

## What I Learned
- `cat` is fine for small files, but for comparing big files a dedicated tool like `diff` is better.
- The order of the files in `diff` matters, because it decides which side is `<` and which is `>`.
- A sentence like "the only line that has been changed" in the instructions points straight to the right command.

## Remember for the next level
The level page has a note: if I see `Byebye!` when logging in to `bandit18`, it is related to the next level (bandit19).

## Security Takeaway
Comparing files to find what changed is also used in real security work, for example to check if a configuration or system file was modified (file integrity checking).
