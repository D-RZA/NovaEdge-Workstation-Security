# Architecture and Scope

## Architecture

The lab consists of one Azure Windows Server VM named `DC01`, joined to the `novaedge.local` domain. The VM hosts Active Directory Domain Services, DNS, SMB file services, and Group Policy management.

The administrator connects to `DC01` from a separate local Windows computer using Remote Desktop. That computer is an administration endpoint; it is not a second VM or a domain-joined workstation in this lab.

![NovaEdge lab architecture](../architecture/novaedge-lab-architecture.svg)

## Services

- **Active Directory Domain Services:** domain accounts and departmental security groups.
- **DNS:** name resolution for `novaedge.local`.
- **SMB file services:** the `CompanyData` share at `C:\CompanyData`.
- **Group Policy:** `GPO_Workstation_Security`, linked to the `NovaEdge/Computers/Workstations` OU.

## Departmental folders

```text
C:\CompanyData
├── Administration  — GG_Administration
├── Finance         — GG_Finance
├── IT              — GG_IT
└── Sales            — GG_Sales
```

Each departmental group has Modify permission on its corresponding folder. SYSTEM and local Administrators retain Full Control. Share-level permissions are configured separately from NTFS permissions.

## Scope

The project demonstrates AD DS, SMB, NTFS permissions, Access-Based Enumeration, and Group Policy configuration on a single server VM. No second domain-joined workstation was created, so workstation-side GPO application and enforcement have not been validated.

The combined domain-controller and file-server roles are suitable for this lab demonstration, not a production deployment design.
