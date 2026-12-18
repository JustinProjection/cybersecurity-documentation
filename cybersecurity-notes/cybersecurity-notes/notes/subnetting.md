# Subnetting Notes

## The method I use

1. **Find which octet is split.** Compare the CIDR to the octet boundaries:
   - Octet 1: bits 1-8, Octet 2: bits 9-16, Octet 3: bits 17-24, Octet 4: bits 25-32.
   - Octets before the split are all network (`.255` in the mask). Octets after are all host (`0` in the network, `255` in the broadcast).
2. **Network bits in the split octet** = CIDR minus the end of the previous octet (Octet 2: CIDR - 8, Octet 3: CIDR - 16, Octet 4: CIDR - 24).
3. **Host bits** = 8 - network bits.
4. **Block size** = 2 ^ host bits. (Cross-check: 256 - mask value in that octet.)
5. **List the multiples** of the block size and find where the IP's octet falls. If it is exactly a multiple, that is the network.
6. **Network address** = that multiple (octets after it are 0).
7. **Broadcast address** = network + block size **- 1** in the split octet (octets after it are 255).
8. **Usable range** = network + 1 to broadcast - 1, applied to the **last octet only**. (Example: network `172.28.192.0` has first usable `172.28.192.1`, not `172.28.193.1`.)

## Worked problems (Dec 10, 2026)

### 1. `10.100.200.5 /10` (Octet 2)
- 10 - 8 = 2 network bits, 6 host bits, block size = 64
- Multiples: 0, 64, 128. 100 falls in 64-128, so network = 64
- Network: **10.64.0.0**
- Broadcast: 64 + 64 - 1 = 127, so **10.127.255.255**
- Usable: **10.64.0.1 - 10.127.255.254**
- Private (10.0.0.0/8)

### 2. `172.25.110.200 /20` (Octet 3)
- 20 - 16 = 4 network bits, 4 host bits, block size = 16
- Multiples: ... 96, 112. 110 falls in 96-112, so network = 96
- Network: **172.25.96.0**
- Broadcast: 96 + 16 - 1 = 111, so **172.25.111.255**
- Usable: **172.25.96.1 - 172.25.111.254**
- Private (172.16.0.0/12)

### 3. `192.168.7.130 /29` (Octet 4)
- 29 - 24 = 5 network bits, 3 host bits, block size = 8
- Multiples: ... 128, 136. 130 falls in 128-136, so network = 128
- Network: **192.168.7.128**
- Broadcast: 128 + 8 - 1 = 135, so **192.168.7.135**
- Usable: **192.168.7.129 - 192.168.7.134** (6 hosts)
- Private (192.168.0.0/16)

## More practice (Dec 11 to Dec 18, 2026)

### 4. `10.200.50.9 /9` (Octet 2)
- 9 - 8 = 1 network bit, 7 host bits, block size = 128
- Multiples: 0, 128. 200 falls in 128-256, so network = 128
- Network: **10.128.0.0**
- Broadcast: 128 + 128 - 1 = 255, so **10.255.255.255**
- Usable: **10.128.0.1 - 10.255.255.254**
- Private (10.0.0.0/8)

### 5. `172.19.145.60 /18` (Octet 3)
- 18 - 16 = 2 network bits, 6 host bits, block size = 64
- Multiples: 0, 64, 128, 192. 145 falls in 128-192, so network = 128
- Network: **172.19.128.0**
- Broadcast: 128 + 64 - 1 = 191, so **172.19.191.255**
- Usable: **172.19.128.1 - 172.19.191.254**
- Private (172.16.0.0/12)
- My mistake: I changed the third octet when adding +1 and -1. The +1 and -1 go on the **last octet only**.

### 6. `172.28.200.35 /20` (Octet 3)
- 20 - 16 = 4 network bits, 8 - 4 = 4 host bits, block size = 16
- Multiples: 0, 16, 32, ..., 176, 192, 208. 200 falls in 192-208, so network = 192
- Network: **172.28.192.0**
- Broadcast: 192 + 16 - 1 = 207, so **172.28.207.255**
- Usable: **172.28.192.1 - 172.28.207.254**
- Private (172.16.0.0/12)

I also solved a `/27` problem on Dec 17 (octet 4, block size 32).

## Mistake I keep making
I forget the **-1** when finding the broadcast address. I stop at 128 + 8 = 136, but 136 is the *next* subnet's network address.

**Second mistake:** I add the +1 or -1 for the usable range to the wrong octet. It belongs on the **last octet only**, even when the split octet is the second or third one.

**Quick check:** the broadcast should NOT be a multiple of the block size. In binary, the broadcast has all host bits set to 1 (for /29: 135 = `10000111`).

## Private IP ranges (memorize)

| Range | CIDR |
|---|---|
| 10.0.0.0 - 10.255.255.255 | 10.0.0.0/8 |
| 172.16.0.0 - 172.31.255.255 | 172.16.0.0/12 |
| 192.168.0.0 - 192.168.255.255 | 192.168.0.0/16 |

## Why subnetting matters in security
- **Segmentation**: separating servers, employees, guests, and IoT limits how far an attacker can move (lateral movement).
- **Firewall rules and ACLs** are written with CIDR, so I need to read them quickly.
- **Scanning and logs**: knowing what range a CIDR covers (for example `192.168.5.0/23`) tells me which hosts to scan or isolate.
