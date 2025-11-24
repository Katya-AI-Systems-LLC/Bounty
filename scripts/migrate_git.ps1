# PowerShell script to migrate repository to a new Git system

Write-Host "Migrating repository to a new Git system..." -ForegroundColor Blue

# List available remotes
Write-Host "Available remotes:" -ForegroundColor Yellow
git remote -v

# Get source remote
$SourceRemote = Read-Host "Enter source remote name (or press Enter for 'origin')"
if ([string]::IsNullOrWhiteSpace($SourceRemote)) {
    $SourceRemote = "origin"
}

# Get destination remote
$DestRemote = Read-Host "Enter destination remote name"

if ([string]::IsNullOrWhiteSpace($DestRemote)) {
    Write-Host "Error: Destination remote is required" -ForegroundColor Red
    exit 1
}

# Get destination URL
$DestUrl = Read-Host "Enter destination remote URL"

if ([string]::IsNullOrWhiteSpace($DestUrl)) {
    Write-Host "Error: Destination URL is required" -ForegroundColor Red
    exit 1
}

# Add destination remote
Write-Host "Adding destination remote..." -ForegroundColor Yellow
git remote add $DestRemote $DestUrl

# Fetch from source
Write-Host "Fetching from source..." -ForegroundColor Yellow
git fetch $SourceRemote

# Get all branches
$Branches = git branch -r | Where-Object { $_ -match "$SourceRemote/" -and $_ -notmatch "HEAD" } | ForEach-Object { $_ -replace "$SourceRemote/", "" }

# Push all branches
Write-Host "Pushing all branches..." -ForegroundColor Yellow
foreach ($branch in $Branches) {
    Write-Host "Pushing branch: $branch" -ForegroundColor Blue
    git push $DestRemote "$SourceRemote/$branch`:refs/heads/$branch"
    if ($LASTEXITCODE -ne 0) {
        Write-Host "⚠ Failed to push $branch" -ForegroundColor Yellow
    }
}

# Push all tags
Write-Host "Pushing all tags..." -ForegroundColor Yellow
git push $DestRemote --tags
if ($LASTEXITCODE -ne 0) {
    Write-Host "⚠ Failed to push tags" -ForegroundColor Yellow
}

# Set default remote
$SetDefault = Read-Host "Set $DestRemote as default remote? (y/n)"
if ($SetDefault -eq "y" -or $SetDefault -eq "Y") {
    git remote set-url origin $DestUrl
    Write-Host "✓ Default remote updated" -ForegroundColor Green
}

Write-Host "`nMigration completed!" -ForegroundColor Green
Write-Host "New remote: $DestRemote" -ForegroundColor Blue
Write-Host "URL: $DestUrl" -ForegroundColor Blue

