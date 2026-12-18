# TryHackMe: Cloud Computing Fundamentals

**Platform:** TryHackMe | **Path:** Pre Security | **Date:** 2026-12-16

## Summary
A room about **cloud computing**: what it is, the types of cloud, the service models, and a hands-on lab where I set up virtual computers in the cloud and looked at the cost.

## Key concepts (in my own words)

**What the cloud is built on**
The cloud is built on technologies I already learned, like **virtualisation and containers**. They let many applications run efficiently on shared infrastructure and let environments be created or changed quickly.

**Benefits**
- Scalability
- Security
- On-demand self-service
- High availability

**Deployment models**

| Model | Who uses it and why |
|---|---|
| **Public** | Startups and websites, because it is affordable and easy to scale |
| **Private** | Organizations and governments, because it offers more control and customization |
| **Hybrid** | E-commerce, to keep sensitive data private while scaling publicly during high demand |

**Service models**

| Model | What it means |
|---|---|
| **IaaS** | I rent computing resources (virtual servers, network). I am in charge of managing and operating them |
| **PaaS** | The provider manages the infrastructure and operating system. I only deploy and run my application |
| **SaaS** | All-in-one. The provider manages everything and I use the software in the browser |

**Major vendors:** AWS, Microsoft Azure, Google Cloud Platform (GCP), IBM Cloud, Oracle.

## Hands-on lab (AWS terms)
- **EC2:** a virtual computer in the cloud. It has CPU and RAM and runs applications. Adding an EC2 instance means adding a computer to my environment.
- **Instance type** (for example t3, m5): how powerful the virtual computer is. **Bigger instance = more power and higher cost.** Smaller instance = less power and lower cost.

What I did:
1. Chose the **region** where my resources would live (I chose Ireland).
2. Created three lab machines (EC2 instances) for a cyber security training environment. This matches the **IaaS** model, because security practice needs full access to the operating system to install tools, configure the system, and safely simulate attacks and defenses.
3. Looked at the **billing dashboard** to see how much my environment was costing.
4. Compared the cost when running vs. when stopping some of the machines.

## Screenshot

**My running instances** in the lab console. Each EC2 instance has a name, a type (`t3.micro`, `m5.large`), a status, and a cost. Bigger instance types cost more, so I can lower the bill by stopping instances I do not need.

![EC2 instances list](images/cloud-01-ec2-instances.png)

I left out the billing screenshots because they show the final numbers the room asks for.

## What I learned
- The cloud is mostly virtualisation, run at a very large scale.
- Choosing a larger instance costs more, and **stopping machines I don't need reduces the cost**. It is easy to change and manage costs in the cloud.
- The service model decides **who is responsible for what**: in IaaS I manage more, and in SaaS the provider manages more.

## Still unclear
- How the "shared responsibility" for security works in each service model.

## Security takeaway
- In **IaaS**, I am responsible for securing the operating system and what runs on it, so misconfiguration is a common risk.
- Cloud can improve **Availability** (high availability), but costs and unused machines need to be monitored.
- Choosing public, private, or hybrid depends on how sensitive the data is.
