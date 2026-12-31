
function Show-Credits {
    Clear-Host

    Write-Host ""
    Write-Host "  $AppName" -ForegroundColor DarkYellow
    Write-Host "  Credits" -ForegroundColor Cyan
    Write-Host "  =====================================" -ForegroundColor DarkGray
    Write-Host ""

    Write-Host "  CREATED BY" -ForegroundColor Yellow
    Write-Host "  Noel" -ForegroundColor White
    Write-Host "  @noelgar at slack" -ForegroundColor Gray
    Write-Host ""

    Write-Host "  TECHNOLOGY" -ForegroundColor Yellow
    Write-Host "  PowerShell" -ForegroundColor White
    Write-Host "  The language used to build this application." -ForegroundColor Gray
    Write-Host ""

    Write-Host "  APIs & DATA" -ForegroundColor Yellow
    Write-Host "  Hacker News API" -ForegroundColor White
    Write-Host "  official api, used to fetch almost everything from Hacker News." -ForegroundColor Gray
    Write-Host "  https://github.com/HackerNews/API" -ForegroundColor Cyan
    Write-Host ""

    Write-Host "  SEARCH" -ForegroundColor Yellow
    Write-Host "  Algolia API" -ForegroundColor White
    Write-Host "i used this api to search things on hacker news" -ForegroundColor Gray
    Write-Host "  https://hn.algolia.com/api" -ForegroundColor Cyan
    Write-Host ""

    Write-Host "  INSPIRATION" -ForegroundColor Yellow
    Write-Host "  Hacker News" -ForegroundColor White
    Write-Host "  https://news.ycombinator.com" -ForegroundColor Cyan
    Write-Host ""


    Write-Host "  Press any key to return to the main menu..." -ForegroundColor DarkGray
    [Console]::ReadKey($true) | Out-Null
}
