function Show-Profile {
    Clear-Host 

    Write-Host ""
    Write-Host "$AppName" -ForegroundColor DarkYellow
    Write-Host "Profile" -ForegroundColor Cyan
    Write-Host ""

    $username = Read-Host "Enter your (or someone else's) hacker news username"
    if ([string]::IsNullOrWhiteSpace($username)) {
        return 
    }

    $user = Get-HNUser -Username $username

    Clear-Host

    Write-Host ""
    Write-Host "Hacker News Profile" -ForegroundColor DarkYellow
    Write-Host "" 

    if ($null -eq $user) {
        Write-Host "Uh oh! User not found :(" -ForegroundColor Yellow
    } 
     else {
        Write-Host " Username: $($user.Username)" -ForegroundColor White
        Write-Host " Karma: $($user.Karma)" -ForegroundColor Yellow
        Write-Host " Account created: $([DateTimeOffset]::FromUnixTimeSeconds($user.Created).DateTime)" -ForegroundColor Gray
        Write-Host " Submissions: $($user.Submissions.Count)" -ForegroundColor Cyan

        Write-Host ""
        Write-Host " About:" -ForegroundColor Cyan
        
        if ($user.About) {
            Write-Host "$($user.About)" -ForegroundColor Gray 
        } 
        else {
            Write-Host "this user has not about info :(" -ForegroundColor DarkGray 
        }

        Write-Host ""
        Write-Host "  https://news.ycombinator.com/user?id=$($user.Username)" -ForegroundColor Cyan
    }
    Write-Host ""
    Write-Host "Press any key to return to the main menu..." -ForegroundColor DarkGray
    [Console]::ReadKey($true) | Out-Null
}
