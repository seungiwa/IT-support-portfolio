# Day 1: Lab build, domain, OUs and users

**Date:** 02 Dec 2026  |  **Time spent:** 3hr:30mins

## Goal

Create VMs (Windows Server, Windows Client, pfsense router), install AD DS on the Server; Create OUs and users in each OUs

## Assignments covered

- [Assignment 1: Build the lab](#assignment-1-build-the-lab)
- [Assignment 2: Create the domain](#assignment-2-create-the-domain)
- [Assignment 3: Model a company](#assignment-3-model-a-company)

## Assignment 1: Build the lab

**What I did**

- Installed VirtualBox and created an internal networks - DC-LAN, so the VMs could talk to each other without interacting with the home network.
- Created a pfSense VM named Router with two network adapters (WAN and LAN) connected to NAT and internal-network(DC-LAN) respectively.
- Assigned the LAN interface 192.168.1.1/24 and left the WAN on DHCP.
- Created a Windows Server VM named DC with a static IP of 192.168.1.10, using 192.168.1.1 (pfSense) as its default gateway.
- Created a Windows 11 VM named CLIENT on DC-LAN with 192.168.1.22 and the same gateway.
- Opened the pfSense web interface from CLIENT and confirmed the LAN rules allowed traffic between the machines.
- Tested connectivity by pinging DC and the pfSense gateway from CLIENT and getting replies.


**Key commands or settings**

```
ipconfig /all
ping [IP address]
```

**Proof**

**ipconfig /all on DC showing static IP 192.168.1.10**
![ipconfig /all on DC showing static IP 192.168.1.10 and gateway 192.168.1.1 (pfSense)](screenshots/day1_01_dc_ipconfig.png)


**ipconfig /all on CLIENT showing 192.168.1.22**
![ipconfig /all on CLIENT showing 192.168.1.22 on the same subnet](screenshots/day1_02_client_ipconfig.png)


**pfSense dashboard showing WAN and LAN interfaces**
![pfSense dashboard showing WAN and LAN interfaces up](screenshots/day1-03-pfsense-dashboard.png)

**Successful ping from DC to the pfSense gateway**
![Successful ping from DC to the pfSense gateway](screenshots/day1_04_ping_test.png)

## Assignment 2: Create the domain

**What I did**

- I Opened Server Manager on DC and used "Add Roles and Features" to install the Active Directory Domain Services role, along with the management tools.
- Selected "Promote this server to a domain controller" from the post-deployment notification.
- Chose "Add a new forest" and set the root domain name to CORP.local.
- Ran the prerequisites check, installed, and let DC restart.
- Signed in as CORP\Administrator and confirmed AD DS and DNS appear in the Server Manager left pane with no errors.
- Opened Active Directory Users and Computers and confirmed the corp.local domain with its default containers (Users, Computers, Domain Controllers).

**Key commands or settings**

```

```

**Proof**

**Server Manager on DC showing AD DS and DNS roles**
![Server Manager on DC showing AD DS and DNS roles running](screenshots/day1_05_servermanager.png)


## Assignment 3: Model a company


**What I did**

- Created three OUs(HR, IT, Sales) in the domain(corp.local)
- Automated the creation of users in each OUs with a powershell script. 

**Key commands or settings**

```

```

**Proof**

**Active Directory Users and Computers showing the corp.local domain**
![Active Directory Users and Computers showing the corp.local domain, OUs and its associated users](screenshots/day1_06_domaintree_users.png)


## Lab details

| VM name | Role | OS | IP address | RAM |
| --- | --- | --- | --- | --- |
| DC | Domain controller | Windows Server 2022 | 192.168.1.10 | 3GB |
| CLIENT | Domain client | Windows 11 | 192.168.1.22 (DHCP) | 2GB |
| Router | Router | pfSense community | LAN: 192.168.1.1/24, WAN: (DHCP) | 2GB |



## Domain and OU design

TODO: one short paragraph on why you made the Sales, IT and HR OUs.

## Users and groups

- Users created: 10 (by script: 10)
- Security groups created: NIL
- Script: [scripts/create-users.ps1](scripts/create-users.ps1)


## Summary

- **What went well:** Built a three-VM lab in VirtualBox (DC, CLIENT, pfsense) and confirmed they could reach each other through the pfSense gateway. Promoted DC to a domain controller for corp.local without errors.
- **What I would do differently:** ``` ```
- **Skills practised:** Virtualization (VirtualBox), pfSense interface configuration, IP addressing, Active Directory Domain Services installation, DNS, network troubleshooting with ping and ipconfig.
