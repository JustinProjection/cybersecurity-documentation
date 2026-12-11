# Bash Scripts

Small scripts I wrote while learning bash, tested on a Kali Linux VM.

| Script | What it does | Concepts |
|---|---|---|
| `vote.sh` | Asks for name, barangay, and age, then says if the person is eligible to vote (18+) | `read`, variables, `if / else`, comparison |
| `hi.sh` | Prints an array, removes one item, then sets a new value | arrays, `unset`, indexes |

## How to run

```bash
chmod +x vote.sh
./vote.sh
```

## Known limitations (things I want to improve)
- `vote.sh` does not check if the age is a number. If I type letters, it prints a wrong message.
- No loop yet to ask again after invalid input.

## Planned scripts
- Loop through common ports and print what service each one is.
- Check if a file given as an argument exists.
