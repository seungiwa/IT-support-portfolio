# Day 6: DHCP and DNS, Wireshark

**Date:** 29 Dec 2026  |  **Time spent:** 02:30 hrs

## Goal

To configure DHCP and DNS Server; Read and analyse the traffic using Wireshark.

## Assignments covered

- [Assignment 1: DHCP and DNS](#assignment-1-dhcp-and-dns)
- [Assignment 2: Read the traffic](#assignment-2-read-the-traffic)


## Assignment 1: DHCP and DNS


**What I did**

### DHCP
- Installed the DHCP Server role on DC through Server Manager (Add Roles and Features) and completed the post-install DHCP configuration, which authorised the server in Active Directory.
- Created a new scope named DC-01-DHCP for 192.168.1.0/24 with an address pool of 192.168.1.20 to 192.168.1.30 leasable address.
- Set the scope options: router (003) 192.168.1.1, DNS server (006) 192.168.1.10 and DNS domain name (015) corp.local.
- Set CLIENT's network adapter to obtain an IP address and DNS server automatically.
- Ran `ipconfig /release` and `ipconfig /renew` on CLIENT, and confirmed with `ipconfig /all` that the lease came from DC (192.168.1.10) with the correct gateway and DNS.
- Confirmed the lease in the DHCP console under Address Leases.

### DNS
- Opened DNS Manager on DC and created an A record, fileserver.corp.local, pointing to 192.168.1.40.
- Created a CNAME, files.corp.local, as an alias of fileserver.corp.local.
- Confirmed both records from CLIENT with nslookup.
- Broke DNS by changing CLIENT's DNS server from 192.168.1.10 to 8.8.8.8.
- Diagnosed the fault with ipconfig /all and nslookup, then proved the record was valid by querying 192.168.1.10 directly.
- Restored the DNS server setting, flushed the DNS cache and confirmed the names resolved again.

```
**Key commands or settings**

nslookup fileserver.corp.local
nslookup files.corp.local
nslookup fileserver.corp.local 192.168.1.10
ipconfig /all
ipconfig /flushdns
```

### Fault: Client cannot resolve internal names
- **Problem:** CLIENT could not reach fileserver.corp.local by name.
- **Cause:** CLIENT's DNS server pointed to 8.8.8.8, which cannot resolve corp.local.
- **Fix:** Set the DNS server back to the domain controller, 192.168.1.10, and flushed the DNS cache.
- **Verified:** nslookup returned 192.168.1.40 for fileserver.corp.local and showed files.corp.local as its alias.
- **Time taken:** 5 minutes

**Proof**

![DHCP Installation in progress ](screenshots/day_6_03_dhcp_installation.png)
![DHCP Address pool ](screenshots/day_6_02_dhcp_address_pool.png)
![DHCP Scope on DHCP server ](screenshots/day_6_04_dhcp_scope.png)
![Client DHCP lease information ](screenshots/day_6_05_client_dhcp_lease.png)
![A Record, CNAME Record on DNS Manager ](screenshots/day_6_07_A_cname_records.png)
![nslookup diagnosis shows DNS pointed to 8.8.8.8 ](screenshots/day_6_09_wrong_dns.png)
![CMD showing restored DNS Server](screenshots/day_6_08_nslookups_restored.png)



## Assignment 2: Read the traffic (Wireshark)

**What I did**

- Installed Wireshark on CLIENT, opened it as administrator and started a capture on the lab network adapter.
- Ran `ipconfig /release` and `ipconfig /renew` in an elevated Command Prompt to trigger a DHCP exchange.
- Ran `ipconfig /flushdns` and `nslookup fileserver.corp.local` to trigger a DNS lookup.
- Stopped the capture.


## Wireshark findings

**Wireshark findings**

1. Filtered with `dhcp` and saw the four-packet exchange: Discover, Offer, Request and ACK, with CLIENT broadcasting from 0.0.0.0 to 255.255.255.255 (UDP port 67 to 68).
2. The Offer and ACK came from 192.168.1.10 server IP and offered 192.168.1.24.
3. The ACK options gave a 13 minutes lease time, subnet mask 255.255.255.0, router 192.168.1.1 and DNS server 192.168.1.10.
4. Filtered with `dns` and saw CLIENT send a standard query for fileserver.corp.local (type A) to 192.168.1.10 over UDP port 53.
5. The DNS server replied with the A record 192.168.1.40.


**Key commands or settings**

```
ipconfig /release
ipconfig /renew
ipconfig /flushdns
nslookup fileserver.corp.local

Filters: dhcp
         dns
         dns.qry.name == "fileserver.corp.local"
```

**Proof**

![DHCP Filter on Wireshark with four packets listed](screenshots/day_6_10_dhcp_packet.png)
![The dns filter showing the query and response](screenshots/day_6_11_dns_query_response.png)



## Summary

- **What went well:** DHCP and DNS worked end to end. CLIENT got its lease from DC with the correct gateway and DNS, and both the A record and the CNAME resolved from CLIENT. In Wireshark I identified the full DHCP Discover, Offer, Request and ACK exchange and the DNS query and response, and matched them to what I had configured.

- **Skills practised:** Installing a DHCP Server role, creating DNS Server records, reading DHCP and DNS traffic with Wireshark display filters.