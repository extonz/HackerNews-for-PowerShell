
function Show-MainMenu {
    $options = @(
        "Home"
        "NewStories"
        "AskHN"
        "ShowHN"
        "Jobs"
        "Search"
        "Profile"
        "Settings"
        "Exit"
    )

    $selected = 0

    while ($true) {
        Clear-Host

        Write-Host ""
        Write-Host "$AppName" -ForegroundColor Red
        Write-Host "V$Version" -ForegroundColor DarkGray
        Write-Host ""
        Write-Host "Main Menu" -ForegroundColor Cyan
        Write-Host ""

        for ($i = 0; $i -lt $options.Count; $i++) {
            if ($i -eq $selected) {
                Write-Host "  > $($options[$i])" -ForegroundColor Red
            }
            else {
                Write-Host "    $($options[$i])" -ForegroundColor Gray
            }
        }

        Write-Host ""
        Write-Host "UP/DOWN arrows to navigate, ENTER to select!" -ForegroundColor DarkGray

        $key = [Console]::ReadKey($true)

        switch ($key.Key) {
            "UpArrow" {
                $selected--

                if ($selected -lt 0) {
                    $selected = $options.Count - 1
                }
            }

            "DownArrow" {
                $selected++

                if ($selected -ge $options.Count) {
                    $selected = 0
                }
            }

            "Enter" {
                $page = $options[$selected]

                if ($page -eq "Exit") {
                    return
                }

                $pagePath = "$PSScriptRoot/pages/$page.ps1"

                if (Test-Path $pagePath) {
                    . $pagePath

                    $functionName = "Show-$page"

                    if (Get-Command $functionName -CommandType Function -ErrorAction SilentlyContinue) {
                        & $functionName
                    }
                    else {
                        Write-Host "Page function not found: $functionName" -ForegroundColor Yellow
                        Start-Sleep -Seconds 2
                    }
                }
                else {
                    Write-Host "Page not found: $page" -ForegroundColor Yellow
                    Start-Sleep -Seconds 2
                }
            }
        }
    }
}
