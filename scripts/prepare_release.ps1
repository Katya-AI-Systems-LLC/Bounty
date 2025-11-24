# PowerShell script to prepare a new release

Write-Host "Preparing release..." -ForegroundColor Blue

# Get current version
$CurrentVersion = (Select-String -Path "apps/bugbounty/pubspec.yaml" -Pattern "^version:" | ForEach-Object { $_.Line -replace "version:\s+", "" }).Trim()

if ([string]::IsNullOrWhiteSpace($CurrentVersion)) {
    Write-Host "Error: Could not find current version" -ForegroundColor Red
    exit 1
}

Write-Host "Current version: $CurrentVersion" -ForegroundColor Yellow

# Get new version
$NewVersion = Read-Host "Enter new version (current: $CurrentVersion)"

if ([string]::IsNullOrWhiteSpace($NewVersion)) {
    Write-Host "Error: Version is required" -ForegroundColor Red
    exit 1
}

# Get release type
Write-Host "Select release type:" -ForegroundColor Yellow
Write-Host "1) Major (x.0.0)"
Write-Host "2) Minor (0.x.0)"
Write-Host "3) Patch (0.0.x)"
$ReleaseType = Read-Host "Enter choice (1-3, default: 3)"
if ([string]::IsNullOrWhiteSpace($ReleaseType)) {
    $ReleaseType = "3"
}

# Update version
Write-Host "Updating version..." -ForegroundColor Yellow
$NewVersion | .\scripts\update_version.ps1

# Run tests
Write-Host "Running tests..." -ForegroundColor Yellow
.\scripts\run_all_tests.ps1

# Check code quality
Write-Host "Checking code quality..." -ForegroundColor Yellow
.\scripts\check_code_quality.ps1

# Check security
Write-Host "Checking security..." -ForegroundColor Yellow
.\scripts\check_security.ps1

# Generate changelog
Write-Host "Generating changelog..." -ForegroundColor Yellow
$NewVersion | .\scripts\generate_changelog.ps1

# Build for all platforms
$BuildAll = Read-Host "Build for all platforms? (y/n)"
if ($BuildAll -eq "y" -or $BuildAll -eq "Y") {
    Write-Host "Building for all platforms..." -ForegroundColor Yellow
    .\scripts\build_all_platforms.ps1
}

# Create git tag
$CreateTag = Read-Host "Create git tag? (y/n)"
if ($CreateTag -eq "y" -or $CreateTag -eq "Y") {
    Write-Host "Creating git tag..." -ForegroundColor Yellow
    git tag -a "v$NewVersion" -m "Release v$NewVersion"
}

Write-Host "`nRelease preparation completed!" -ForegroundColor Green
Write-Host "Next steps:" -ForegroundColor Blue
Write-Host "  1. Review changes"
Write-Host "  2. Commit changes: git add . && git commit -m 'chore: release v$NewVersion'"
if ($CreateTag -eq "y" -or $CreateTag -eq "Y") {
    Write-Host "  3. Push tag: git push origin v$NewVersion"
}
Write-Host "  4. Push changes: git push"

