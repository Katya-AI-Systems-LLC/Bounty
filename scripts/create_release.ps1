# PowerShell script to create a new release

Write-Host "Creating a new release..." -ForegroundColor Blue

# Get version
$Version = Read-Host "Enter version (e.g., 1.0.0)"

if ([string]::IsNullOrWhiteSpace($Version)) {
    Write-Host "Error: Version is required" -ForegroundColor Red
    exit 1
}

# Get release notes
$Notes = Read-Host "Enter release notes (or press Enter to skip)"

# Create tag
Write-Host "Creating tag v$Version..." -ForegroundColor Yellow
$TagMessage = "Release v$Version`n`n$Notes"
git tag -a "v$Version" -m $TagMessage

# Push tag
$PushTag = Read-Host "Push tag to remote? (y/n)"
if ($PushTag -eq "y" -or $PushTag -eq "Y") {
    Write-Host "Pushing tag..." -ForegroundColor Yellow
    git push origin "v$Version"

    # Push to all remotes if configured
    $PushAll = Read-Host "Push to all remotes? (y/n)"
    if ($PushAll -eq "y" -or $PushAll -eq "Y") {
        .\scripts\push_to_all.ps1
    }
}

Write-Host "Release v$Version created!" -ForegroundColor Green

