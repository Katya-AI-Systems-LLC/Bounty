# PowerShell script to validate project structure and files

Write-Host "Validating project structure..." -ForegroundColor Blue

$Errors = 0

# Check required files
$RequiredFiles = @(
    "README.md",
    "LICENSE",
    "CONTRIBUTING.md",
    "CHANGELOG.md",
    ".gitignore",
    "apps/bugbounty/pubspec.yaml",
    "apps/bugbounty/lib/main.dart"
)

foreach ($file in $RequiredFiles) {
    if (Test-Path $file) {
        Write-Host "✓ $file" -ForegroundColor Green
    } else {
        Write-Host "✗ $file not found" -ForegroundColor Red
        $Errors++
    }
}

# Check required directories
$RequiredDirs = @(
    "apps/bugbounty/lib",
    "apps/bugbounty/test",
    "docs",
    "scripts"
)

foreach ($dir in $RequiredDirs) {
    if (Test-Path $dir) {
        Write-Host "✓ $dir/" -ForegroundColor Green
    } else {
        Write-Host "✗ $dir/ not found" -ForegroundColor Red
        $Errors++
    }
}

# Check Flutter project
if (Test-Path "apps/bugbounty/pubspec.yaml") {
    Write-Host "Checking Flutter project..." -ForegroundColor Yellow
    Push-Location apps/bugbounty
    if (Get-Command flutter -ErrorAction SilentlyContinue) {
        flutter pub get 2>&1 | Out-Null
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✓ Flutter dependencies resolved" -ForegroundColor Green
        } else {
            Write-Host "✗ Flutter dependencies failed" -ForegroundColor Red
            $Errors++
        }
    }
    Pop-Location
}

# Summary
if ($Errors -eq 0) {
    Write-Host "`n✓ Project validation passed!" -ForegroundColor Green
    exit 0
} else {
    Write-Host "`n✗ Project validation failed with $Errors errors" -ForegroundColor Red
    exit 1
}

