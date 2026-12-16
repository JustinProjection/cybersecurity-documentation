# Learning Log

## Weekly review (Dec 7-11)

| Done this week | Still to do |
|---|---|
| GitHub repo live (README, notes, scripts, THM writeups) | Bandit 17-20 |
| 3 bash scripts: `vote.sh`, `hi.sh`, `ports.sh` | File-exists script |
| TryHackMe: Bash Scripting, Windows Basics | More Pre Security rooms |
| Notes: TCP vs UDP, subnetting | Professor Messer videos |
| Subnetting practice (octets 2, 3, 4) | Make `-1` a habit |

---

## Dec 10, 2026 (Thursday)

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

---
## Dec 11, 2026 (Friday)

**What I did**
- Fixed my GitHub repo structure (moved folders to the root and renamed the Bandit folder to `bandit`).
- Redid yesterday's subnetting problems and practiced two new ones.
- Wrote `ports.sh`, a script that loops through common ports and prints the service for each.
- Finished the TryHackMe **Windows Basics** room (writeup in `tryhackme/windows-basics.md`).

**What I learned**
- `#!/bin/bash` on the first line tells the system to run the file with bash.
- A `for` loop goes through each value in a list, one at a time. `do` starts the loop body and `done` ends it.
- `case $port in ... esac` compares the value against a list of patterns, like a chain of if / else if. Each branch ends with `;;`, and `esac` closes the whole case.
- `*)` is the default pattern, like `else`. It matches anything, so it must be the **last** one. Bash checks the patterns from top to bottom, and if `*)` were first it would match every port.
- `chmod +x ports.sh` gives permission to run the script with `./ports.sh`.
- Windows tools: Task Manager (processes, performance, users, details, services) and Windows Security (virus and threat protection, firewall, app and browser control, device security).

**What is still unclear / to improve**
- My unknown ports only print `unknown`, so I can't tell which port it was. Better: `echo "$port = unknown"`.
- I want to make `ports.sh` take ports as arguments instead of a fixed list.
- Subnetting: keep checking the `-1` in the broadcast address every time.

**Next**
- Mon: Bandit 17-18 + notes in `bandit/`.
- Tue: Professor Messer 1.1 and 1.2.
- Script: check if a file exists (`if [ -f "$1" ]`).

---

## Dec 14, 2026 (Monday)

**What I did**
- Finished Bandit Level 17 → 18 and Level 18 → 19.
- Wrote notes for both levels (in the `bandit` folder).
- Reviewed my `ports.sh` script: `for`, `case`, `*)`, `;;`, `done`, `esac`.

**What I learned**
- `diff file1 file2` compares two files line by line. The order matters: `<` is the first file, `>` is the second.
- `ssh user@host "command"` runs a command on the remote machine instead of opening a login shell. I found this in `man ssh` after the `.bashrc` logged me out.
- `*)` in a `case` must be last, because it matches anything. `;;` ends one branch, and `esac` ends the whole `case`.

**What is still unclear / to improve**
- Nothing big today. I still need to re-write my Level 16 → 17 notes in my own words.

**Next**
- Tue: Professor Messer 1.1 and 1.2.

  ---
  ## Dec 15, 2026 (Tuesday)

**What I did**
- Recalled Messer 1.1 and 1.2 (security controls, non-repudiation, zero trust).
- Watched Messer 1.4: Public Key Infrastructure and Certificates.
- Wrote notes on both videos and practiced ARP spoofing and ransomware (CIA mapping).

**What I learned**
- Symmetric uses one secret key. Asymmetric uses a key pair: the public key is shared, the private key stays secret.
- A CA is a trusted third party that signs certificates. The browser trusts a site because the certificate chains up to a Root CA already in its trust list.
- Certificate contents: serial number, version, signature algorithm, issuer, subject, validity dates, public key, extensions (format X.509).
- A self-signed certificate still encrypts traffic, but the identity cannot be verified, so browsers warn.
- Revocation is checked with CRL or OCSP, and OCSP stapling lets the server attach the answer.
- Non-repudiation: I cannot deny sending a message because it was signed with my private key.
- ARP spoofing sends fake ARP replies so the traffic passes through the attacker (MITM). It is different from MAC flooding.

**What is still unclear / to improve**
- Chain of trust (I mixed it up with key escrow). Now clear.
- Ransomware mainly hits Availability, not only Integrity.

**Next**
- Wed: rest.
- Thu: TLS handshake (4-5 steps from memory), 3 subnetting problems, file-exists script.

  ---

  # Learning Log

## Dec 16, 2026 (Wednesday)

**What I did**
- Finished four TryHackMe Pre Security rooms: **Computer Types**, **Client-Server Basics**, **Virtualisation Basics**, and **Cloud Computing Fundamentals**.
- Hands-on: investigated an email outage in a virtualised environment, checked hardware usage, and created three cloud virtual machines while watching the billing.
- Wrote my writeups for all of them in the `tryhackme` folder.

**What I learned**
- Not every computer has a keyboard or a screen. Many are embedded in smart devices.
- Client-server: a client sends a request, a server sends a response. DNS, ports, and protocols make that possible.
- Virtualisation lets one physical computer act like many. A hypervisor manages the virtual machines. Type 1 runs on the hardware (servers), Type 2 runs inside an OS (learning and testing, like my Kali VM).
- A container is a small isolated box for one app. A container image is the template used to create it.
- Cloud deployment models: public, private, hybrid. Service models: IaaS (I manage more), PaaS, SaaS (provider manages everything).
- In the cloud, bigger instances cost more, and stopping machines I don't need lowers the cost.

**What is still unclear / to improve**
- Difference between virtual machines and containers in more depth.
- How shared responsibility works for security in each cloud service model.

**Next**
- Thu: TLS handshake, subnetting (include `/9` and `/27`), file-exists script.

---
