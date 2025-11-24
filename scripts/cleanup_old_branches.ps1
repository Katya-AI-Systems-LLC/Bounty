# PowerShell script to cleanup old merged branches

Write-Host "Cleaning up old merged branches..." -ForegroundColor Blue

# Get main branch
$MainBranch = Read-Host "Enter main branch name (default: main)"
if ([string]::IsNullOrWhiteSpace($MainBranch)) {
    $MainBranch = "main"
}

# Checkout main branch
Write-Host "Checking out $MainBranch..." -ForegroundColor Yellow
git checkout $MainBranch
git pull

# Get merged branches
$MergedBranches = git branch --merged | Where-Object { $_ -notmatch $MainBranch -and $_ -notmatch "^\*" } | ForEach-Object { $_ -replace '^\s*', '' }

if ([string]::IsNullOrWhiteSpace($MergedBranches)) {
    Write-Host "✓ No merged branches to cleanup" -ForegroundColor Green
    exit 0
}

Write-Host "Found merged branches:" -ForegroundColor Yellow
$MergedBranches | ForEach-Object { Write-Host $_ }

# Confirm deletion
$Confirm = Read-Host "Delete these branches? (y/n)"

if ($Confirm -ne "y" -and $Confirm -ne "Y") {
    Write-Host "Cancelled" -ForegroundColor Yellow
    exit 0
}

# Delete merged branches
$Deleted = 0
foreach ($branch in $MergedBranches) {
    Write-Host "Deleting branch: $branch" -ForegroundColor Yellow
    git branch -d $branch
    if ($LASTEXITCODE -eq 0) {
        $Deleted++
    } else {
        Write-Host "⚠ Failed to delete $branch (may need -D flag)" -ForegroundColor Yellow
    }
}

Write-Host "`nCleanup completed!" -ForegroundColor Green
Write-Host "Deleted $Deleted branches" -ForegroundColor Blue

