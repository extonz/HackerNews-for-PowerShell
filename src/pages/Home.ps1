function Show-Home {
    $posts = Get-TopStories
    Clear-Host

    Write-Host ""
    Write-Host "$AppName" -foregroundcolor Red
    Write-Host "Home" -foregroundcolor Cyan
    Write-Host ""

    if ($posts.Count -eq 0) {
        Write-Host "No posts found :(" -foregroundcolor Yellow
    }
    else {
        foreach ($post in $posts) {
           Write-Host " HACKER NEWS" -ForegroundColor DarkYellow
Write-Host " Posted by $($post.Author)" -ForegroundColor DarkGray
Write-Host ""
Write-Host " $($post.Title)" -ForegroundColor White
Write-Host ""
Write-Host " ▲ $($post.Score) points    $($post.Comments) comments" -ForegroundColor Yellow
Write-Host ""
Write-Host " $($post.Url)" -ForegroundColor Cyan
Write-Host ""
Write-Host " ----------------------------------------" -ForegroundColor DarkGray
        }
    }

    Write-Host ""
    Write-Host "Press any key to return to the main menu..." -ForegroundColor DarkGray
    [console]::ReadKey($true) | Out-Null
}