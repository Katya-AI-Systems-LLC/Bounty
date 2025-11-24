# PowerShell script to perform health check of the project

Write-Host "Performing health check..." -ForegroundColor Blue

$Errors = 0
$Warnings = 0

# Check Flutter installation
if (Get-Command flutter -ErrorAction SilentlyContinue) {
    Write-Host "✓ Flutter is installed" -ForegroundColor Green
    $flutterVersion = flutter --version | Select-Object -First 1
    Write-Host "  Version: $flutterVersion" -ForegroundColor Blue
} else {
    Write-Host "✗ Flutter is not installed" -ForegroundColor Red
    $Errors++
}

# Check Dart installation
if (Get-Command dart -ErrorAction SilentlyContinue) {
    Write-Host "✓ Dart is installed" -ForegroundColor Green
    $dartVersion = dart --version
    Write-Host "  Version: $dartVersion" -ForegroundColor Blue
} else {
    Write-Host "✗ Dart is not installed" -ForegroundColor Red
    $Errors++
}

# Check Git installation
if (Get-Command git -ErrorAction SilentlyContinue) {
    Write-Host "✓ Git is installed" -ForegroundColor Green
    $gitVersion = git --version
    Write-Host "  Version: $gitVersion" -ForegroundColor Blue
} else {
    Write-Host "✗ Git is not installed" -ForegroundColor Red
    $Errors++
}

# Check Flutter project
if (Test-Path "apps/bugbounty/pubspec.yaml") {
    Write-Host "✓ Flutter project found" -ForegroundColor Green

    # Check dependencies
    Push-Location apps/bugbounty
    flutter pub get 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Flutter dependencies resolved" -ForegroundColor Green
    } else {
        Write-Host "⚠ Flutter dependencies need attention" -ForegroundColor Yellow
        $Warnings++
    }
    Pop-Location
} else {
    Write-Host "⚠ Flutter project not found" -ForegroundColor Yellow
    $Warnings++
}

# Check Git remotes
$remoteCount = (git remote).Count
if ($remoteCount -gt 0) {
    Write-Host "✓ Git remotes configured ($remoteCount remotes)" -ForegroundColor Green
} else {
    Write-Host "⚠ No Git remotes configured" -ForegroundColor Yellow
    $Warnings++
}

# Check Git hooks
$hookCount = (Get-ChildItem .git/hooks -File -ErrorAction SilentlyContinue).Count
if ($hookCount -gt 0) {
    Write-Host "✓ Git hooks installed ($hookCount hooks)" -ForegroundColor Green
} else {
    Write-Host "⚠ No Git hooks installed" -ForegroundColor Yellow
    $Warnings++
}

# Check required files
$RequiredFiles = @("README.md", "LICENSE", ".gitignore")
foreach ($file in $RequiredFiles) {
    if (Test-Path $file) {
        Write-Host "✓ $file exists" -ForegroundColor Green
    } else {
        Write-Host "⚠ $file not found" -ForegroundColor Yellow
        $Warnings++
    }
}

# Check disk space
$disk = Get-PSDrive -Name (Get-Location).Drive.Name
$diskUsage = [math]::Round(($disk.Used / $disk.Free) * 100, 2)
if ($diskUsage -lt 90) {
    Write-Host "✓ Disk space available ($diskUsage% used)" -ForegroundColor Green
} else {
    Write-Host "⚠ Disk space low ($diskUsage% used)" -ForegroundColor Yellow
    $Warnings++
}

# Summary
Write-Host "`nHealth Check Summary:" -ForegroundColor Blue
Write-Host "  ✓ Passed checks" -ForegroundColor Green
if ($Warnings -gt 0) {
    Write-Host "  ⚠ Warnings: $Warnings" -ForegroundColor Yellow
}
if ($Errors -gt 0) {
    Write-Host "  ✗ Errors: $Errors" -ForegroundColor Red
    exit 1
}

if ($Warnings -eq 0 -and $Errors -eq 0) {
    Write-Host "`n✓ All health checks passed!" -ForegroundColor Green
    exit 0
} else {
    Write-Host "`n⚠ Health check completed with warnings" -ForegroundColor Yellow
    exit 0
}

