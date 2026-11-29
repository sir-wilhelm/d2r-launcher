$source = "D:\Battle.net\Diablo II Resurrected - 1"
$destinations = @(
    "D:\Battle.net\Diablo II Resurrected - 0",
    "D:\Battle.net\Diablo II Resurrected - 2",
    "D:\Battle.net\Diablo II Resurrected - 3",
    "D:\Battle.net\Diablo II Resurrected - 4",
    "D:\Battle.net\Diablo II Resurrected - 5",
    "D:\Battle.net\Diablo II Resurrected - 6",
    "D:\Battle.net\Diablo II Resurrected - 7",
    "D:\Battle.net\Diablo II Resurrected - 8"
)

$exes = Get-ChildItem $source D*.exe
$itemsToSymLink = Get-ChildItem $source -Exclude D*.exe

foreach ($destination in $destinations) {
    Remove-Item -Path "$destination\*" -Recurse -Force
    $exes | ForEach-Object { Copy-Item -Path $_ -Destination $destination }
    $itemsToSymLink | ForEach-Object { New-Item -ItemType SymbolicLink -Path "$destination\$($_.Name)" -Target "$_" }
}

return

foreach ($destination in $destinations) {
    Remove-Item -Path "$destination\*" -Recurse -Force
    Copy-Item -Path "$source\*" -Destination $destination -Recurse -Force
    Write-Host "Copied to $destination"
}
