# Security Controls

| Control | Configuration | Purpose |
|---|---|---|
| Departmental AD groups | Global security group for each department | Manage access through group membership |
| NTFS permissions | Department group: Modify on its own folder; SYSTEM and Administrators: Full Control | Restrict file-system access by department |
| SMB share permissions | Domain Users: Change; Domain Admins: Full | Set the share-level access boundary |
| Access-Based Enumeration | Enabled on `CompanyData` | Hide folders users cannot access |
| SMB encryption | Enabled in share creation settings | Encrypt SMB traffic for the share |
| Windows Defender Firewall | Domain, Private, and Public profiles On; inbound Block; outbound Allow | Apply the configured firewall profile policy |
| Removable disk write restriction | `Removable Disks: Deny write access` enabled | Block write access to removable disks when the GPO applies |

## Permission model

SMB share permissions and NTFS permissions are separate layers. Effective access to a file must be allowed by both. The Domain Users share permission does not override the departmental NTFS permissions.

Access-Based Enumeration controls folder visibility. It does not replace NTFS permissions.

## Policy scope

The firewall and removable-disk settings are configured in `GPO_Workstation_Security`, linked to the `NovaEdge/Computers/Workstations` OU. Application of these settings to a separate workstation has not been validated in this one-VM lab.
