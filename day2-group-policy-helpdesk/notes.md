# Day 2: Group Policy, Helpdesk Drills and PC Rebuild

**Date:** 04 December 2026  
**Time spent:** 2 hours

## Overview

Configured and tested Group Policy Objects (GPOs) in the `corp.local` domain, simulated common IT support incidents, and rebuilt a Windows client computer. Practised Active Directory administration, user account troubleshooting, domain joining and post-deployment verification.

## Goal

- Configure and apply Group Policy to domain users and departmental OUs.
- Diagnose and resolve common helpdesk issues using Active Directory and Windows administration tools.
- Rebuild a Windows client PC and reconnect it to the domain.
- Verify that the required Group Policies and applications are working after deployment.

## Assignments covered

- [Assignment 1: Apply Group Policy](#assignment-1-apply-group-policy)
- [Assignment 2: Helpdesk Drills](#assignment-2-helpdesk-drills)
- [Assignment 3: Rebuild a PC](#assignment-3-rebuild-a-pc)

---

## Assignment 1: Apply Group Policy

### What I did

1. Created a domain password policy enforcing a minimum password length of 10 characters.
2. Configured an account lockout policy to lock accounts after five unsuccessful sign-in attempts. Configured administrator unlocking for locked accounts.
3. Created a **Block Control Panel** GPO to restrict access to Control Panel and related settings. Linked it to the HR OU.
4. Created a **Map SharedDrive** GPO to automatically map a network drive for users in the Sales OU.
5. Configured the precedence of the password and lockout policies, assigning precedence values of 1 and 2 respectively.
6. Applied the updated policies using `gpupdate /force`.
7. Used `gpresult /r` to inspect the applied Group Policy settings on the client.
8. Tested the departmental policies by signing in with accounts belonging to the relevant OUs.

### Key commands and settings

**Commands**

```cmd
gpupdate /force
gpresult /r
```

**Configured Group Policies**

| Policy name | Configuration | Applied to |
|---|---|---|
| Password Policy | Minimum password length: 10 characters | Domain: corp.local |
| Account Lockout Policy | Lockout after 5 failed attempts | Domain: corp.local |
| Block Control Panel | Restricts Control Panel access | HR OU |
| Map SharedDrive | Maps a shared network drive | Sales OU |

### Evidence

**1. Group Policy Management dashboard**

![Group Policy Management showing domain, OUs and associated policies](screenshots/day2_01_gpo_dashboard.png)

**2. Account lockout policy configuration**

![Account lockout policy settings](screenshots/day2_02_lockout_policy.png)

**3. Password policy configuration**

![Password policy settings](screenshots/day2_03_password_policy.png)

**4. Block Control Panel policy**

![Block Control Panel policy configuration](screenshots/day2_04_block_control_panel.png)

**5. Map SharedDrive policy**

![Map SharedDrive policy configuration](screenshots/day2_05_map_shared_drive.png)

**6. Shared drive mapping verification**

![gpresult output and mapped shared drive](screenshots/day2_06_shareddrive_result.png)

**7. Control Panel restriction verification**

![gpresult output and Control Panel restriction notification](screenshots/day2_07_blockControlPanel.png)

---

## Assignment 2: Helpdesk Drills

### What I did

1. Simulated three common helpdesk incidents in the `corp.local` domain, one at a time.
2. Investigated each incident using the Domain Controller and Windows client.
3. Identified the underlying causes and applied appropriate fixes.
4. Verified that each issue was resolved from the client's perspective.
5. Captured screenshots before and after troubleshooting to document the resolution process.

### Key commands and settings

```cmd
gpupdate /force
gpresult /r
```

### Fault 1: Locked-out user account

**Problem:** A user in the HR department could not sign in to CLIENT. Windows displayed the message:

`The referenced account is currently locked out and may not be logged on to.`

**Cause:** The account lockout policy had locked the account after five unsuccessful password attempts.

**Resolution:**

1. Opened Active Directory Users and Computers on DC.
2. Located the affected user account.
3. Opened the account's Properties and selected the Account tab.
4. Selected **Unlock account** and applied the change.

**Verification:** The user successfully signed in to CLIENT, and the account was no longer locked.

**Time taken:** 10 minutes.

**Evidence**

![Windows sign-in screen showing account lockout message](screenshots/day2_08_LoggedOutUser.png)

![Active Directory account properties showing unlock option](screenshots/day2_09_LoggedOutUser2.png)

### Fault 2: Forgotten password

**Problem:** An IT department user could not sign in to CLIENT because they had forgotten their password.

**Cause:** The user had forgotten the password. The account was enabled and was not locked out.

**Resolution:**

1. Confirmed the user's identity.
2. Opened Active Directory Users and Computers on DC.
3. Located the affected user account and selected **Reset Password**.
4. Assigned a temporary password.
5. Enabled **User must change password at next logon**.

**Verification:** The user signed in using the temporary password, was prompted to create a new password and successfully accessed the desktop.

**Time taken:** 10 minutes.

**Evidence**

![Active Directory Reset Password dialog showing the change-at-next-logon option](screenshots/day2_10_reset_password.png)

![CLIENT sign-in screen prompting the user to change password](screenshots/day2_11_password_change.png)

### Fault 3: User assigned to the wrong OU

**Problem:** An IT department user could not access Control Panel and related settings after signing in to CLIENT.

**Cause:** The user's account was mistakenly located in the HR OU, where the Block Control Panel GPO was applied.

**Resolution:**

1. Opened Active Directory Users and Computers.
2. Located the affected user account in the HR OU.
3. Selected **Move** and transferred the account to the IT OU.
4. Ran `gpupdate /force` on CLIENT.
5. Signed out and signed back in to refresh the user policy.

**Verification:**

- The user could access Control Panel again.
- Ran `gpresult /r` on CLIENT.
- Confirmed that Block Control Panel was no longer listed among the user's applied GPOs.

**Time taken:** 15 minutes.

**Evidence**

![Active Directory showing the user account in the wrong HR OU](screenshots/day2_12_WrongOU_Before.png)

![gpresult output showing Block Control Panel no longer applied after the OU change](screenshots/day2_13_WrongOU_After.png)

---

## Assignment 3: Rebuild a PC

### What I did

1. Booted CLIENT from Windows installation media and performed a clean Windows installation.
2. Set the computer name to `CLIENT`.
3. Connected the client to `DC-LAN` and confirmed that it received IP address `192.168.1.24` through DHCP.
4. Confirmed that the default gateway was `192.168.1.1` (pfSense).
5. Configured the client's DNS server to use the Domain Controller at `192.168.1.10`.
6. Ran `nslookup corp.local` and confirmed that the domain name resolved to the Domain Controller's address.
7. Removed the old CLIENT computer account from Active Directory Users and Computers to allow the rebuilt machine to reuse the computer name.
8. Joined CLIENT to the `corp.local` domain using domain administrator credentials and restarted the machine.
9. Signed in using the domain administrator account (`CORP\Administrator`) and confirmed that the computer object appeared in Active Directory.
10. Ran `gpupdate /force` and `gpresult /r` to verify the application of Group Policy.
11. Installed approved applications, including Notepad++ and WinRAR, and launched them to confirm successful installation.
12. Created a Windows deployment checklist to document the rebuild procedure for future use.

### Key commands and settings

**Network and DNS verification**

```cmd
ipconfig /all
nslookup corp.local
```

**Group Policy verification**

```cmd
gpupdate /force
gpresult /r
```

**Deployment configuration**

| Setting | Value |
|---|---|
| Computer name | CLIENT |
| Domain | corp.local |
| Client IP address | 192.168.1.24 |
| IP assignment | DHCP |
| Default gateway | 192.168.1.1 |
| DNS server | 192.168.1.10 |

### Evidence

**1. Windows System information showing domain membership**

![Windows System page showing CLIENT.corp.local](screenshots/day2_14_client_domain_joined.png)

**2. Active Directory computer object**

![Active Directory Users and Computers showing CLIENT computer object](screenshots/day2_15_computer_ou.png)

**3. Installed applications**

![Installed applications after Windows rebuild](screenshots/day2_16_installed_apps.png)

### Deployment documentation

Created a reusable Windows deployment checklist covering preparation, installation, domain joining, configuration, verification and handover.

[Windows Deployment Checklist](windows-deployment-checklist.md)

---

## GPO summary

| Policy name | Setting | Applied to | Verification |
|---|---|---|---|
| Password Policy | Minimum password length: 10 | Domain: corp.local | `gpresult /r` |
| Account Lockout Policy | Lockout after 5 failed attempts | Domain: corp.local | `gpresult /r` |
| Block Control Panel | Restricts Control Panel access | HR OU | `gpresult /r` |
| Map SharedDrive | Maps network drive | Sales OU | `gpresult /r` |

## Troubleshooting summary

| Incident | Root cause | Resolution | Time taken |
|---|---|---|---|
| Locked-out account | Five unsuccessful sign-in attempts | Unlocked account in ADUC | 10 minutes |
| Forgotten password | User forgot password | Reset password and required change at next logon | 10 minutes |
| Control Panel inaccessible | User account in incorrect OU | Moved user to IT OU and refreshed policy | 15 minutes |

## Skills practised

- Group Policy Management and GPO configuration.
- Password and account lockout policy administration.
- Group Policy precedence and application.
- Active Directory user account administration.
- Account unlocking and password resets.
- Organizational Unit management.
- Group Policy troubleshooting using `gpupdate` and `gpresult`.
- Windows clean installation and deployment.
- Domain joining and computer account management.
- DHCP and DNS configuration verification.
- Application installation and post-deployment testing.
- Technical documentation and deployment checklists.

## Summary

- **What went well:** Successfully configured four Group Policies for the `corp.local` domain and verified their application. Simulated and resolved three helpdesk incidents involving account lockout, forgotten passwords and incorrect OU assignment. Rebuilt CLIENT, rejoined it to the domain, verified Group Policy application and installed approved applications.
