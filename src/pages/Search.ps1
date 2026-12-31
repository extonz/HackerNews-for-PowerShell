function Show-Search {
    Clear-Host

    Write-Host ""
    Write-Host "$AppName" -ForegroundColor DarkYellow
    Write-Host "Search Hacker News" -ForegroundColor Cyan
    Write-Host ""

    $query = Read-Host "What are you looking for?"

    if ([string]::IsNullOrWhiteSpace($query)) {
        return
    }

    # results here!

    $search = Search-HN -Query $query -Limit 10


Clear-Host

Write-Host ""
Write-Host "$AppName" -ForegroundColor DarkYellow
Write-Host "Search Results: $query" -ForegroundColor Cyan
Write-Host ""

if ($null -eq $search) {
    Write-Host "something went wrong, it's not your fault :)" -ForegroundColor Red
}
elseif ($search.Results.Count -eq 0) {
    Write-Host "No results found :(" -ForegroundColor Yellow
}
else {
    Write-Host "Found $($search.Total) results." -ForegroundColor Green
    Write-Host ""

    $number = 1

    foreach ($story in $search.Results) {
        Write-Host "$number. $($story.Title)" -ForegroundColor White
        Write-Host "   by $($story.Author) | $($story.Score) points | $($story.Comments) comments" -ForegroundColor DarkGray

        if ($story.Url) {
            Write-Host "   $($story.Url)" -ForegroundColor Cyan
        }
        else {
            Write-Host "   $($story.HNUrl)" -ForegroundColor Cyan
        }

        Write-Host ""
        $number++
    }
}

Write-Host "Press any key to return to the main menu..." -ForegroundColor DarkGray
[Console]::ReadKey($true) | Out-Null
}