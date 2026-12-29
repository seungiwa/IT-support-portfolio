# Day 1: Lab Build, Domain, OUs and Users

**Date:** 02 December 2026  
**Time spent:** 3 hours 30 minutes

## Overview

Built a virtual IT support lab using VirtualBox, pfSense, Windows Server 2022 and a Windows client. Configured network connectivity, installed Active Directory Domain Services (AD DS), created a domain, and organised users into departmental Organizational Units (OUs).

## Goal

- Build a virtual network environment using VirtualBox.
- Configure pfSense as the network router.
- Install and configure Active Directory Domain Services.
- Create a domain named `corp.local`.
- Create departmental OUs and user accounts.

## Assignments covered

- [Assignment 1: Build the lab](#assignment-1-build-the-lab)
- [Assignment 2: Create the domain](#assignment-2-create-the-domain)
- [Assignment 3: Model a company](#assignment-3-model-a-company)

---

## Assignment 1: Build the lab

### What I did

1. Installed VirtualBox and created an internal network named `DC-LAN` to allow virtual machines to communicate without directly interacting with the home network.
2. Created a pfSense virtual machine named `Router` with two network adapters:
   - WAN: Connected to NAT.
   - LAN: Connected to the internal network `DC-LAN`.
3. Configured the pfSense LAN interface with the static IP address `192.168.1.1/24` and left the WAN interface on DHCP.
4. Created a Windows Server virtual machine named `DC` and assigned it the static IP address `192.168.1.10`.
5. Configured the default gateway on DC to use the pfSense LAN address (`192.168.1.1`).
6. Created a Windows client virtual machine named `CLIENT` on the `DC-LAN` network with IP address `192.168.1.22`.
7. Accessed the pfSense web interface from CLIENT and confirmed that the LAN rules permitted communication between the virtual machines.
8. Tested network connectivity by pinging DC and the pfSense gateway from CLIENT and received successful replies.

### Key commands and settings

**Network configuration**

| Component | Configuration |
|---|---|
| Internal network | DC-LAN |
| pfSense LAN IP | 192.168.1.1/24 |
| Domain Controller IP | 192.168.1.10 |
| Client IP | 192.168.1.22 |
| Default gateway | 192.168.1.1 |

**Commands**

```cmd
ipconfig /all
ping [IP address]
```

### Evidence

**1. DC network configuration**

![ipconfig /all on DC showing static IP 192.168.1.10 and gateway 192.168.1.1](screenshots/day1_01_dc_ipconfig.png)

**2. CLIENT network configuration**

![ipconfig /all on CLIENT showing 192.168.1.22](screenshots/day1_02_client_ipconfig.png)

**3. pfSense dashboard**

![pfSense dashboard showing WAN and LAN interfaces](screenshots/day1_03_pfsense_dashboard.png)

**4. Network connectivity test**

![Successful ping test](screenshots/day1_04_ping_test.png)

---

## Assignment 2: Create the domain

### What I did

1. Opened Server Manager on DC and selected **Add Roles and Features**.
2. Installed the Active Directory Domain Services (AD DS) role together with its management tools.
3. Selected **Promote this server to a domain controller** from the Server Manager post-deployment notification.
4. Chose **Add a new forest** and configured the root domain name as `corp.local`.
5. Completed the prerequisite checks, installed AD DS and allowed the server to restart.
6. Signed in using the domain administrator account (`CORP\Administrator`).
7. Confirmed that AD DS and DNS appeared in Server Manager without errors.
8. Opened Active Directory Users and Computers (ADUC) and verified the `corp.local` domain and its default containers.

### Key commands and settings

| Setting | Value |
|---|---|
| Domain name | corp.local |
| Domain controller | DC |
| Deployment type | New forest |
| Directory service | Active Directory Domain Services |
| DNS | Installed with domain controller configuration |

### Evidence

**Server Manager showing the AD DS and DNS roles**

![Server Manager showing AD DS and DNS roles](screenshots/day1_05_servermanager.png)

---

## Assignment 3: Model a company

### What I did

1. Created three departmental Organizational Units (OUs) within the `corp.local` domain:
   - HR
   - IT
   - Sales
2. Used a PowerShell script to automate the creation of 10 user accounts across the departmental OUs.
3. Verified the domain structure and associated user accounts using Active Directory Users and Computers.

### Domain and OU design

The domain was organised into three departmental OUs: HR, IT and Sales. This structure provides a logical way to organise user accounts according to their departments. It also creates a foundation for applying departmental Group Policy Objects (GPOs), managing permissions and administering user accounts more efficiently.

### Key commands and settings

**PowerShell script**

```powershell
scripts/create-users.ps1
```

### Evidence

**Active Directory Users and Computers showing the domain structure, departmental OUs and associated users**

![Active Directory domain tree showing OUs and users](screenshots/day1_06_domaintree_users.png)

---

## Lab details

| VM name | Role | Operating system | IP address | RAM |
|---|---|---|---|---|
| DC | Domain Controller | Windows Server 2022 | 192.168.1.10 | 3 GB |
| CLIENT | Domain Client | Windows 10 | 192.168.1.22 | 2 GB |
| Router | Network Router | pfSense Community Edition | LAN: 192.168.1.1/24; WAN: DHCP | 2 GB |

## Users and groups

| Item | Result |
|---|---|
| Domain | corp.local |
| Organizational Units | 3 (HR, IT, Sales) |
| User accounts created | 10 |
| Security groups created | None |
| User creation method | PowerShell automation |
| Script location | [scripts/create-users.ps1](scripts/create-users.ps1) |

## Troubleshooting

No specific faults or troubleshooting incidents were documented during this exercise. Network connectivity was verified using `ping` and `ipconfig`.

## Skills practised

- Virtual machine creation and management using VirtualBox.
- Basic network segmentation using internal virtual networks.
- pfSense WAN and LAN interface configuration.
- Static IP addressing and default gateway configuration.
- Network connectivity testing using `ping`.
- Windows Server 2022 administration.
- Active Directory Domain Services installation and configuration.
- Domain controller promotion and new forest creation.
- DNS integration with Active Directory.
- Organizational Unit creation and management.
- PowerShell automation for Active Directory user creation.
- Technical documentation and evidence capture.

## Summary

- **What went well:** Successfully built a three-VM virtual lab using VirtualBox, configured pfSense as the network gateway, established connectivity between the virtual machines and promoted Windows Server to a domain controller for `corp.local`. Created three departmental OUs and automated the creation of 10 user accounts using PowerShell.

- **What I would improve:** Create departmental security groups and assign appropriate permissions. Also, document the PowerShell script in more detail and verify that each user account is created in the correct OU.

- **Key takeaway:** Established a functional Active Directory lab environment and gained practical experience in virtualization, network configuration, domain controller deployment, OU management and PowerShell-based user administration.
