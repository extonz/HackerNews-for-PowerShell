# hacker news api 

$script:HNBaseUrl = "https://hacker-news.firebaseio.com/v0"

# api requests :D (spent 2 hours trying to figure out how to do this lol)
 function Invoke-HNRequest {
    param(
        [string]$Endpoint
    )
    $uri = "$script:HNBaseUrl/$Endpoint.json"

try {
    return Invoke-RestMethod -Uri $uri -Method Get -TimeoutSec 15 
 }
catch {
    Write-Host "HN Api error: $($_.Exception.Message)" -ForegroundColor Red
    return $null 
}
 }

# stories 

function Get-Stories {
    param(
        [string]$Type = "top",
        [int]$limit = 10 
    )

    $endpoint = switch ($Type) {
         "top"  { "topstories" }
        "new"  { "newstories" }
        "ask"  { "askstories" }
        "show" { "showstories" }
        "jobs" { "jobstories" }
        default {
            Write-Host "what type is this? unknown for me...: $Type" -ForegroundColor Red
            return @()
        }
    }

    $storyIds = Invoke-HNRequest -Endpoint $endpoint

    if ($null -eq $storyIds) {
        return @()
    }

    $stories = @()

    foreach ($id in ($storyIds | Select-Object -First $limit)) {
         $item = Invoke-HNRequest -Endpoint "item/$id"
if ($null -ne $item -and -not $item.deleted -and -not $item.dead) {
            $stories += [PSCustomObject]@{
                Id          = $item.id
                Type        = $item.type
                Title       = $item.title
                Author      = $item.by
                Score       = $item.score
                Comments    = $item.descendants
                Url         = $item.url
                Time        = $item.time
                HNUrl       = "https://news.ycombinator.com/item?id=$($item.id)"
            }
        }    
        }
    return $stories
}


function Get-TopStories {
    return Get-Stories -Type "top" -Limit 10
}


# users! for search.ps1 and profile.ps1
function Get-HNUser {
    param(
        [string]$Username
    )

    $user = Invoke-HNRequest -Endpoint "user/$Username"

    if ($null -eq $user -or $user.dead) {
        return $null
    }

    return [PSCustomObject]@{
        Username    = $user.id
        Karma       = $user.karma
        Created     = $user.created
        About       = $user.about
        Submissions = $user.submitted
    }
}


# search (algolia api)

$script:HNSearchBaseUrl = "https://hn.algolia.com/api/v1"

function Search-HN {
    param(
        [string]$Query,
        [string]$Tags = "story",
        [int]$Limit = 10,
        [switch]$SortByDate
    )

    $encodedQuery = [uri]::EscapeDataString($Query)
    $encodedTags = [uri]::EscapeDataString($Tags)

    $endpoint = if ($SortByDate) {
        "search_by_date"
    }
    else {
        "search"
    }

   $uri = "$script:HNSearchBaseUrl/${endpoint}?query=$encodedQuery&tags=$Tags&hitsPerPage=$Limit"
    Write-Host "reqsting: $uri" -ForegroundColor DarkGray
    try {
        $response = Invoke-RestMethod -Uri $uri -Method Get -TimeoutSec 15

        $results = foreach ($hit in $response.hits) {
            [PSCustomObject]@{
                Id       = $hit.objectID
                Title    = $hit.title
                Author   = $hit.author
                Score    = $hit.points
                Comments = $hit.num_comments
                Url      = $hit.url
                Time     = $hit.created_at
                HNUrl    = "https://news.ycombinator.com/item?id=$($hit.objectID)"
            }
        }

        return [PSCustomObject]@{
            Total   = $response.nbHits
            Results = @($results)
        }
    }
    catch {
        Write-Host "HN Search API error: $($_.Exception.Message)" -ForegroundColor Red
        return $null
    }
}