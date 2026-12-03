$InputIds = Get-Content -Path (Join-Path -Path $PSScriptRoot -ChildPath "Input.txt")

$NumOfCommonIds = 3
$GroupedIds = $InputIds | Group-Object
$TopIds = ($GroupedIds | Sort-Object -Property Count -Descending | Select-Object -First $NumOfCommonIds).Name
$BottomIds = ($GroupedIds | Sort-Object -Property Count | Select-Object -First $NumOfCommonIds).Name
$TopResult = $BottomResult = 1

foreach ($Id in $TopIds) {
  $TopResult *= $Id
}

foreach ($Id in $BottomIds) {
  $BottomResult *= $Id
}

Write-Output "Product of the $($NumOfCommonIds) most common IDs: $TopResult"
Write-Output "Product of the $($NumOfCommonIds) least common IDs: $BottomResult"
