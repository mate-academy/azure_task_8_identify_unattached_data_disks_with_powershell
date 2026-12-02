# Write your code here
$disks = Get-AzDisk -ResourceGroupName mate-azure-task-5
$result = @()

foreach ($disk in $disks) {
  if ($disk.DiskState -eq "Unattached") {
    $result += $disk
  }
}

$resultPath = Join-Path -Path $PSScriptRoot -ChildPath 'result.json'
ConvertTo-Json -InputObject $result -Depth 100 |
  Set-Content -Path $resultPath -Encoding utf8