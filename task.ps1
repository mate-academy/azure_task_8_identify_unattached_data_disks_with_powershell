$resourceGroup = "RGfromPwsh"

$disks = Get-AzDisk -ResourceGroupName $resourceGroup

$unattachedDisks = $disks | where-object {$_.Diskstate -eq "Unattached"}

$resultPath = Join-Path $PSScriptRoot "result.json"

convert-tojson -inputobject $unattachedDisks | Set-Content -Path $resultPath

