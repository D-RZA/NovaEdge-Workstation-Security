# Read-only export of departmental NTFS ACLs. Run elevated on DC01.
$ErrorActionPreference = 'Stop'
$Root = 'C:\CompanyData'
$ReportDir = Join-Path (Split-Path -Parent $PSScriptRoot) 'reports'
New-Item -ItemType Directory -Path $ReportDir -Force | Out-Null
$Departments = 'Administration','Finance','IT','Sales'
$Rows = foreach ($Department in $Departments) {
    $Path = Join-Path $Root $Department
    if (-not (Test-Path -LiteralPath $Path)) { Write-Warning "Missing folder: $Path"; continue }
    foreach ($Ace in (Get-Acl -LiteralPath $Path).Access) {
        [pscustomobject]@{
            Folder = $Department
            Identity = $Ace.IdentityReference.Value
            Rights = $Ace.FileSystemRights.ToString()
            Type = $Ace.AccessControlType.ToString()
            IsInherited = $Ace.IsInherited
            InheritanceFlags = $Ace.InheritanceFlags.ToString()
            PropagationFlags = $Ace.PropagationFlags.ToString()
        }
    }
}
$Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -Path (Join-Path $ReportDir 'Department-NTFS-ACLs.csv')
Write-Host "Saved reports\Department-NTFS-ACLs.csv"
