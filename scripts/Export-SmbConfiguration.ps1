# Read-only export of CompanyData share configuration and share ACL. Run elevated on DC01.
$ErrorActionPreference = 'Stop'
Import-Module SmbShare
$ReportDir = Join-Path (Split-Path -Parent $PSScriptRoot) 'reports'
New-Item -ItemType Directory -Path $ReportDir -Force | Out-Null
$Share = Get-SmbShare -Name 'CompanyData'
$Share | Select-Object Name,Path,Description,FolderEnumerationMode,EncryptData,CachingMode,BranchCache | 
    Export-Csv -NoTypeInformation -Encoding UTF8 -Path (Join-Path $ReportDir 'SMB-Share-Configuration.csv')
Get-SmbShareAccess -Name 'CompanyData' |
    Select-Object Name,ScopeName,AccountName,AccessControlType,AccessRight |
    Export-Csv -NoTypeInformation -Encoding UTF8 -Path (Join-Path $ReportDir 'SMB-Share-Permissions.csv')
Write-Host 'Saved SMB share configuration and permission CSVs.'
