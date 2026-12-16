# TryHackMe: Computer Types and Client-Server Basics

**Platform:** TryHackMe | **Path:** Pre Security | **Date:** 2026-12-16

## Computer Types

### Summary
A short room about the different kinds of computers around us.

### What I learned
- Not every computer has a keyboard or a screen. Many computers are **embedded inside smart devices** (like smart home devices or appliances) and work quietly in the background.

### Security takeaway
Because these small computers are easy to forget, they can be an **overlooked attack surface**. Every device that connects to a network needs to be tracked and updated.

---

## Client-Server Basics

### Summary
A room about how a **client** asks for something and a **server** answers. It showed a practical example of what a request and a response look like behind the scenes.

### Key concepts (in my own words)
- **Client:** the device or app that sends a request (for example, my browser).
- **Server:** the machine that receives the request and sends back a response.
- **Network:** the connection that carries the request and the response.
- **Port:** a numbered entry point on the server, so the right service gets the request (like 80 for HTTP, 443 for HTTPS, 53 for DNS).
- **Protocol:** the set of rules both sides follow to talk to each other (HTTP, DNS, and so on).
- **DNS:** turns a name (like a website address) into an IP address, so the client knows where to send the request.

### What I did
Looked at a real example of a client request and a server response, to see what is sent and what comes back.

### What I learned
- Everything on the internet follows the same pattern: **request, then response**.
- This connects to what I already learned about ports, TCP vs UDP, and the OSI model.

### Still unclear
- I want to see a real request and response myself using browser developer tools or Wireshark.

### Security takeaway
Attacks often target this exchange: a fake DNS answer, an open port that should be closed, or someone sitting in the middle of the request and response (MITM).
