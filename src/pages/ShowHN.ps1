# same as with askhn.ps1 
function Show-ShowHN {
     $stories = Get-Stories -Type "show" -Limit 10

     Clear-Host

     Write-Host ""
        Write-Host "$AppName" -ForegroundColor DarkYellow
        Write-Host "Show HN" -ForegroundColor Cyan
        Write-Host ""

        if (
$stories.Count -eq 0) {
            Write-Host "No stories found :(" -ForegroundColor Yellow
        }
        else {
            foreach ($story in $stories) {
                Write-Host " HACKER NEWS" -ForegroundColor DarkYellow
                Write-Host " Posted by $($story.Author)" -ForegroundColor DarkGray
                Write-Host ""
                Write-Host " $($story.Title)" -ForegroundColor White
                Write-Host ""
                Write-Host " ▲ $($story.Score) points    $($story.Comments) comments" -ForegroundColor Yellow
                Write-Host ""
                Write-Host " $($story.Url)" -ForegroundColor Cyan
                Write-Host ""
                Write-Host " ----------------------------------------" -ForegroundColor DarkGray

                if ($story.Url) {
                    Write-Host "$( $story.Url)" -ForegroundColor Cyan
                } 
                else {
                     Write-Host " $($story.HNUrl)" -ForegroundColor Cyan
                }
            }
        }
      Write-Host ""
      Write-Host "Press any key to return to the  main menu...." -ForegroundColor DarkGray
      [console]::ReadKey($true) | Out-Null
}
   