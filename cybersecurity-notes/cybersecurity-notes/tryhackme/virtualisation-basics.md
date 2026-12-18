# TryHackMe: Virtualisation Basics

**Platform:** TryHackMe | **Path:** Pre Security | **Date:** 2026-12-16

## Summary
A room about **virtualisation**: using one physical computer to act like many separate computers, and why companies and security learners use it.

## Key concepts (in my own words)

**Virtualisation**
- It divides one physical computer into **multiple virtual ones**.
- Each virtual machine gets its own share of CPU, memory, and storage.
- Everything is **isolated and safe**, and the lifecycle can be managed (start, stop, pause, clone, delete).

**Why it is useful**
- Cost savings and better use of resources
- Safe testing for cyber security
- Faster deployment
- Flexibility, portability, and scalability
- Centralized management

**Hypervisor**
- The core technology behind virtualisation. It is the software that creates and manages the virtual machines. It acts like a **manager**.
- Two types:
  - **Type 1:** runs directly on the physical hardware. Fast and efficient, ideal for servers and professional environments.
  - **Type 2:** runs inside an existing operating system. Easier to install, ideal for learning, testing, or small setups.

| Use case | Type 1 | Type 2 |
|---|---|---|
| Production server | X | |
| Database server | X | |
| Data center | X | |
| Software testing | | X |
| Kali Linux (my lab) | | X |
| Testing a malicious file | | X |

**Virtual machine (lab machine)**
- A computer inside the real one, with its own operating system, but it **shares the hardware** of the real machine.

**Containers**
- **Container:** a small, isolated box for one app that shares the same system as the host.
- **Container image:** a pre-packed recipe or template used to create containers.
- **Network ports:** numbered entry points that apps use to talk over the network.

## Hands-on
1. **Email problem:** everyone in the company stopped receiving emails. I checked the virtual machines, looked for the one connected to mail, and found that the **Mail-Server VM had an error**. That was the reason nobody received emails. I refreshed it and email worked again.
2. **Hardware usage:** I analyzed the hardware usage to check the status and health of the physical servers and report it to the manager.

## Screenshots

**The Virtualization Manager dashboard** shows hosts, running and stopped VMs, and datastores. This is where I started the investigation.

![Virtualization Manager dashboard](images/virtualisation-01-manager-dashboard.png)

**The VM list.** I checked every VM and found that `Mail-SERVER` had an **Error** status while the others were Running or Stopped.

![VM list with Mail-SERVER in error](images/virtualisation-02-vm-list-mail-error.png)

**After the refresh.** `Mail-SERVER` is back to Running, so the email service works again.

![Mail-SERVER running again](images/virtualisation-03-mail-server-running.png)

**Host monitoring.** Each physical host shows CPU, memory, and storage usage. One host was near 100% on all three and carried most of the VMs, which is a health risk I would report to the manager. Another host was disconnected.

![Host monitoring page](images/virtualisation-04-host-monitoring.png)

## What I learned
- One physical machine can host many virtual ones, and a hypervisor manages them.
- Type 1 is for servers, and Type 2 is for learning and testing. My Kali VM is a Type 2 setup.
- When a service stops working, checking the VM that runs it is a good first step.

## Still unclear
- The deeper difference between a virtual machine and a container (when to use which).

## Security takeaway
- **Isolation** is why I can safely test malware or attack tools in a VM without touching my real computer. Snapshots let me go back to a clean state.
- The email outage is an **Availability** problem in the CIA triad, because users could not use the service when they needed it.
- Monitoring hardware usage helps spot problems early, including unusual activity.
