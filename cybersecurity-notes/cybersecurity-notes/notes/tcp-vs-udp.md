# TCP vs UDP

Both work at **Layer 4 (Transport)** of the OSI model.

## TCP
- **Reliable**: makes sure all data arrives, complete and in order.
- Uses a **3-way handshake** to open a connection: SYN, SYN-ACK, ACK.
- Uses **sequence numbers**, **acknowledgments (ACK)**, and **retransmission** (sends again if data is lost).
- Slower, because of the extra back-and-forth.
- Examples: HTTP/HTTPS (80, 443), SSH (22), SMTP (25), FTP (21), RDP (3389), SMB (445).

## UDP
- **Connectionless**: no handshake, no acknowledgments, no resending.
- Fast and lightweight, but **no guarantee** that data arrives.
- Good when speed matters more than perfect data.
- Examples: DNS queries (53), DHCP (67/68), TFTP (69), SNMP (161), video calls, streaming, online games.

## Comparison

| | TCP | UDP |
|---|---|---|
| Connection | Yes (handshake) | No |
| Reliable | Yes | No |
| Speed | Slower | Faster |
| Use case | Web, SSH, email, file transfer | DNS queries, calls, streaming, games |

## Why does DNS use UDP?
- No handshake, so one question and one answer is enough. Almost every website visit starts with a DNS lookup, so the delay adds up if TCP is used.
- Queries and answers are usually small.
- If there is no answer, the client just asks again.
- DNS uses **TCP** too for large responses and **zone transfers** between DNS servers.

## Why not TCP for video calls?
If a packet is lost, TCP waits for it to be resent before giving the next data to the app. The call freezes, then rushes to catch up. With UDP, the call keeps going and only a small glitch is heard or seen.

> For real-time (calls, games), "fresh" matters more than "complete". For files and web pages, "complete" matters more than "fast".

## Security notes
- **SYN flood** is a TCP attack: many SYN packets are sent but the handshake is never finished, so the server runs out of resources (hits **Availability**).
- **UDP floods and DNS amplification** are DDoS attacks that use UDP, because there is no handshake to prove who really sent the packet.
- In **Nmap**, UDP scans (`-sU`) are slower than SYN scans (`-sS`) because open UDP ports often do not reply.
