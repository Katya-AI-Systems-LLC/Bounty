# PowerShell script to build for all platforms

Write-Host "Building for all platforms..." -ForegroundColor Blue

if (-not (Test-Path "apps/bugbounty/pubspec.yaml")) {
    Write-Host "Error: Flutter project not found" -ForegroundColor Red
    exit 1
}

Push-Location apps/bugbounty

# Build Android APK
Write-Host "Building Android APK..." -ForegroundColor Yellow
flutter build apk --release
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Android APK built successfully" -ForegroundColor Green
} else {
    Write-Host "✗ Android APK build failed" -ForegroundColor Red
}

# Build Android App Bundle
Write-Host "Building Android App Bundle..." -ForegroundColor Yellow
flutter build appbundle --release
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Android App Bundle built successfully" -ForegroundColor Green
} else {
    Write-Host "✗ Android App Bundle build failed" -ForegroundColor Red
}

# Build Web
Write-Host "Building Web..." -ForegroundColor Yellow
flutter build web --release
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Web built successfully" -ForegroundColor Green
} else {
    Write-Host "✗ Web build failed" -ForegroundColor Red
}

# Build Windows
Write-Host "Building Windows..." -ForegroundColor Yellow
flutter build windows --release
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Windows built successfully" -ForegroundColor Green
} else {
    Write-Host "✗ Windows build failed" -ForegroundColor Red
}

Pop-Location

Write-Host "`nBuild process completed!" -ForegroundColor Green

