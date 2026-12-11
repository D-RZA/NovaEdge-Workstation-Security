# Read-only export of departmental AD group membership. Run on DC01 with ActiveDirectory module.
$ErrorActionPreference = 'Stop'
Import-Module ActiveDirectory
$ReportDir = Join-Path (Split-Path -Parent $PSScriptRoot) 'reports'
New-Item -ItemType Directory -Path $ReportDir -Force | Out-Null
$Groups = 'GG_Administration','GG_Finance','GG_IT','GG_Sales'
$Rows = foreach ($Group in $Groups) {
    Get-ADGroupMember -Identity $Group | ForEach-Object {
        [pscustomobject]@{
            Group = $Group
            Name = $_.Name
            SamAccountName = $_.SamAccountName
            ObjectClass = $_.ObjectClass
        }
    }
}
$Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -Path (Join-Path $ReportDir 'Department-Group-Members.csv')
Write-Host "Saved reports\Department-Group-Members.csv"
