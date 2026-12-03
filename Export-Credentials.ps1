Import-Module TUN.CredentialManager

function GetCred {
    param([string]$Target)

    $cred = Get-StoredCredential -Target $Target

    if ($null -ne $cred) {
        return $cred
    } else {
        Write-Host "Credential for target '$Target' not found." -ForegroundColor Red
    }
}

$targets = @(
    "b.net/Pyro2"
    "b.net/PyroAlt1"
    "b.net/PyroAlt2"
    "b.net/PyroAlt3"
    "b.net/PyroAlt4"
    "b.net/PyroAlt5"
    "b.net/Jay2"
)

$exportPath = "ImportCredentials.ps1"

"Import-Module TUN.CredentialManager`n" | Out-File -FilePath $exportPath

foreach ($target in $targets) {
   $cred = GetCred $target
   if ($null -ne $cred) {
       "New-StoredCredential -Target `"$target`" -UserName `"$($cred.UserName)`" -Password '$($cred.GetNetworkCredential().Password)' -Persist LocalMachine | Out-Null`n" |  Out-File -FilePath $exportPath -Append
   }
}
