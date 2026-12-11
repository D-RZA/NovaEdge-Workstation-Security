# Read-only export of the workstation security GPO. Run on DC01 with GroupPolicy module.
$ErrorActionPreference = 'Stop'
Import-Module GroupPolicy
$ReportDir = Join-Path (Split-Path -Parent $PSScriptRoot) 'reports'
New-Item -ItemType Directory -Path $ReportDir -Force | Out-Null
Get-GPOReport -Name 'GPO_Workstation_Security' -Domain 'novaedge.local' -ReportType Html `
    -Path (Join-Path $ReportDir 'GPO_Workstation_Security_Report.html')
Get-GPO -Name 'GPO_Workstation_Security' -Domain 'novaedge.local' |
    Select-Object DisplayName,Id,GpoStatus,CreationTime,ModificationTime |
    Export-Csv -NoTypeInformation -Encoding UTF8 -Path (Join-Path $ReportDir 'GPO-Status.csv')
Write-Host 'Saved GPO report and status CSV.'
