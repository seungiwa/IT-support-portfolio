# Subnetting: 192.168.1.0/24 into four equal subnets

**New prefix length:** /26  |  **Subnet mask:** 255.255.255.192  |  **Block size:** 64


| Subnet | Network address | First usable | Last usable | Broadcast | Usable hosts |
| --- | --- | --- | --- | --- | --- |
| 1 | 192.168.1.0 | 192.168.1.1 | 192.168.1.62 | 192.168.1.63 | 62 |
| 2 | 192.168.1.64 | 192.168.1.65 | 192.168.1.126 | 192.168.1.127 | 62 |
| 3 | 192.168.1.128 | 192.168.1.129 | 192.168.1.190 | 192.168.1.191 | 62 |
| 4 | 192.168.1.192 | 192.168.1.193 | 192.168.1.254 | 192.168.1.255 | 62 |

**How I worked it out:** 
I created 4 subnets. I borrowed 2 bits from the host portion (2² = 4), giving a mask of 255.255.255.192 (/26). So each subnet has 64 addresses, or 62 usable after removing the network and broadcast addresses. Starting at 192.168.1.0 and counting in blocks of 64 gave the four networks.
