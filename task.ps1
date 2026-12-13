$resourceGroupName = "mate-azure-task-5"
$resultPath = Join-Path $PSScriptRoot "result.json"

$unattachedDisks = @(
    Get-AzDisk -ResourceGroupName $resourceGroupName |
        Where-Object { $_.DiskState -eq "Unattached" }
)

$unattachedDisks |
    ConvertTo-Json -Depth 10 |
    Set-Content -Path $resultPath -Encoding utf8

Write-Host "Found $($unattachedDisks.Count) unattached disk(s)."
Write-Host "Result saved to $resultPath"
