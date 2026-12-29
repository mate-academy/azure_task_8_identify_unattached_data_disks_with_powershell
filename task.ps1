$disks = Get-AzDisk -ResourceGroupName "mate-azure-task-5"
$unattachedDisks = $disks |
    Where-Object { $_.DiskState -eq "Unattached" }
ConvertTo-Json -InputObject @($unattachedDisks) -Depth 10 |
    Set-Content "$PSScriptRoot/result.json"