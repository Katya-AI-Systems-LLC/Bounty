# PowerShell script to optimize project files

Write-Host "Optimizing project..." -ForegroundColor Blue

# Clean build artifacts
Write-Host "Cleaning build artifacts..." -ForegroundColor Yellow
.\scripts\clean_all.ps1

# Remove unused dependencies
Write-Host "Checking for unused dependencies..." -ForegroundColor Yellow

# Flutter
if (Test-Path "apps/bugbounty/pubspec.yaml") {
    Push-Location apps/bugbounty
    Write-Host "Analyzing Flutter dependencies..." -ForegroundColor Blue
    flutter pub get
    flutter pub outdated
    Pop-Location
}

# Node.js
if ((Test-Path "package.json") -and (Get-Command npm -ErrorAction SilentlyContinue)) {
    Write-Host "Analyzing Node.js dependencies..." -ForegroundColor Blue
    npm outdated
}

# Optimize Git repository
Write-Host "Optimizing Git repository..." -ForegroundColor Yellow
git gc --aggressive --prune=now
if ($LASTEXITCODE -ne 0) {
    Write-Host "⚠ Git optimization skipped" -ForegroundColor Yellow
}

# Remove empty directories
Write-Host "Removing empty directories..." -ForegroundColor Yellow
Get-ChildItem -Path . -Directory -Recurse -ErrorAction SilentlyContinue |
    Where-Object { (Get-ChildItem $_.FullName -Force -ErrorAction SilentlyContinue).Count -eq 0 } |
    Remove-Item -Force -ErrorAction SilentlyContinue

Write-Host "`nProject optimization completed!" -ForegroundColor Green

