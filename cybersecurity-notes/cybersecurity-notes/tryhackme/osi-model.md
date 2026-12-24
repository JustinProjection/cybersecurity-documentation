# TryHackMe: OSI Model

**Platform:** TryHackMe (Premium) | **Path:** Pre Security | **Date:** 2026-12-23

## Summary
The **OSI model** (Open Systems Interconnection) is a framework that explains how data is sent, received, and understood on a network. It has **7 layers**. When data goes down the layers to be sent, each layer adds its own header. This is called **encapsulation**. The receiver removes them in reverse order (de-encapsulation).

## The 7 layers (top to bottom)

| # | Layer | What it does in my words | Examples | Data unit |
|---|---|---|---|---|
| 7 | **Application** | The layer the user interacts with. Rules for how apps send and receive data | HTTP, FTP, DNS, SMTP | Data |
| 6 | **Presentation** | Makes sure data is in a standard format, no matter how each software works (translation, encryption) | TLS, JPEG | Data |
| 5 | **Session** | Creates and keeps the connection (session) between two computers while it is active | | Data |
| 4 | **Transport** | Reliable or unreliable delivery between devices | TCP, UDP | Segment / Datagram |
| 3 | **Network** | Routing and finding the best path. Uses IP addresses | IP, OSPF, RIP | Packet |
| 2 | **Data Link** | Physical addressing. Adds the MAC address of the receiving device (NIC) | Ethernet, ARP | Frame |
| 1 | **Physical** | The hardware. Data travels as electrical signals (1s and 0s) | Cables, Wi-Fi | Bits |

## How the network layer chooses a path
- Which path is the **shortest** (fewest devices)?
- Which is the most **reliable** (fewer lost packets before)?
- Which has the **faster** connection (fibre is faster than copper)?

## Memory trick
Top to bottom: **A**ll **P**eople **S**eem **T**o **N**eed **D**ata **P**rocessing. Bottom to top: **P**lease **D**o **N**ot **T**hrow **S**ausage **P**izza **A**way.

## Still unclear
- Where TLS really sits (some say layer 6, some say between 4 and 7).
- How the OSI model compares to the TCP/IP model that is used in real networks.

## Security takeaway
- Attacks happen at different layers: **ARP spoofing** is Layer 2, **IP spoofing** and routing attacks are Layer 3, **SYN flood** is Layer 4, and **phishing** and **SQL injection** are Layer 7.
- Knowing the layer helps a SOC analyst find the right tool: a firewall at Layers 3 and 4, a WAF at Layer 7.
