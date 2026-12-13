#Requires -Modules TUN.CredentialManager

$scriptRoot = $PSScriptRoot

$farmClients = @(
    #@{ Account = "Pyro2";    ClientNumber = "2" }
    #@{ Account = "PyroAlt1"; ClientNumber = "3" }
    @{ Account = "Pyro2";    ClientNumber = "2"; Mod = "partial" }
    @{ Account = "PyroAlt1"; ClientNumber = "3"; Mod = "main" }
    @{ Account = "Jay2";     ClientNumber = "4"; Mod = "main" }
    @{ Account = "PyroAlt2"; ClientNumber = "5"; Mod = "main" }
    @{ Account = "PyroAlt3"; ClientNumber = "6"; Mod = "main" }
    @{ Account = "PyroAlt4"; ClientNumber = "7"; Mod = "main" }
    @{ Account = "PyroAlt5"; ClientNumber = "8"; Mod = "main" }
)

foreach ($client in $farmClients) {
    if (-not (Get-Process d2r | Where-Object { $_.Path -like "*- $($client.ClientNumber)*" })) {
        & "$scriptRoot\LaunchD2R.ps1" @client -LaunchMode direct -Region us
        Start-Sleep 10
    }
}
