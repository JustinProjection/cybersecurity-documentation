# TryHackMe: HTTP in Detail

**Platform:** TryHackMe (Premium) | **Path:** Pre Security | **Date:** 2026-12-29
**Status:** Complete (100% on Dec 30).

## Summary
**HTTP** (HyperText Transfer Protocol) is the set of rules a browser and a web server use to talk to each other. It transfers webpage data like HTML, images, and videos. It was created by Tim Berners-Lee and his team between 1989 and 1991.

**HTTPS** works the same way, but the data is **encrypted**, so it is much safer. (The encryption is TLS, see `notes/tls-handshake.md`.)

## URL (Uniform Resource Locator)
A URL tells the browser how to reach a resource on the Internet.

![Parts of a URL](images/http-01-url-parts.png)

| Part | What it is |
|---|---|
| **Scheme** | The protocol to use: `http`, `https`, `ftp` |
| **User** | A username and password written in the URL, for services that need a login |
| **Host** | The domain name or IP address of the server |
| **Port** | The port to connect to. Usually 80 for HTTP and 443 for HTTPS, but it can be any port from 1 to 65535 |
| **Path** | The file or location of the resource |
| **Query string** | Extra information sent to the path, like `/blog?id=1` asks for blog article number 1 |
| **Fragment** | A spot inside the page, so the browser jumps to a part of a long page (`#task3`) |

## HTTP methods
The method tells the server what I want to do.

| Method | Use |
|---|---|
| **GET** | Get information from a server |
| **POST** | Send data to the server, which can create a new record |
| **PUT** | Send data to update information |
| **DELETE** | Delete information or a record |

I will mostly see GET and POST.

## Status codes
The first line of a server response has a status code with the result of my request.

| Range | Meaning |
|---|---|
| 100-199 | Information (the request was accepted, keep sending) |
| 200-299 | Success |
| 300-399 | Redirection |
| 400-499 | **Client** error (the problem is in my request) |
| 500-599 | **Server** error (the problem is on the server) |

Common ones:

| Code | Meaning |
|---|---|
| 200 OK | It worked |
| 201 Created | A new resource was created |
| 301 Moved Permanently | The page moved for good |
| 302 Found | A temporary move |
| 400 Bad Request | Something is wrong or missing in my request |
| 401 Unauthorized | I must log in first (not authenticated) |
| 403 Forbidden | I am not allowed to see this, even if logged in |
| 404 Not Found | The page does not exist |
| 405 Method Not Allowed | Wrong method, like GET on a page that expects POST |
| 500 Internal Server Error | The server hit an error it cannot handle |
| 503 Service Unavailable | The server is overloaded or down for maintenance |

## Headers
No header is strictly required, but a website is hard to view properly without them.

**Request headers (browser to server):**
- **Host:** which website I want, since one server can host many sites
- **User-Agent:** my browser and its version
- **Content-Length:** how much data I am sending, so the server can check it got everything
- **Accept-Encoding:** which compression methods my browser supports
- **Cookie:** data that helps the server remember me

**Response headers (server to browser):**
- **Set-Cookie:** information for the browser to store and send back each time
- **Cache-Control:** how long the browser can keep the response before asking again
- **Content-Type:** the kind of data (HTML, CSS, JavaScript, image, PDF), so the browser knows how to process it
- **Content-Encoding:** the compression that was used

## Cookies
HTTP does not remember me between requests. Every request starts fresh. A **cookie** fixes this.

- A cookie is a **small piece of data** that the website asks my browser to store. The browser sends it back on later requests, so the server can recognize me and remember things like my login, language, or shopping cart.
- It is **not the same as a cache.** A cache stores copies of content (pages, images) so they load faster. A cookie stores information about me or my session.
- The server gives the cookie with the **`Set-Cookie`** response header.
- The browser returns it with the **`Cookie`** request header on every later request to that site.
- (`Cache-Control` is a different header. It only says how long the browser can keep the content of a response.)
- A cookie can have a **lifetime**. After it expires, the browser deletes it.

**How I stay logged in:** after I log in, the server creates a **session** and gives me a cookie with a random **session ID**. My browser sends that ID with each request, and the server uses it to know it is still me. I do not send my password again each time.

## Still unclear
- The cookie settings that make a cookie safer (`HttpOnly`, `Secure`, `SameSite`) and how to see my own cookies in the browser's developer tools.
- The exact format of a raw request and response.
- How to see these headers myself in the browser's developer tools or with `curl -v`.

## Security takeaway
- **HTTP is plain text.** Anyone on the same network can read it. HTTPS encrypts it. That is why a site without HTTPS should never get a password.
- Putting a **username and password in the URL** is dangerous, because URLs end up in browser history and server logs.
- **Query strings** (`?id=1`) are visible and logged. Attackers change them to test a site (for example change `id=1` to `id=2`), so sensitive data should not go there.
- Status codes show up in logs, and they tell a story. Many `401` or `403` from one IP can mean someone is trying to log in or get into pages they should not. Many `404` can mean someone is scanning for hidden pages. `500` errors can reveal a bug that an attacker is poking at.
- A **User-Agent** is sent by the client, so it can be faked.
- If someone steals my **session cookie**, they can act as me without my password (**session hijacking**). That is why cookies should only travel over HTTPS, and why passwords should never be stored in a cookie.
