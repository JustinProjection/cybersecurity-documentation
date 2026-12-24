# TryHackMe: What is Networking?

**Platform:** TryHackMe (Premium) | **Path:** Pre Security | **Date:** 2026-12-23

## Summary
A network is devices connected to each other so they can share data. The **Internet** is one giant network made of many smaller networks. The first version came from the **ARPANET** project in the late 1960s, funded by the US Department of Defense.

## Public vs private network

| | Public network | Private network |
|---|---|---|
| Where | The global Internet | Inside my home or office |
| IP address given by | My **ISP** (PLDT, Globe, Converge, etc.) | My **router** (using DHCP) |

(I first wrote this the other way around. The ISP gives the public IP, and the router gives the private IPs inside the house.)

Every device inside my house has its own private IP, but they all use the **same public IP** when browsing the Internet. The router does this with **NAT** (Network Address Translation). It converts private addresses to the public one so the replies can find their way back.

**Tim Berners-Lee** invented the **World Wide Web (WWW)**, which runs on top of the Internet. He did not invent the Internet itself. The Internet is the network, the Web is a service on it.

## How a device is identified
A device is like a person with a name and a fingerprint. It has two identifiers:

| Identifier | What it is |
|---|---|
| **IP address** | A logical address on the network. It can change. |
| **MAC address** | A physical address, like a serial number, built into the network card. |

### IP address
- An **IPv4** address has 4 numbers (octets) separated by dots. Each octet is 0 to 255 (8 bits), so the whole address is 32 bits.
- IPv4 has 2^32 addresses, about 4.29 billion. With billions of phones, laptops, and IoT devices online, they ran out.
- **IPv6** has 2^128 addresses, which solves the shortage.
- Subnetting is how an IP range is split into smaller networks (see `notes/subnetting.md`).

### MAC address
- 12 hexadecimal characters (48 bits).
- The first half is the **vendor ID** and the second half is the unique device number.

```
a4:c3:f0 : 85:ac:2d
 Vendor ID   Device serial
```

## Ping
`ping` checks if another device can be reached and how fast the connection is. It uses **ICMP** (Internet Control Message Protocol).

## Still unclear
- How NAT keeps track of which private device asked for which reply.
- The difference between IPv4 and IPv6 address formats in practice.

## Security takeaway
- A MAC address can be faked, and an IP address can be spoofed, so neither proves who a device really is.
- `ping` is also used by attackers to find which hosts are alive, so many networks block ICMP.
