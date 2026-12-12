$disks = Get-AzDisk -ResourceGroupName 'mate-azure-task-5'

$unattachedDisks = $disks | Where-Object {
    $_.DiskState -eq 'Unattached'
}

$outputPath = Join-Path -Path $PSScriptRoot -ChildPath 'result.json'

$unattachedDisks | ConvertTo-Json -AsArray -Depth 10 | Out-File -Path $outputPath