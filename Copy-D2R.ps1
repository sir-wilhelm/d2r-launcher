$drive = "D:"
$source = "C:\Program Files (x86)\Diablo II Resurrected"
$source = "$drive\Battle.net\Diablo II Resurrected - 1"
$destinations = @(
    "$drive\Battle.net\Diablo II Resurrected - 0",
    "$drive\Battle.net\Diablo II Resurrected - 2",
    "$drive\Battle.net\Diablo II Resurrected - 3",
    "$drive\Battle.net\Diablo II Resurrected - 4",
    "$drive\Battle.net\Diablo II Resurrected - 5",
    "$drive\Battle.net\Diablo II Resurrected - 6",
    "$drive\Battle.net\Diablo II Resurrected - 7",
    "$drive\Battle.net\Diablo II Resurrected - 8"
)

$exes = Get-ChildItem $source -Filter D*.exe
$itemsToSymLink = Get-ChildItem $source -Exclude D*.exe

foreach ($destination in $destinations) {
    if (Test-Path $destination) { Remove-Item -Path "$destination\*" -Recurse -Force }
    else { New-Item -ItemType Directory -Path $destination }
    $exes | ForEach-Object { Copy-Item -Path $_ -Destination $destination }
    $itemsToSymLink | ForEach-Object { New-Item -ItemType SymbolicLink -Path "$destination\$($_.Name)" -Target "$_" }
}
