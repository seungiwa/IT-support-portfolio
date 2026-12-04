# Windows 11 deployment checklist

**Machine name:** CLIENT  |  **Date:** 04-12-2026  |  **Done by:** Seun Giwa

## Before you start
- [ ] Back up the user's files (or confirm none are stored locally)
- [ ] Note the old computer name and the user's OU
- [ ] Windows 10 installation media ready
- [ ] Domain admin or join credentials available

## Install
- [ ] Boot from media and install Windows 11
- [ ] Set the computer name to CLIENT
- [ ] Set the client's DNS server to the domain controller (192.168.1.10)
- [ ] Confirmed `nslookup corp.local` returned the DC's address.
- [ ] Connect to the network and confirm it received an IP address

## Join and configure
- [ ] Join the domain - corp.local
- [ ] Run `gpupdate /force` and confirm policies applied with `gpresult /r`
- [ ] Install Windows updates
- [ ] Install required apps: Notepad++, WInRar
- [ ] Confirm Defender and the firewall are on

## Verify and hand over
- [ ] Sign in as the user and confirm the mapped drive and email work
- [ ] Update the asset record
- [ ] Record the time taken: 60 minutes
- [ ] Hand over and confirm the user is happy
