# PowerShell script to check if all dependencies are installed

Write-Host "Checking dependencies..." -ForegroundColor Blue

# Check Flutter
if (Get-Command flutter -ErrorAction SilentlyContinue) {
    $flutterVersion = flutter --version | Select-Object -First 1
    Write-Host "✓ Flutter: $flutterVersion" -ForegroundColor Green
} else {
    Write-Host "✗ Flutter not found" -ForegroundColor Red
}

# Check Dart
if (Get-Command dart -ErrorAction SilentlyContinue) {
    $dartVersion = dart --version
    Write-Host "✓ Dart: $dartVersion" -ForegroundColor Green
} else {
    Write-Host "✗ Dart not found" -ForegroundColor Red
}

# Check Git
if (Get-Command git -ErrorAction SilentlyContinue) {
    $gitVersion = git --version
    Write-Host "✓ Git: $gitVersion" -ForegroundColor Green
} else {
    Write-Host "✗ Git not found" -ForegroundColor Red
}

# Check Docker (optional)
if (Get-Command docker -ErrorAction SilentlyContinue) {
    $dockerVersion = docker --version
    Write-Host "✓ Docker: $dockerVersion" -ForegroundColor Green
} else {
    Write-Host "⚠ Docker not found (optional)" -ForegroundColor Yellow
}

# Check Make (optional)
if (Get-Command make -ErrorAction SilentlyContinue) {
    $makeVersion = make --version | Select-Object -First 1
    Write-Host "✓ Make: $makeVersion" -ForegroundColor Green
} else {
    Write-Host "⚠ Make not found (optional)" -ForegroundColor Yellow
}

Write-Host "`nDependency check completed!" -ForegroundColor Blue

