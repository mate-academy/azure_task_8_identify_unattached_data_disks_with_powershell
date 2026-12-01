$resourceGroupName = "mate-azure-task-5"
$resultPath = Join-Path $PSScriptRoot "result.json"

$unattachedDisks = Get-AzDisk -ResourceGroupName $resourceGroupName |
    Where-Object { $_.DiskState -eq "Unattached" }


$unattachedDisks | ConvertTo-Json -Depth 3 | Out-File -FilePath $resultPath -Encoding utf8

Write-Output "Found $(@($unattachedDisks).Count) unattached disk(s). Result saved to $resultPath"
