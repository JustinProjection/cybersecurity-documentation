# PKI and Certificates

**Source:** Professor Messer SY0-701, section 1.4 (Public Key Infrastructure, Certificates) | **Date:** 2026-12-15

## Symmetric vs asymmetric encryption

| | Symmetric | Asymmetric |
|---|---|---|
| Keys | **One** secret key. The same key encrypts and decrypts | **Two** keys: a public key and a private key |
| Speed | Fast | Slower, because of the heavy math |
| Problem | How do I safely share the key? | Too slow for large amounts of data |

- The **public key** is shared with everyone. It is used to encrypt (or to verify a signature).
- The **private key** is kept secret by the owner. It is used to decrypt (or to create a signature).
- In real life (like TLS), asymmetric encryption is used to safely agree on a key, and then symmetric encryption is used for the actual data because it is faster.

## PKI (Public Key Infrastructure)
A system of keys, certificates, and trusted authorities that proves **who is who** on the internet.

### Certificate Authority (CA)
- A **trusted third party** that checks the identity of the owner and **signs** the certificate.
- A browser trusts a website's certificate because it trusts the CA that signed it.

### Chain of trust
```
Root CA  →  Intermediate CA  →  Website certificate
```
- Each certificate is **signed by the one above it**.
- Browsers and operating systems already have the **Root CAs** installed in their trust list, so they trust everything below the root in the chain.

### Key escrow (different concept)
Key escrow is when a **third party holds a copy of your decryption keys**. I mixed this up with the chain of trust at first. They are not the same.

## Digital certificates
A digital certificate can be for a person, a website, or a device. It is issued by a CA, and the standard format is **X.509**.

**What is inside a certificate:**
- Serial number
- Version
- Signature algorithm
- Issuer (who issued it)
- Subject (name of the certificate holder)
- Validity dates (until when it is valid)
- Public key
- Extensions

## How a browser decides to trust a website (https://)
1. The server sends its certificate (and the intermediate certificates).
2. The browser checks the **signature chain** up to a Root CA it already trusts.
3. It also checks that the **domain name matches**, the certificate is **not expired**, and it is **not revoked**.
4. If everything passes, the padlock shows. If not, the browser shows a warning.

## Self-signed certificate
- A certificate created by yourself (for example, with OpenSSL), not signed by a trusted CA.
- Used mostly for **testing, development, or demos**, so a local server can use `https://`.
- Browsers show "Your connection is not private" because the **identity cannot be verified**.
- The connection is still **encrypted**. The problem is that I can't be sure who is on the other side (it could be an impostor, like in a MITM attack).

## Expiration and revocation
- **Expiration:** the certificate is valid only for a set time. After the end date, it must be renewed.
- **Revocation:** a certificate is cancelled before it expires, for example when the private key is stolen or the certificate was issued by mistake.
- Ways to check revocation:
  - **CRL**: a list of revoked certificates.
  - **OCSP**: ask the CA if a certificate is still valid.
  - **OCSP stapling**: the server gets the OCSP answer from the CA and attaches it to the TLS handshake, so the client does not need to ask the CA itself.

## One-line summary
> The browser trusts a certificate because it was **signed by a CA** that is in a chain leading to a **Root CA already trusted by the device**.

## Security takeaway
- PKI is what makes HTTPS trustworthy: it protects against impostor websites and MITM attacks.
- A certificate warning should never be ignored on a real site, because it can mean the connection is being intercepted.
- Expired or revoked certificates are a common cause of outages and security problems, so they need to be tracked.

## Still unclear / to review
- How the TLS handshake uses the certificate (next topic, Thursday).
- Difference between root, intermediate, and leaf certificates in practice (try clicking the padlock on a real site and view the certificate chain).
