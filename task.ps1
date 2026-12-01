$resourceGroup = "mate-azure-task-5"

$disks = Get-AzDisk -ResourceGroupName $resourceGroup

$unattachedDisks = @(
    $disks | Where-Object { $_.DiskState -eq "Unattached" }
)

$resultPath = Join-Path $PSScriptRoot "result.json"

$unattachedDisks | ConvertTo-Json -Depth 10 |
    Set-Content -Path $resultPath

Write-Host "Found $($unattachedDisks.Count) unattached disks."