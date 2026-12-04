$Instructions = (Get-Content -Path (Join-Path -Path $PSScriptRoot -ChildPath "Input.txt")).ToCharArray()

$CurrentWaypoint = [char]"r"
$WaypointOrder = "roygbv"
$TotalDistance = 0

foreach ($Instruction in $Instructions) {
  if ($CurrentWaypoint -eq $Instruction) {
    $TotalDistance += $WaypointOrder.Length
    continue
  }

  $CurrIndex = $WaypointOrder.IndexOf($CurrentWaypoint)
  $InstructionIndex = $WaypointOrder.IndexOf($Instruction)
  $Difference = $InstructionIndex - $CurrIndex

  if ($Difference -gt 0) {
    $TotalDistance += ($InstructionIndex - $CurrIndex)
  } else {
    $TotalDistance += ($WaypointOrder.Length - [Math]::Abs($Difference))
  }

  $CurrentWaypoint = $Instruction
}

Write-Output "Total distance: $TotalDistance"
