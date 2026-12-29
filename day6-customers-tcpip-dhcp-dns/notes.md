# Day 6: DHCP, DNS and Wireshark

**Date:** 29 December 2026  
**Time Spent:** 2 hours 30 minutes  
**Environment:** Windows Server 2022, Windows 11 Client

---

## Overview

### Goal

Configure DHCP and DNS services on Windows Server, verify client network configuration, troubleshoot DNS resolution failures, and analyse network traffic using Wireshark.

### Assignments Covered

1. [Assignment 1: DHCP and DNS Configuration](#assignment-1-dhcp-and-dns-configuration)
2. [Assignment 2: Network Traffic Analysis (Wireshark)](#assignment-2-network-traffic-analysis-wireshark)

---

## Assignment 1: DHCP and DNS Configuration

### 1. DHCP Configuration

#### What I did

- Installed the DHCP Server role on the domain controller (DC) through Server Manager using Add Roles and Features.
- Completed the post-installation DHCP configuration and authorised the server in Active Directory.
- Created a DHCP scope named `DC-01-DHCP` for the `192.168.1.0/24` network.
- Configured the available IP address pool from `192.168.1.20` to `192.168.1.30`.
- Configured the following DHCP scope options:

| Option | Description | Configured Value |
|---|---|---|
| 003 | Router (Default Gateway) | 192.168.1.1 |
| 006 | DNS Server | 192.168.1.10 |
| 015 | DNS Domain Name | corp.local |

- Configured CLIENT's network adapter to obtain an IP address and DNS server automatically.
- Released and renewed the client's IP configuration using the following commands:

```cmd
ipconfig /release
ipconfig /renew
```

- Verified the assigned IP configuration using:

```cmd
ipconfig /all
```

- Confirmed that CLIENT received its DHCP lease from the domain controller (`192.168.1.10`) with the correct gateway and DNS settings.
- Verified the assigned lease in the DHCP console under Address Leases.

#### Evidence

**DHCP Server Role Installation**

![DHCP Installation in progress](screenshots/day_6_03_dhcp_installation.png)

**DHCP Address Pool**

![DHCP Address Pool](screenshots/day_6_02_dhcp_address_pool.png)

**DHCP Scope on the Server**

![DHCP Scope on DHCP Server](screenshots/day_6_04_dhcp_scope.png)

**Client DHCP Lease Information**

![Client DHCP Lease Information](screenshots/day_6_05_client_dhcp_lease.png)

---

### 2. DNS Configuration

#### What I did

- Opened DNS Manager on the domain controller.
- Created an A record named `fileserver.corp.local`, pointing to `192.168.1.40`.
- Created a CNAME record named `files.corp.local`, configured as an alias of `fileserver.corp.local`.
- Verified both DNS records from CLIENT using `nslookup`.
- Simulated a DNS configuration fault by changing CLIENT's preferred DNS server from `192.168.1.10` to Google's public DNS server (`8.8.8.8`).
- Investigated the issue using:

```cmd
ipconfig /all
nslookup fileserver.corp.local
```

- Queried the domain controller directly to confirm that the internal DNS record was valid:

```cmd
nslookup fileserver.corp.local 192.168.1.10
```

- Restored CLIENT's DNS server configuration to `192.168.1.10`.
- Flushed the local DNS cache and verified name resolution again.

```cmd
ipconfig /flushdns
nslookup fileserver.corp.local
```

#### Evidence

**A and CNAME Records in DNS Manager**

![A Record and CNAME Record on DNS Manager](screenshots/day_6_07_A_cname_records.png)

**DNS Troubleshooting: Incorrect DNS Server**

![nslookup diagnosis showing incorrect DNS server](screenshots/day_6_09_wrong_dns.png)

**DNS Configuration Restored**

![Command Prompt showing restored DNS server](screenshots/day_6_08_nslookups_restored.png)

---

### 3. Fault Diagnosis: Internal DNS Resolution Failure

| Troubleshooting Stage | Details |
|---|---|
| Problem | CLIENT could not resolve `fileserver.corp.local` by name. |
| Cause | CLIENT was configured to use `8.8.8.8`, which could not resolve the internal `corp.local` DNS zone. |
| Resolution | Restored the preferred DNS server to the domain controller (`192.168.1.10`) and flushed the DNS cache. |
| Verification | `nslookup` successfully returned `192.168.1.40` for `fileserver.corp.local` and displayed `files.corp.local` as its alias. |

**Key Learning:** Domain-joined clients should use the organisation's internal DNS server to resolve internal Active Directory domain names and services.

---



## Assignment 2: Network Traffic Analysis (Wireshark)

#### What I did

1. Started Wireshark and selected the active network interface.
2. Ran `ipconfig /release` and `ipconfig /renew` in an elevated Command Prompt to trigger a DHCP exchange.
3. Ran `ipconfig /flushdns` followed by `nslookup fileserver.corp.local` to generate a DNS lookup.
4. Stopped the packet capture and analysed the captured traffic using Wireshark display filters.

#### Wireshark findings

**1. DHCP traffic analysis**

- Applied the `dhcp` display filter and identified the four-packet DHCP exchange:
  - Discover
  - Offer
  - Request
  - ACK
- Observed the client's initial broadcast from `0.0.0.0` to `255.255.255.255`, using UDP source port `68` and destination port `67`.
- Confirmed that the DHCP server (`192.168.1.10`) sent the Offer and ACK messages, assigning the client IP address `192.168.1.24`.
- Examined the DHCP ACK options and confirmed the following configuration:
  - **Lease duration:** 13 minutes
  - **Subnet mask:** `255.255.255.0`
  - **Default gateway:** `192.168.1.1`
  - **DNS server:** `192.168.1.10`

**2. DNS traffic analysis**

- Applied the `dns` display filter to isolate DNS traffic.
- Identified a standard DNS A-record query from CLIENT for `fileserver.corp.local`, sent to the DNS server at `192.168.1.10` over UDP port `53`.
- Confirmed that the DNS server responded with the A record `192.168.1.40`.
- This verified that the client successfully resolved the internal hostname to the expected IP address.

#### Key commands and Wireshark filters

**Commands**

```cmd
ipconfig /release
ipconfig /renew
ipconfig /flushdns
nslookup fileserver.corp.local
```

**Wireshark display filters**

```text
dhcp
dns
dns.qry.name == "fileserver.corp.local"
```

#### Evidence

**DHCP Filter Showing the Four Packet Exchange**

![DHCP filter showing the four-packet exchange](screenshots/day_6_10_dhcp_packet.png)

**DNS Filter Showing the Query and Response**

![DNS filter showing the query and response](screenshots/day_6_11_dns_query_response.png)


## Skills Practised

- Installing and authorising the DHCP Server role.
- Creating and managing DHCP scopes.
- Configuring DHCP scope options.
- Understanding DHCP lease allocation and renewal.
- Creating and managing DNS A and CNAME records.
- Using `ipconfig` and `nslookup` for network troubleshooting.
- Diagnosing and resolving internal DNS resolution failures.
- Capturing and analysing network traffic with Wireshark.
- Understanding the DHCP DORA process.
- Identifying DHCP client/server communication and UDP ports.
- Inspecting DHCP lease and network configuration options.
- Analysing DNS queries and responses.
- Using Wireshark display filters to isolate network protocols.

---

## Summary

Successfully installed and configured DHCP and DNS services on Windows Server, assigned dynamic IP configuration to a Windows client, created DNS records, and simulated and resolved an internal DNS resolution failure.

The exercise provided practical experience in Windows Server network services, client configuration, and systematic troubleshooting.



