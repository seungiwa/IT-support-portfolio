<#
.SYNOPSIS
    Creates lab users in Active Directory from users.csv.

.DESCRIPTION
    Reads FirstName, LastName, Username and Department from users.csv and
    creates each user in the OU named after the department.
    Lab use only. The OUs (Sales, IT, HR) must already exist.

.NOTES
    Author : TODO your name
    Date   : TODO
    Run on : DC01, in an elevated PowerShell window, from the scripts folder.
#>

Import-Module ActiveDirectory

# TODO: change to your own domain
$domainDN  = "DC=corp,DC=local"
$upnSuffix = "corp.local"

# The password is typed at run time so it is never stored in this file
$password = Read-Host "Enter the initial password for new users" -AsSecureString

Import-Csv "$PSScriptRoot\users.csv" | ForEach-Object {
    $ou = "OU=$($_.Department),$domainDN"
    try {
        New-ADUser `
            -Name "$($_.FirstName) $($_.LastName)" `
            -GivenName $_.FirstName `
            -Surname $_.LastName `
            -SamAccountName $_.Username `
            -UserPrincipalName "$($_.Username)@$upnSuffix" `
            -Path $ou `
            -AccountPassword $password `
            -ChangePasswordAtLogon $true `
            -Enabled $true
        Write-Host "Created $($_.Username) in $($_.Department)" -ForegroundColor Green
    }
    catch {
        Write-Host "FAILED $($_.Username): $($_.Exception.Message)" -ForegroundColor Red
    }
}
