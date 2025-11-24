# PowerShell script to generate changelog from git commits

Write-Host "Generating changelog from git commits..." -ForegroundColor Blue

# Get version
$Version = Read-Host "Enter version (e.g., 1.0.0)"

if ([string]::IsNullOrWhiteSpace($Version)) {
    Write-Host "Error: Version is required" -ForegroundColor Red
    exit 1
}

# Get date
$Date = Get-Date -Format "yyyy-MM-dd"

# Get last tag
$LastTag = git describe --tags --abbrev=0 2>$null
if ($LASTEXITCODE -ne 0) {
    $LastTag = ""
}

# Generate changelog
$Changelog = "## [$Version] - $Date`n`n"

if (-not [string]::IsNullOrWhiteSpace($LastTag)) {
    Write-Host "Getting changes since $LastTag..." -ForegroundColor Yellow
    $Commits = git log "$LastTag..HEAD" --pretty=format:"- %s (%h)" --no-merges
} else {
    Write-Host "Getting all commits..." -ForegroundColor Yellow
    $Commits = git log --pretty=format:"- %s (%h)" --no-merges
}

$Changelog += "$Commits`n"

# Append to CHANGELOG.md
if (Test-Path "CHANGELOG.md") {
    $Content = Get-Content "CHANGELOG.md" -Raw
    $NewContent = $Content -replace "## \[Unreleased\]", "## [Unreleased]`n`n$Changelog"
    Set-Content "CHANGELOG.md" $NewContent
    Write-Host "Changelog updated!" -ForegroundColor Green
} else {
    Write-Host "CHANGELOG.md not found, creating new one..." -ForegroundColor Yellow
    "# Changelog`n`n$Changelog" | Out-File "CHANGELOG.md" -Encoding UTF8
    Write-Host "Changelog created!" -ForegroundColor Green
}

