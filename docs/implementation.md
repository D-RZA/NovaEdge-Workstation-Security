# Implementation

## Active Directory

Domain: `novaedge.local`

Departmental global security groups:

- `GG_Administration`
- `GG_Finance`
- `GG_IT`
- `GG_Sales`

Sample memberships verified during the lab:

| User | Group |
|---|---|
| `michael.adeyemi` | `GG_IT` |
| `daniel.okoro` | `GG_Finance` |
| `samuel.odeh` | `GG_Administration` |

## File services

The `CompanyData` share publishes `C:\CompanyData` over SMB. Its departmental folders are:

- `C:\CompanyData\Administration`
- `C:\CompanyData\Finance`
- `C:\CompanyData\IT`
- `C:\CompanyData\Sales`

Each corresponding departmental group has Allow / Modify permission on its folder. SYSTEM and `BUILTIN\Administrators` have Full Control.

The final share permissions are:

| Principal | Permission |
|---|---|
| `NOVAEDGE\Domain Users` | Change |
| `NOVAEDGE\Domain Admins` | Full |

Access-Based Enumeration is enabled. Share creation settings show caching and BranchCache disabled and data encryption enabled.

## Group Policy

GPO: `GPO_Workstation_Security`

The GPO is enabled and linked to the `NovaEdge/Computers/Workstations` OU. Its configured settings include:

- Windows Defender Firewall enabled for Domain, Private, and Public profiles.
- Inbound connections blocked and outbound connections allowed.
- `Removable Disks: Deny write access` enabled.

The GPO report was generated on `DC01` with:

```powershell
Get-GPOReport -Name "GPO_Workstation_Security" -Domain "novaedge.local" -ReportType Html -Path "C:\GPO_Workstation_Security_Report.html"
```

`gpupdate /force` was run during implementation. A policy refresh command does not by itself confirm that the settings were applied to a separate workstation.
