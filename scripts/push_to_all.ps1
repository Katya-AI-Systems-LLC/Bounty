# PowerShell script to push to all configured Git remotes

Write-Host "Pushing to all configured Git remotes..." -ForegroundColor Blue

# Get current branch
$CurrentBranch = git branch --show-current

if ([string]::IsNullOrWhiteSpace($CurrentBranch)) {
    Write-Host "Error: Not on any branch" -ForegroundColor Red
    exit 1
}

Write-Host "Current branch: $CurrentBranch" -ForegroundColor Yellow

# Get all remotes
$Remotes = git remote

if ([string]::IsNullOrWhiteSpace($Remotes)) {
    Write-Host "Error: No remotes configured" -ForegroundColor Red
    exit 1
}

# Push to each remote
foreach ($remote in $Remotes) {
    Write-Host "`nPushing to $remote..." -ForegroundColor Blue
    git push $remote $CurrentBranch
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Successfully pushed to $remote" -ForegroundColor Green
    } else {
        Write-Host "✗ Failed to push to $remote" -ForegroundColor Red
    }
}

Write-Host "`nPush to all remotes completed!" -ForegroundColor Green

