# PowerShell script to update all dependencies

Write-Host "Updating dependencies..." -ForegroundColor Blue

# Update Flutter dependencies
if (Test-Path "apps/bugbounty/pubspec.yaml") {
    Write-Host "Updating Flutter dependencies..." -ForegroundColor Yellow
    Push-Location apps/bugbounty
    flutter pub upgrade
    flutter pub get
    Pop-Location
    Write-Host "✓ Flutter dependencies updated" -ForegroundColor Green
}

# Update Git submodules if any
if (Test-Path ".gitmodules") {
    Write-Host "Updating Git submodules..." -ForegroundColor Yellow
    git submodule update --remote --recursive
    Write-Host "✓ Git submodules updated" -ForegroundColor Green
}

Write-Host "`nAll dependencies updated!" -ForegroundColor Green

