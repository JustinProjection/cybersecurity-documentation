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
## Dec 17, 2026 (Thursday)

**What I did**
- Started **TryHackMe Premium** at 8 AM and finished three rooms: **Linux CLI Basics**, **Windows CLI Basics**, and **Operating System Security** (my first hands-on hacking lab). Writeups with screenshots are in `tryhackme/`.
- Practiced subnetting: `/9` (octet 2), `/27` (octet 4), and `/18` (octet 3).
- Wrote the TLS handshake from memory, then checked and corrected it (notes in `notes/tls-handshake.md`).

**What I learned**
- Linux: `ls -al` shows hidden files, `find ~ -name <file>` searches inside hidden folders too, `uname -a` and `df -h` give system and disk info. A dot at the start of a name means hidden.
- Windows: `dir /a` shows hidden items, `dir /s <file>` searches subfolders, `type` prints a file (like `cat`).
- Linux privilege escalation without any exploit: a reused password led to other accounts, `su -` switches users, and `history` showed a password that a user typed by mistake. That gave me root. Bad password habits are enough.
- TLS handshake: ClientHello, ServerHello, the server sends its certificate, the client validates it, the client sends an encrypted premaster secret, both compute the session key, then the data is encrypted with symmetric encryption.
- The server shows a digital **certificate** (not a digital signature). It holds the server's public key and is signed by a CA.
- Asymmetric is heavy on computation, so it is used for small jobs (key exchange, signatures). Symmetric is used for bulk data because it is faster.
- An expired or self-signed certificate makes the browser warn, because the server's identity cannot be verified. Clicking "Proceed anyway" is risky because of MITM.
- Subnetting: the `-1` in the broadcast address is now a habit. The `+1` and `-1` for the usable range apply to the **last octet only**, even when the split is in octet 2 or 3.

**What is still unclear / to improve**
- How attackers guess passwords faster than by hand (wordlists, brute force), and where failed `su` attempts are logged.
- I made the +1/-1 mistake again on `172.19.145.60 /18` (I changed the third octet). Keep it to the last octet.
- How Diffie-Hellman works in TLS 1.3.

**Next**
- Fri: TryHackMe room + writeup, weekly review.
- File-exists script (`if [ -f "$1" ]`).
- Drill: `172.28.200.35 /20`.



## Dec 18, 2026 (Friday)

**What I did**
- Wrote `fileexists.sh` on my Kali VM: it checks if a file exists, and shows a usage message when no filename is given. Then I made **version 2**: added `-d` so folders like `/tmp` are detected, and `exit 1` so the script reports failure. Tested 5 cases. Notes and screenshots are in `bash-scripts/fileexists.md`.
- Solved the subnetting drill `172.28.200.35 /20`. Network `172.28.192.0`, broadcast `172.28.207.255`, usable `172.28.192.1` to `172.28.207.254`.
- Completed the Operating System Security writeup: how I guessed passwords with the NCSC common passwords list, and how I found the root password in Johnny's `history`.

**What I learned**
- `$1` is the first argument, `-z` checks for empty input, `-f` checks for a regular file, and `-d` checks for a folder. `elif` lets me test several conditions in order.
- `exit 1` means the script failed, and `exit 0` means success.
- Checking for empty input first makes a script safe to run.
- `-f` is for files and `-d` is for folders. `exit 1` tells other programs the script failed. Bash is case-sensitive, so `Fi` instead of `fi` is a syntax error.
- On `/20`, the block size is 16 in the third octet, and the `+1` / `-1` for the usable range goes only on the last octet.
- A password typed at the normal prompt is saved in `history`, while a password typed at a `su` prompt is not.

**What is still unclear / to improve**
- Next for the script: check many names with `$@`, and try `-r` and `-w`.
- I typed `Fi` with a capital letter in my notes. It must be lowercase `fi`, or bash gives a syntax error.
- I first wrote the wrong third octet in the usable range again, and caught it as a typo. Check the last octet only.

**Next**
- Weekly review, then Bandit 19 to 20 next week.
- Extra drill: `10.99.77.200 /19`.

---

## Dec 21, 2026 (Monday)

**What I did**
- Bandit Level 19 to 20: used the setuid binary `bandit20-do` to run a command as `bandit20`. Notes are in `bandit/levels/level19-to-20.md`.

**What I learned**
- setuid makes a program run with the file owner's permissions, only while it runs. The `s` in `-rwsr-x---` means setuid and execute together.
- Real user stays the same (`bandit19`), but the effective user (EUID) is `bandit20`. That is why `whoami` showed `bandit20`.
- The group permission (`r-x`) decides who can run it. Others have `---`.

**What is still unclear / to improve**
- How to see real and effective user (`id`?) and how to find all setuid files (`find / -perm -4000`?).

---
## Dec 22, 2026 (Tuesday)

**What I did**
- Finished 5 TryHackMe rooms: **Data Representation**, **Data Encoding**, **Python Simple Demo**, **JavaScript Simple Demo**, and **Database and SQL Basics**. Writeups are in `tryhackme/`.

**What I learned**
- Computers store everything as bits. Hex is a shorter way to write them. 3 colors with on/off states give 2 x 2 x 2 = 8 colors.
- ASCII maps numbers 0 to 127 to characters (`A` = 65, `a` = 97). Codes 0 to 31 and 127 are control characters.
- Latin-1 and Latin-2 reuse the same slots (128 to 255) for different letters, so opening a file with the wrong encoding scrambles the text. UTF-8 fixes this with one universal rulebook.
- Python and JavaScript both use loops and `if / else` to run the Guess the Number game. `random.randint(1, 20)` in Python and `Math.floor(Math.random() * 20) + 1` in JavaScript give a number from 1 to 20.
- `let` is a variable that can change, `const` is fixed. `await` waits for the user's input.
- I tested the JavaScript game and found that typing letters gives `NaN` and a wrong "You got it" message, because there is no input check. The Python version checks with `isdigit()`.
- A database is made of tables. Columns describe the type of data and each row is one complete record.

**What is still unclear / to improve**
- How UTF-8 stores characters in 1 to 4 bytes.
- How `await` and Promises work inside.
- The SQL commands (to add to the database notes).

**Next**
- Professor Messer 1.4 videos and notes.

---

## Dec 23, 2026 (Wednesday)

**What I did**
- Finished 3 TryHackMe networking rooms: **What is Networking?**, **Intro to LAN**, and **OSI Model**. Writeups are in `tryhackme/`.
- Moved Professor Messer to a side quest. My core schedule is now TryHackMe, Bandit, and scripting.

**What I learned**
- The ISP gives the **public** IP. The router gives the **private** IPs (DHCP) and uses NAT so all my devices share one public IP.
- Tim Berners-Lee invented the **Web (WWW)**, not the Internet.
- An IP address is logical and can change. A MAC address is physical (12 hex characters, the first half is the vendor).
- Topologies: star (most common), bus, ring. A switch sends data only to the right device, a router connects different networks.
- ARP maps IP to MAC with a request and a reply. DHCP gives an IP in 4 steps (DORA).
- The OSI model has 7 layers, and each layer adds a header (encapsulation).

**What is still unclear / to improve**
- How a switch learns which device is on which port.
- How NAT tracks which device asked for which reply.
- OSI vs the TCP/IP model.

**Next**
- Thursday: bash script + 3 subnetting problems + ports. Dec 24 and 25: rest.

---


## Dec 29, 2026 (Tuesday)

**What I did**
- Finished the **DNS in Detail** room and started **HTTP in Detail** (54% when I stopped). Writeups are in `tryhackme/`.
- Came back after the Christmas break (Dec 24 to 28).

**What I learned**
- DNS turns a domain name into an IP address. The hierarchy goes root, TLD, second-level domain, then subdomain. A name can be at most 253 characters, and each part at most 63.
- Record types: A (IPv4), AAAA (IPv6), CNAME (alias), MX (mail servers + priority), TXT (text, used for security checks).
- A DNS request goes: my cache, recursive resolver, root server, TLD server, authoritative server. Every answer is cached and has a TTL.
- HTTP is the set of rules between a browser and a web server, and HTTPS is the encrypted version. A URL has scheme, user, host, port, path, query string, and fragment.
- GET reads, POST sends or creates, PUT updates, DELETE removes. Status codes: 2xx success, 3xx redirect, 4xx client error, 5xx server error.
- 401 means I must log in, and 403 means I am not allowed even if logged in.

**What is still unclear / to improve**
- NS, PTR, and SRV records, and how to use `nslookup` and `dig`.
- Cookies and how a raw HTTP request and response look.

**Next**
- Finish HTTP in Detail (cookies), then Bandit 20 to 21, and the subnetting `/22` drill.

---
## Dec 30, 2026 (Wednesday)

**What I did**
- Finished the **HTTP in Detail** room (100%). I checked the progress bar on TryHackMe to confirm. The writeup is `tryhackme/http-in-detail.md`.
- Finished the **How Websites Work** room. The writeup is `tryhackme/how-websites-work.md`.
- Added the cookies section to the HTTP in Detail notes.
- Ran `nslookup` and `dig` on my phone (Termux) to see a real DNS answer: the resolver was 8.8.8.8, the answer was non-authoritative (from cache), and the A record had a TTL counting down in seconds.

**What I learned**
- `Non-authoritative answer` means the answer came from the resolver's cache and not from the authoritative server.
- In `dig`, the number after the name in the answer section is the TTL left, in seconds. DNS uses UDP on port 53.
- DNS TTL (seconds in the cache) and IP TTL (hops for a packet) are two different things.
- A website has a front end (HTML for structure, CSS for style, JavaScript for interactivity) and a back end (the server). Around the web server there can be a load balancer, a CDN, a database, and a WAF.
- 401 means I must log in first, and 403 means I am not allowed even if I am logged in.
- A cookie is small data the browser keeps for a site. The server sets it with `Set-Cookie` and the browser sends it back with `Cookie`. A session ID in a cookie is how I stay logged in. A cookie is not a cache.

**What is still unclear / to improve**
- Cookie flags (`HttpOnly`, `Secure`, `SameSite`) and how to see cookies in the browser.
- `dig +trace` to see root, TLD, and authoritative servers.

**Next**
- Bandit 20 to 21 and the subnetting `/22` drill.

---
