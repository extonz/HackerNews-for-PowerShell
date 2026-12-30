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
    Write-Host "$AppName" -foregroundcolor Red
    Write-Host "V$Version" -foregroundcolor DarkGray
    Write-Host ""
    Write-Host "Main Menu" -foregroundcolor Cyan
    Write-Host ""

    for ($i = 0; $i -lt $options.Count; $i++) {

        if ($i -eq $selected) {
            Write-Host  "  > $($options[$i])"-foregroundcolor red
        }
        else {
            Write-Host "    $($options[$i])" -foregroundcolor gray  
            
        }
    }
  Write-Host ""
  Write-Host "UP/DOWN arrows to navigate, enter to select !" -foregroundcolor DarkGray

  $key = [console]::ReadKey($true)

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

    if ($page -eq "Home") {
        Show-Home
    }
}
else {
    Write-Host "Page not found :(" -ForegroundColor Yellow
    Start-Sleep -Seconds 1
}
            else {
                Write-Host "Page not found :(" -foregroundcolor Yellow
                Start-Sleep -Seconds 1
            }
                }
}
}

}