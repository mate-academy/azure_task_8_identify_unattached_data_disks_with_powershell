$resourceGroupName = "mate-azure-task-5"
$resultPath = Join-Path -Path $PSScriptRoot -ChildPath "result.json"

$unattachedDisks = Get-AzDisk -ResourceGroupName $resourceGroupName | Where-Object { $_.DiskState -eq "Unattached" }
$unattachedDisks | ConvertTo-Json -Depth 4 | Set-Content -Path $resultPath
