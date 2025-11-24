# PowerShell script to sync branches across all remotes

Write-Host "Syncing branches across all remotes..." -ForegroundColor Blue

# Get all remotes
$Remotes = git remote

if ([string]::IsNullOrWhiteSpace($Remotes)) {
    Write-Host "Error: No remotes configured" -ForegroundColor Red
    exit 1
}

# Get current branch
$CurrentBranch = git branch --show-current

Write-Host "Current branch: $CurrentBranch" -ForegroundColor Yellow

# Get all branches
$Branches = git branch | ForEach-Object { $_ -replace '^\*\? *', '' }

# For each remote
foreach ($remote in $Remotes) {
    Write-Host "`nSyncing with $remote..." -ForegroundColor Blue

    # Fetch from remote
    Write-Host "Fetching from $remote..." -ForegroundColor Yellow
    git fetch $remote
    if ($LASTEXITCODE -ne 0) {
        Write-Host "⚠ Failed to fetch from $remote" -ForegroundColor Yellow
    }

    # Push all branches
    foreach ($branch in $Branches) {
        Write-Host "Pushing branch $branch to $remote..." -ForegroundColor Yellow
        git push $remote $branch
        if ($LASTEXITCODE -ne 0) {
            Write-Host "⚠ Failed to push $branch to $remote" -ForegroundColor Yellow
        }
    }

    # Push all tags
    Write-Host "Pushing tags to $remote..." -ForegroundColor Yellow
    git push $remote --tags
    if ($LASTEXITCODE -ne 0) {
        Write-Host "⚠ Failed to push tags to $remote" -ForegroundColor Yellow
    }
}

Write-Host "`nBranch sync completed!" -ForegroundColor Green

