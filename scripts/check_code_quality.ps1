# PowerShell script to check code quality

Write-Host "Checking code quality..." -ForegroundColor Blue

$Errors = 0

# Check Flutter
if (Test-Path "apps/bugbounty/pubspec.yaml") {
    Write-Host "Running Flutter analyze..." -ForegroundColor Yellow
    Push-Location apps/bugbounty
    flutter analyze
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Flutter analyze passed" -ForegroundColor Green
    } else {
        Write-Host "✗ Flutter analyze failed" -ForegroundColor Red
        $Errors++
    }
    Pop-Location
}

# Check for TODO/FIXME
Write-Host "Checking for TODO/FIXME comments..." -ForegroundColor Yellow
$TodoFiles = Get-ChildItem -Path apps/bugbounty/lib -Filter *.dart -Recurse | Select-String -Pattern "TODO|FIXME" | Select-Object -Unique Path
$TodoCount = $TodoFiles.Count
if ($TodoCount -gt 0) {
    Write-Host "⚠ Found $TodoCount files with TODO/FIXME comments" -ForegroundColor Yellow
} else {
    Write-Host "✓ No TODO/FIXME comments found" -ForegroundColor Green
}

# Check for debug statements
Write-Host "Checking for debug statements..." -ForegroundColor Yellow
$DebugFiles = Get-ChildItem -Path apps/bugbounty/lib -Filter *.dart -Recurse | Select-String -Pattern "print\(|debugger|console\.log" | Select-Object -Unique Path
$DebugCount = $DebugFiles.Count
if ($DebugCount -gt 0) {
    Write-Host "⚠ Found $DebugCount files with debug statements" -ForegroundColor Yellow
} else {
    Write-Host "✓ No debug statements found" -ForegroundColor Green
}

# Summary
if ($Errors -eq 0) {
    Write-Host "`n✓ Code quality check passed!" -ForegroundColor Green
    exit 0
} else {
    Write-Host "`n✗ Code quality check failed with $Errors errors" -ForegroundColor Red
    exit 1
}

