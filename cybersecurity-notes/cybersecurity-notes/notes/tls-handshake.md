# TLS Handshake

**Layer:** between Transport and Application (it runs on top of TCP) | **Date:** 2026-12-17

## What it is
The TLS handshake is how a client (my browser) and a server **agree on how to encrypt their connection** and **make sure the server is who it says it is**, before any real data is sent. It is what makes `https://` work.

Before TLS starts, the **TCP 3-way handshake** (SYN, SYN-ACK, ACK) opens the connection first.

## The steps (in my own words)

| # | Step | What happens |
|---|---|---|
| 0 | **TCP handshake** | SYN, SYN-ACK, ACK opens the connection (Layer 4) |
| 1 | **ClientHello** | The client says "hello" and sends its TLS version, the cipher suites it supports, and a random value |
| 2 | **ServerHello** | The server replies with the TLS version and cipher suite it chose, and its own random value |
| 3 | **Server certificate** | The server sends its **digital certificate**. It holds the server's public key and is signed by a CA |
| 4 | **Client validates** | The client checks the certificate: is the chain trusted up to a Root CA, does the domain match, is it not expired, is it not revoked |
| 5 | **Premaster secret** | The client creates a premaster secret, **encrypts it with the server's public key**, and sends it |
| 6 | **Server decrypts** | The server decrypts it with its **private key**. Only the server can do this |
| 7 | **Session key** | Both sides compute the same **session key** from the premaster secret and the two random values |
| 8 | **Encrypted data** | From now on, all data is encrypted with **symmetric encryption** using the session key |

## Why both asymmetric and symmetric?
- **Asymmetric** (public/private keys) is used at the start to **safely agree on a key**, because the two sides can't just send a secret key in the open.
- **Symmetric** is used for the actual data, because it is **much faster**. Asymmetric encryption is heavy on computation, so it is only good for small jobs like key exchange and signatures, not for large amounts of data.

## Note I mixed up first
The server shows a **digital certificate**, not just a "digital signature." The certificate contains the public key, and the CA's signature is what makes it trustworthy.

## What if the certificate is expired or self-signed?
- The browser **can't verify the server's identity**, so it shows a warning ("Your connection is not private").
- Expired: the validity dates have passed. Self-signed: it was not signed by a trusted CA, so there is no chain to a Root CA.
- The user can still click "Proceed anyway," but that is risky, because someone in the middle (MITM) could be using a fake certificate. Some sites use **HSTS**, which blocks this option.

## TLS 1.2 vs TLS 1.3
What I described is the classic **TLS 1.2** way (RSA key exchange). **TLS 1.3** is faster and uses **Diffie-Hellman** key exchange, which gives **forward secrecy**: even if a private key is stolen later, old recorded traffic can't be decrypted.

## Security takeaway
- TLS protects **Confidentiality** (nobody can read the data) and **Integrity** (nobody can change it without being noticed) of data in transit.
- Certificate validation is what protects against **man-in-the-middle** attacks. Ignoring certificate warnings on a real site defeats that protection.
- Expired certificates are a common cause of outages (an **Availability** problem), so certificates need to be tracked and renewed.

## Still unclear / to review
- How Diffie-Hellman key exchange works in TLS 1.3.
- Look at a real handshake in **Wireshark** (find the ClientHello and ServerHello packets).
