function Show-MainMenu { 
    $options = @(
        "Home"
        "Popular"
        "Search"
        "Subreddit"
        "Saved"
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
    
   }
}