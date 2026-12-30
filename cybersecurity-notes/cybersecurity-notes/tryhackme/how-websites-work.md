# TryHackMe: How Websites Work

**Platform:** TryHackMe (Premium) | **Path:** Pre Security | **Date:** 2026-12-30

## Summary
A website has two big parts. The **front end** is what my browser shows me. The **back end** is a server that receives my request, processes it, and sends a response. This room also covers the extra pieces that sit around a web server in real life.

## Front end vs back end

| | Front end (client-side) | Back end (server-side) |
|---|---|---|
| What it is | How my browser renders the website | A server that processes my request and returns a response |
| Where it runs | On my computer | On the server |

## The three building blocks of a website

| Language | Job | Example |
|---|---|---|
| **HTML** | Builds the page and defines its **structure** | Headings, paragraphs, links, images |
| **CSS** | Makes it look good with **styling** | Colors, fonts, layout |
| **JavaScript** | Adds **interactivity** and complex features | Buttons that react, forms that check input |

**HTML** (HyperText Markup Language) is the language websites are written in. Its building blocks are **elements** (also called **tags**). They tell the browser how to display the content.

## What sits around a web server in real life

### 1. Load balancer
When many people visit at once, one server can crash. A load balancer sits **in front of several servers** and shares the requests between them.
- **How it picks a server:** by rules, like **round-robin** (taking turns: server 1, 2, 3, then 1 again) or smarter routing that prefers servers that are less busy or stronger.
- **Health checks and failover:** it regularly checks each server. If one goes down, traffic stops going to it until it recovers.

### 2. CDN (Content Delivery Network)
A CDN keeps copies of **static files** (images, CSS, JavaScript, videos) on servers around the world.
- Instead of everyone loading a heavy video from one faraway server, visitors get it from a **nearby edge server**.
- Shorter distance means faster loading, and less load on the main server.

### 3. Database
The web server handles requests, and the **database** stores and finds saved data (accounts, orders, posts). Examples: MySQL, PostgreSQL, MSSQL, MongoDB.

### 4. WAF (Web Application Firewall)
A WAF checks incoming requests **before they reach the web server**.
- It blocks common attack patterns and obvious malicious bots.
- It uses **rate limiting**, which caps how many requests one IP can send per second. This helps against floods and DoS attempts.

## Other terms

| Concept | Role | Example |
|---|---|---|
| **Web server** | Listens for HTTP requests and serves files | Nginx serving `/var/www/html/picture.jpg` |
| **Virtual host** | Lets one server host several sites by sending each domain to its own folder | `one.com` and `two.com` on the same server |
| **Static content** | Files that do not change | A logo `.png`, a `.css` file |
| **Dynamic content** | Output that depends on the request | A search page, or `?name=adam` |

## Connecting to what I already learned
- The `Host` header in HTTP is how a **virtual host** knows which site I want (HTTP in Detail room).
- The query string in `?name=adam` is a way for me to send input to a dynamic page.
- A CDN uses caching, like DNS caching and the browser cache.

## Still unclear
- The difference between a load balancer and a reverse proxy (I think they are close, but I am not sure).
- How a WAF decides that a request is an attack, and what happens when it makes a mistake.
- What the back end actually does with the `?name=adam` input.

## Security takeaway
- **Anything the user sends is untrusted.** Dynamic pages that use my input (like `?name=adam`) are where attacks like XSS and SQL injection happen if the input is not checked.
- JavaScript runs in the **user's browser**, so a user can change it. Checks done only on the front end can be bypassed, so the back end must check again.
- A **WAF** is an extra layer, not a replacement for secure code.
- A load balancer and a CDN also help with availability, which is the "A" in the CIA triad, especially against DoS.
