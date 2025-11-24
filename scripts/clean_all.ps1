# PowerShell script to clean all build artifacts and temporary files

Write-Host "Cleaning all build artifacts and temporary files..." -ForegroundColor Blue

# Clean Flutter
if (Get-Command flutter -ErrorAction SilentlyContinue) {
    Write-Host "Cleaning Flutter..." -ForegroundColor Yellow
    flutter clean
}

# Remove build directories
Write-Host "Removing build directories..." -ForegroundColor Yellow
if (Test-Path "build") { Remove-Item -Recurse -Force "build" }
if (Test-Path "apps/bugbounty/build") { Remove-Item -Recurse -Force "apps/bugbounty/build" }
if (Test-Path ".dart_tool") { Remove-Item -Recurse -Force ".dart_tool" }
if (Test-Path "apps/bugbounty/.dart_tool") { Remove-Item -Recurse -Force "apps/bugbounty/.dart_tool" }

# Remove coverage
Write-Host "Removing coverage..." -ForegroundColor Yellow
if (Test-Path "coverage") { Remove-Item -Recurse -Force "coverage" }
if (Test-Path "apps/bugbounty/coverage") { Remove-Item -Recurse -Force "apps/bugbounty/coverage" }

# Remove temporary files
Write-Host "Removing temporary files..." -ForegroundColor Yellow
Get-ChildItem -Path . -Filter "*.tmp" -Recurse -ErrorAction SilentlyContinue | Remove-Item -Force
Get-ChildItem -Path . -Filter "*.temp" -Recurse -ErrorAction SilentlyContinue | Remove-Item -Force
Get-ChildItem -Path . -Filter "*.log" -Recurse -ErrorAction SilentlyContinue | Remove-Item -Force

# Remove OS-specific files
Write-Host "Removing OS-specific files..." -ForegroundColor Yellow
Get-ChildItem -Path . -Filter ".DS_Store" -Recurse -ErrorAction SilentlyContinue | Remove-Item -Force
Get-ChildItem -Path . -Filter "Thumbs.db" -Recurse -ErrorAction SilentlyContinue | Remove-Item -Force
Get-ChildItem -Path . -Filter "*.swp" -Recurse -ErrorAction SilentlyContinue | Remove-Item -Force
Get-ChildItem -Path . -Filter "*.swo" -Recurse -ErrorAction SilentlyContinue | Remove-Item -Force

Write-Host "Clean completed!" -ForegroundColor Green

