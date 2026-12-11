# NovaEdge Workstation Security

A Windows Server and Active Directory lab for managing departmental file access and configuring baseline workstation security policies.

## Overview

The lab uses the `novaedge.local` Active Directory domain to organize users into departmental security groups. A central SMB share, `CompanyData`, hosts separate folders for Administration, Finance, IT, and Sales. NTFS permissions control access to each department's folder, while SMB share permissions provide an additional access layer.

The project also includes a Group Policy Object named `GPO_Workstation_Security`, configured with Windows Defender Firewall settings and a removable-disk write restriction.

## Lab environment

| Component | Configuration |
|---|---|
| Organization | NovaEdge Services Ltd. |
| Domain | `novaedge.local` |
| Azure virtual machine | `DC01` |
| Server roles | Active Directory Domain Services, DNS, SMB file services, Group Policy management |
| Virtual machines | One |
| SMB share | `\\DC01.novaedge.local\CompanyData` |
| Share path | `C:\CompanyData` |
| Group Policy Object | `GPO_Workstation_Security` |

The administrator connects to `DC01` from a separate local computer using Remote Desktop. The local computer is not a second domain-joined VM.

## Active Directory access model

Departmental global security groups:

- `GG_Administration`
- `GG_Finance`
- `GG_IT`
- `GG_Sales`

Each group is assigned Modify permission on its corresponding folder:

| Folder | Security group | NTFS permission |
|---|---|---|
| `Administration` | `GG_Administration` | Modify |
| `Finance` | `GG_Finance` | Modify |
| `IT` | `GG_IT` | Modify |
| `Sales` | `GG_Sales` | Modify |

SYSTEM and local Administrators retain Full Control. The final SMB share permissions are:

| Domain principal | Share permission |
|---|---|
| `NOVAEDGE\Domain Users` | Change |
| `NOVAEDGE\Domain Admins` | Full |

Access-Based Enumeration is enabled on the share so users see only folders they can access.

## Group Policy configuration

`GPO_Workstation_Security` is enabled and linked to the `NovaEdge/Computers/Workstations` OU.

Configured settings:

- Windows Defender Firewall is enabled for the Domain, Private, and Public profiles.
- Inbound connections are blocked.
- Outbound connections are allowed.
- `Removable Disks: Deny write access` is enabled.

## Validation

The lab evidence confirms:

- The four departmental folders exist under `C:\CompanyData`.
- Access-Based Enumeration is enabled on `CompanyData`.
- Each departmental security group has Modify permission on its corresponding folder.
- The final SMB share ACL grants Domain Users Change and Domain Admins Full.
- Sample memberships were verified for Michael Adeyemi (`GG_IT`), Daniel Okoro (`GG_Finance`), and Samuel Odeh (`GG_Administration`).
- The captured access check for Michael returned access granted for the IT folder and a path-not-found result for Finance.

The Finance result is consistent with Access-Based Enumeration hiding a folder from a user without permission. The test was performed in the single-VM lab and is not presented as a full client-side access validation.

## Scope

This project was built with one Azure VM. `DC01` hosts the domain controller, DNS, and file-server roles. The GPO configuration is documented, but application of the workstation policies to a separate domain-joined endpoint has not been validated because no second VM was created.

The lab demonstrates core Active Directory, SMB, NTFS, and Group Policy configuration. It is not a production reference architecture; production environments should separate domain controller and file-server roles and validate policy enforcement on dedicated client endpoints.

## Project contents

- `architecture/` — lab architecture diagram
- `docs/` — architecture, implementation, security controls, and validation details
- `evidence/` — screenshots supporting configuration and validation
- `scripts/` — PowerShell scripts for exporting configuration and validation data
