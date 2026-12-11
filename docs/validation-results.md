# Validation Results

The following results are supported by the captured lab evidence.

| Inspection or test | Observed result |
|---|---|
| `Get-SmbShare -Name CompanyData` | Share path `C:\CompanyData`; `FolderEnumerationMode` = `AccessBased` |
| Department folder listing | Administration, Finance, IT, and Sales exist |
| Department NTFS ACLs | Each matching `GG_*` group has Modify; SYSTEM and Administrators have Full Control |
| `Get-SmbShareAccess -Name CompanyData` | Domain Users = Change; Domain Admins = Full |
| Michael's group membership | Domain Users and `GG_IT` |
| Finance group membership | Daniel Okoro (`daniel.okoro`) |
| Daniel's group membership | Domain Users and `GG_Finance` |
| Samuel's group membership | Domain Users and `GG_Administration` |
| Michael's IT folder check | `IT ACCESS: GRANTED` |
| Michael's Finance folder check | Path-not-found result |
| GPO status | `GPO_Workstation_Security` = `AllSettingsEnabled` |
| Firewall policy report | Domain, Private, and Public profiles On; inbound Block; outbound Allow |
| Removable disk policy | `Removable Disks: Deny write access` = Enabled |

## Access-check qualification

The captured PowerShell test returned access granted for Michael's IT path and a path-not-found result for Finance. The membership evidence shows Michael in `GG_IT` and Daniel in `GG_Finance`. Since Access-Based Enumeration is enabled, hiding an inaccessible folder is consistent with the observed Finance result.

This test was performed in the single-VM lab. It is not a complete end-to-end test from a separate domain-joined workstation.

## Not validated

- Application of `GPO_Workstation_Security` to a separate domain-joined workstation.
- Firewall behavior on a separate workstation after policy application.
- Removable-disk write restriction on a target workstation.
- Daniel's Finance access and denial of access to other departmental folders from a separate client.
- Sales user membership and departmental access.
