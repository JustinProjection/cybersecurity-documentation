# TryHackMe: Windows Basics

**Platform:** TryHackMe | **Date:** 2026-12-11

## Summary
An intro room about the Windows operating system: how it evolved up to Windows 11, how to navigate it, and the built-in tools used to manage and protect it. It matters for blue team work because most company computers run Windows.

## Key concepts (in my own words)

**Installing and updating software**
- `.exe` and `.msi` are installer files. Only download them from trusted vendors.
- **Windows Update** keeps the OS, built-in apps, and security features up to date.
- **Microsoft Store** is the native place for installing trusted apps.

**Settings and management**
- **Windows Settings**: the modern, central place to configure the system, devices, personalization, and security.
- **Control Panel**: the older (legacy) management interface. It is still needed because some configuration tools only exist there.

**Task Manager** (monitor what is happening in real time)
1. **Processes**: running apps and background processes, and how much they use.
2. **Performance**: graphs for CPU, memory, and network.
3. **Users**: logged-in users and the resources they use.
4. **Details**: technical view of processes, including process IDs (PIDs).
5. **Services**: Windows services and whether they are running or stopped.

**Native Windows Security** (the dashboard for built-in protection, 4 main sections)
1. **Virus & threat protection**: detects and removes malware with real-time protection and scans.
2. **Firewall & network protection**: controls incoming and outgoing traffic to block unauthorized access (Windows Defender Firewall).
3. **App & browser control**: protects against unsafe apps, files, and websites.
4. **Device security**: hardware-based protections.

**Parts of the desktop**
- **Desktop**: main workspace for files, folders, and shortcuts.
- **Taskbar**: quick access to apps, tools, settings, and notifications.
- **Start Menu**: access to apps, settings, and power options.
- **Search**: quickly find apps, settings, and files.
- **File Explorer**: browse, manage, and organize files and folders.

## What I learned
- Where the main Windows management and security tools are and what each one is for.
- Task Manager shows memory, CPU, services, and PIDs, so it is a first place to look when something runs that should not.

## Security takeaway
- A process I do not recognize, or one using too much CPU/memory, can be a sign of malware. Task Manager (Processes and Details) is the quick first check.
- Keeping Windows updated and the firewall and real-time protection turned on are basic defenses. This connects to the **Availability** and **Integrity** parts of the CIA triad.

## Still unclear / next
- How to read services and processes in more detail (PID, parent process).
- Next Windows rooms in the path (users, file system, registry).
