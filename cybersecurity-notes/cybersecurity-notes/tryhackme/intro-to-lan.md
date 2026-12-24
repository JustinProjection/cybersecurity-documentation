# TryHackMe: Intro to LAN

**Platform:** TryHackMe (Premium) | **Path:** Pre Security | **Date:** 2026-12-23

## Summary
A **LAN** (Local Area Network) is a network in one place, like a home or an office. This room covers topologies, switches, routers, ARP, and DHCP.

## Topologies (how devices are connected)

| Topology | How it works | Good | Bad |
|---|---|---|---|
| **Star** | Every device connects to a central switch or hub | Practical and efficient. If one cable breaks, the others keep working | If the central device fails, everything stops. More expensive |
| **Bus** | All devices hang off one main cable (the backbone), like leaves on a branch | Simple, cheap | Slow, because traffic must pass many devices (bottleneck). Little redundancy |
| **Ring** | Devices are connected in a loop (also called token topology) | Easy to manage, less cabling | Data passes through other devices before it arrives, so it is slower and creates traffic |

Star is the most common today.

## Devices
- **Switch:** connects many devices in a LAN. It has ports (4, 8, 16, 24, 32, and so on). A switch is more efficient than a hub because it sends data only to the right device, while a hub sends it to everyone.
- **Router:** connects **different networks** and passes data between them. It chooses the path the data takes, which is called **routing**.

## ARP (Address Resolution Protocol)
ARP links an **IP address** to a **MAC address** so devices on a LAN can find each other.
- Every device keeps an **ARP cache**, a list of the IP-to-MAC pairs it already learned.
- **ARP request:** a broadcast to everyone: "Who has this IP? What is your MAC?"
- **ARP reply:** only the device that owns the IP answers with its MAC address. The asker saves it in its cache.

(See also `notes/arp-spoofing.md`. ARP has no authentication, so a fake reply can poison the cache.)

## DHCP (Dynamic Host Configuration Protocol)
DHCP gives IP addresses to devices **automatically**. The other option is to type the address in by hand on each device.

The 4 steps are called **DORA**:
1. **Discover:** the device looks for a DHCP server.
2. **Offer:** the server offers an IP.
3. **Request:** the device asks to use that IP.
4. **Acknowledge:** the server approves, and the IP becomes active.

## Still unclear
- How a switch learns which device is on which port (I think it keeps a MAC table).
- What happens when two devices get the same IP.

## Security takeaway
- ARP and DHCP both trust whoever answers first. That is why **ARP spoofing** and **rogue DHCP servers** are real attacks on a LAN.
- Star topology is common, but the central switch is a single point of failure and a high-value target.
