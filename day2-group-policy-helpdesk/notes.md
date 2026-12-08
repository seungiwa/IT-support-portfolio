# Day 2: Group Policy, helpdesk drills, PC rebuild

**Date:** 04 12 2026  |  **Time spent:** 2 hrs

## Goal

*Apply group policy to OUs in domain - corp.local.*
*Diagnose and fix everyday helpdesk issues*
*Rebuild Client PC*


## Assignments covered

- [Assignment 1: Apply Group Policy](#assignment-1-apply-group-policy)
- [Assignment 2: Helpdesk drills](#assignment-2-helpdesk-drills)
- [Assignment 3: Rebuild a PC](#assignment-3-rebuild-a-pc)

## Assignment 1: Apply Group Policy


**What I did**

- Created Password and lockout policy which enforces 10-character minimum, locks account after 5 wrong attempts and can only be unlocked by an administrator; applied both to domain - corp.local
- Created "Block Control Panel" policy - restricts user from accessing the Control Panel; applied to the HR OU.
- Created "Map SharedDrive" policy - It allows a network drive/folder to be mapped to a user's account in the specified OU. ; applied to Sales OU.
- Set the precedence number of Password and Lockout policy to 1 and 2 respectively (Lower precedence indicates higher priority)
- Applied gpupdate /force and "gpresults"


**Key commands or settings**

```
gpupdate /force
gpresult /r

```

**Proof**

*Group policy management dashboard showing the domain - corp.local, OUs and its associated policies.*
![Group Policy Management Dashboard](screenshots/day2_01_gpo_dashboard.png)

*Account lockout policy and its associated settings.*
![Lockout Policy Configuration](screenshots/day2_02_lockout_policy.png)

*Password policy and its associated settings.*
![Password Policy Configuration](screenshots/day2_03_password_policy.png)

*Block control panel policy and its associated settings.*
![Control Panel Policy Configuration](screenshots/day2_04_block_control_panel.png)

*Map shared drive policy and its associated settings.*
![Map Shared Drive Policy Configuration](screenshots/day2_05_map_shared_drive.png)

*`gpresults /r` showing the applied policy (Map SharedDrive) in the command line; Windows Explorer showing the mapped SharedDrive in Sales OU .*
![gpresults and mapped SharedDrive](screenshots/day2_06_shareddrive_result.png)

*`gpresults /r` showing the applied policy (Block Control Panel) in the command line; Windows Explorer showing the Control Panel restriction notification in HR OU .*
![gpresults and mapped SharedDrive](screenshots/day2_07_blockControlPanel.png)



## Assignment 2: Helpdesk drills

**What I did**

- Created three common helpdesk faults on the corp.local domain, one at a time, and fixed each from DC and CLIENT.
- Fault 1: Unlocked a user whose account was locked out after repeated wrong passwords.
- Fault 2: Reset a forgotten password and forced a change at next sign-in.
- Fault 3: Moved a user from the wrong OU back to Sales so the drive-mapping policy
 
- Took a screenshot before and after each fix and recorded the problem, cause, fix, verification and time for each one below.

**Key commands or settings**

```
gpupdate /force
gpresult /r
```


### Fault 1: Locked-out user
- **Problem:**  A HR user reported that they could not sign in to the CLIENT and saw the reference "```The referenced account is currently logged out and can not be logged on to```"
- **Cause:** The account lockout policy (locks after 5 wrong attempts) had locked the account after repeated wrong password.
- **Fix:** Located the user's account from the Sales OU in Domain - corp.local. Right clicked the user; clicked on "Properties", switched to "Account" tab, then ticked "Unlock Account"
- **Verified:** The user signed in successfully on the CLIENT PC; the account no longer showed "Account locked"
- **Time taken:** 10 minutes

*Sign-in screen displaying "Referenced account locked...".*
![A locked-out user account ](screenshots/day2_08_LoggedOutUser.png)

*Account tab for the user in Active Directory Users and Computers showing "Unlock account" available.*
![Locked account in Active Directory](screenshots/day2_09_LoggedOutUser2.png)


### Fault 2: Forgotten password
- **Problem:** An IT user reported they could not remember their password and could not sign in to CLIENT.
- **Cause:** The user had forgotten their password. The account itself was enabled and not locked out.
- **Fix:** After confirming the user's identity, opened Active Directory Users and Computers on DC, right-clicked the user, chose Reset Password, set a temporary password and ticked "User must change password at next logon".
- **Verified:** The user signed in to CLIENT with the temporary password, was prompted to choose a new one, and reached the desktop.
- **Time taken:** 10 minutes

*Reset Password dialog in Active Directory Users and Computers with "User must change password at next logon" ticked.*
![Reset Password in Active Directory](screenshots/day2_10_reset_password.png)


*CLIENT sign-in screen prompting the user to set a new password after the reset.*
![Password change prompt on sign-in](screenshots/day2_11_password_change.png)


### Fault 3: User in the wrong OU
- **Problem:** An IT user reported that they couldn't access the Control Panel and related settings after signing in.
- **Cause:** The user account was sitting in the HR OU, where "Block Control Panel" policy has been applied.
- **Fix:** Moved the user to the IT OU in Active Directory Users and Computers; right-click the user, choose "Move", select the IT OU; then ran `gpupdate /force` on CLIENT and signed out and back in.
- **Verified:** The user was able to access the "Control Panel" settings. `gpresult /r`shows that "Block Control Panel" policy is no longer listed under the user's GPO applied policies.  
- **Time taken:** 15 minutes

*Active Directory Users and Computers showing the IT user inside the HR OU.*

![User in the wrong OU](screenshots/day2_12_WrongOU_Before.png)


*Command prompt `gpresult /r` on CLIENT showing the "Block Control Panel" policy is no longer listed.*

![User OU after the move](screenshots/day2_13_WrongOU_After.png)



## Assignment 3: Rebuild a PC


**What I did**

- Booted CLIENT from the Windows 10 ISO and did a clean reinstall, wiping the old installation.
- Set the computer name back to CLIENT and confirmed it received 192.168.1.24 (DHCP) on DC-LAN with gateway 192.168.1.1 (pfSense).
- Set the client's DNS server to the domain controller (192.168.1.10), then confirmed `nslookup corp.local` returned the DC's address.
- Delete the old CLIENT computer account in Active Directory Users and Computers so the rebuilt machine could reuse the name.
- Joined CLIENT to corp.local from using a domain administrator account, then restarted.
- Signed in as a domain user (CORP\Administrator) and confirmed the computer object appeared in the correct OU.
- Ran `gpupdate /force` and `gpresult /r` to confirm Group Policy applied to the machine and user.
- Installed two approved apps: Notepad++, WinRar, then opened each one to confirm it launched.
- Wrote a one-page deployment checklist so the same rebuild can be repeated by anyone.

**Key commands or settings**

```

```

**Proof**

*Windows 10 System > About on CLIENT showing the full device name CLIENT.corp.local.*
![CLIENT System page showing domain membership](screenshots/day2_14_client_domain_joined.png)


*Active Directory Users and Computers showing the CLIENT computer object in the computer OU.*
![Computer object in Active Directory](screenshots/day2_15_computer_ou.png)

*Installed apps list showing the three apps added after the rebuild.*
![Installed apps](screenshots/day2_16_installed_apps.png)


**Deployment checklist:** [windows-deployment-checklist.md](windows-deployment-checklist.md)

## GPO summary

| Policy name | Setting | Applied to (OU) | Tested with |
| --- | --- | --- | --- |
| Lockout Policy | Minimum password length 10 | Domain(corp.local) | gpresult /r |
| Password Policy | Account lockout after 5 failed attempts | Domain(corp.local | gpresult /r |
| Block Control Panel | Blocks Control Panel and related settings | HR | gpresult /r |
| Map SharedDrive | Mapped a shared drive to a user account | Sales | gpresult /r |


## Summary

- **What went well:** 
	*Configured Group Policy for corp.local (password length, account lockout, mapped drive and Control Panel restriction) and confirmed each one with `gpupdate /force` and `gpresult /r`.*
	
	*Diagnosed and fixed five common helpdesk faults*
	
	*Rebuilt CLIENT pc by reinstalling Windows 10 and rejoining it to the domain.*
	
- **Skills practised:** 
	-	`Group Policy management` 
	-	`DNS troubleshooting` 
	-	`Active Directory administration`
	-	`Technical documentation`
