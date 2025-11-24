# PowerShell script to update version across all files

Write-Host "Updating version..." -ForegroundColor Blue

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

# Update pubspec.yaml
if (Test-Path "apps/bugbounty/pubspec.yaml") {
    Write-Host "Updating apps/bugbounty/pubspec.yaml..." -ForegroundColor Yellow
    (Get-Content "apps/bugbounty/pubspec.yaml") -replace "^(version: ).*", "`$1$NewVersion" | Set-Content "apps/bugbounty/pubspec.yaml"
}

# Update package.json if exists
if (Test-Path "package.json") {
    Write-Host "Updating package.json..." -ForegroundColor Yellow
    $packageJson = Get-Content "package.json" | ConvertFrom-Json
    $packageJson.version = $NewVersion
    $packageJson | ConvertTo-Json -Depth 10 | Set-Content "package.json"
}

# Update Cargo.toml if exists
if (Test-Path "Cargo.toml") {
    Write-Host "Updating Cargo.toml..." -ForegroundColor Yellow
    (Get-Content "Cargo.toml") -replace '^(version = ").*(")', "`$1$NewVersion`$2" | Set-Content "Cargo.toml"
}

# Update pyproject.toml if exists
if (Test-Path "pyproject.toml") {
    Write-Host "Updating pyproject.toml..." -ForegroundColor Yellow
    (Get-Content "pyproject.toml") -replace '^(version = ").*(")', "`$1$NewVersion`$2" | Set-Content "pyproject.toml"
}

Write-Host "Version updated to $NewVersion!" -ForegroundColor Green

