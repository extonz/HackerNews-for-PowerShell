 
$AppName = "Hacker News for PowerShell"
$Version = "1.0.0"

Write-Host $AppName v$Version -foregroundcolor Red


. "$PSScriptRoot/src/helpers.ps1"
. "$PSScriptRoot/src/auth.ps1"
. "$PSScriptRoot/src/hnAPI.ps1"
. "$PSScriptRoot/src/UI.ps1"

Show-MainMenu