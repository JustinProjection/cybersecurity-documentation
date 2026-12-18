# Bash Scripts

Small scripts I wrote while learning bash, tested on a Kali Linux VM.


| Script | What it does | Concepts |
|---|---|---|
| `vote.sh` | Asks for name, barangay, and age, then says if the person is eligible to vote (18+) | `read`, variables, `if / else`, comparison |
| `hi.sh` | Prints an array, removes one item, then sets a new value | arrays, `unset`, indexes |
| `fileexists.sh` | Checks if a file or folder given as an argument exists, and shows usage if there is no argument ([details](fileexists.md)) | `$1`, `-z`, `-f`, `-d`, `exit 1`, `if / elif / else` |
| `ports.sh` | Loops through common ports and prints the service for each (unknown ports are labeled) | `for` loop, `case`, default pattern `*)` |

## How to run

```bash
chmod +x ports.sh
./ports.sh
```

Expected output of `ports.sh`:

```
22 = SSH
25 = SMTP
53 = DNS
80 = HTTP
443 = HTTPS
445 = SMB
3389 = RDP
8080 = unknown
```

## Known limitations (things I want to improve)
- `vote.sh` does not check if the age is a number. If I type letters, it prints a wrong message.
- `ports.sh` has a fixed list of ports. Later I want it to take ports as arguments (`$@`).

## Planned scripts
- Check if a file given as an argument exists (`if [ -f "$1" ]`).
- Ping a list of IPs and show which are up.
