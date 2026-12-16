# ARP Spoofing

**Layer:** 2 (Data Link) | **Date:** 2026-12-15

## What ARP does
ARP (Address Resolution Protocol) maps an **IP address to a MAC address**, so devices on the same local network know where to send frames.

## How ARP spoofing works
The attacker sends **fake ARP replies** saying something like "the IP address of the router is at my MAC address." The victim believes it (ARP has no way to verify), so the traffic that should go to the router goes through the attacker instead.

Usually the fake replies are sent in **both directions** (to the victim and to the router), so the attacker sits in the middle of the whole conversation.

## Result
A **man-in-the-middle (MITM)** attack. The attacker can read the data and modify it before passing it on to the real destination. This hits **Confidentiality** and **Integrity** of the CIA triad.

## Not the same as MAC flooding

| | ARP spoofing | MAC flooding |
|---|---|---|
| What happens | Fake ARP replies | A huge number of frames with fake MAC addresses |
| Target | The ARP table of devices | The MAC table of the switch |
| Result | Traffic goes through the attacker (MITM) | The switch fills up and floods traffic to all ports |
| Layer | 2 | 2 |

## Defenses
| Defense | How it helps |
|---|---|
| Dynamic ARP Inspection (on the switch) | Checks ARP replies and drops fake ones |
| Static ARP entries | Can't be changed by a fake reply (for important devices) |
| HTTPS / VPN | Even if the traffic is seen, it is encrypted |
| Network segmentation | Smaller area of the network the attacker can reach |

## Note to self
I first mixed this up with MAC flooding. The key difference: ARP spoofing **lies about who owns an IP**, while MAC flooding **overloads the switch table**.
