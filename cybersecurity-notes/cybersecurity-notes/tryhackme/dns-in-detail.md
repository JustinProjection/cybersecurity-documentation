# TryHackMe: DNS in Detail

**Platform:** TryHackMe (Premium) | **Path:** Pre Security | **Date:** 2026-12-29

## Summary
**DNS** (Domain Name System) translates a domain name like `tryhackme.com` into an **IP address**. This way I can remember a readable name instead of a number.

## Domain hierarchy (right to left)

| Level | Example | Notes |
|---|---|---|
| **Root** | `.` | The very top |
| **Top-Level Domain (TLD)** | `.com`, `.edu`, `.gov`, `.mil` | The right-most part of the name |
| **Second-Level Domain** | `tryhackme`, `google`, `mit` | The name that is registered |
| **Subdomain** | `www`, `jrj` in `jrj.example.com` | Sits to the left of the second-level domain |

**Two kinds of TLD:**
- **gTLD** (General): shows the purpose of the site. `.com` is commercial, `.org` is organization.
- **ccTLD** (Country Code): shows the country. `.ca` is Canada, `.co.uk` is the United Kingdom, and `.ph` is the Philippines.

**Rules when registering a name:**
- A second-level domain can use only `a-z`, `0-9`, and hyphens. It cannot start or end with a hyphen or have two hyphens in a row.
- Each part (label) can be at most **63 characters**.
- The whole domain name, with subdomains, can be at most **253 characters**.

## DNS record types

| Record | What it holds |
|---|---|
| **A** | An IPv4 address |
| **AAAA** | An IPv6 address (it exists because IPv4 ran out) |
| **CNAME** | Another domain name (an alias) |
| **MX** | The email servers for the domain, with a priority number |
| **TXT** | Free text. It is used for security and ID checks, like proving I own a domain or telling mail servers which senders are allowed |

## What happens in a DNS request

![DNS request flow](images/dns-01-request-flow.png)

1. **My device's cache:** my computer checks its own memory. If the answer is there and not expired, it stops.
2. **Recursive resolver:** if not, my device asks the recursive DNS server (usually from my ISP, or a public one I choose). It also has a cache.
3. **Root server:** if the resolver does not know, it asks a root server. The root does not know the IP, but it reads the ending (`.com`) and points to the right TLD server.
4. **TLD server:** the `.com` TLD server tells the resolver which **nameservers** hold the records for the domain.
5. **Authoritative server:** this is the "source of truth", where the site owner keeps the records. It returns the answer (for example an A record).
6. **Cache and return:** the resolver saves the answer, sends it to my device, and my device saves it too. Every record has a **TTL** (Time To Live), a timer in seconds that says when the answer expires.

**Why caching and TTL matter:**
- **Speed:** skipping the long chain saves time on almost every click.
- **Freshness vs. load:** a long TTL means less DNS traffic. A short TTL means changes (like moving to a new server) spread faster.

## Still unclear
- Other record types I saw in the room's diagram but did not study: **NS**, **PTR**, **SRV**.
- The difference between a recursive resolver and an authoritative server in real tools. I want to try `nslookup` and `dig`.

## Security takeaway
- DNS was built without much security. **DNS spoofing / cache poisoning** means putting a fake answer in a cache, so people go to the attacker's server even when they type the right name.
- Attackers can hide data in DNS requests (**DNS tunneling**), so unusual DNS traffic is something a SOC analyst watches.
- **TXT** records are used for email security (SPF, for example), so a wrong TXT record can let someone fake emails from a domain.
- A short **TTL** helps defenders when they must move a site quickly during an incident.
