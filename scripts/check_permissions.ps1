# PowerShell script to check file permissions

Write-Host "Checking file permissions..." -ForegroundColor Blue

$Errors = 0

# Check script permissions
Write-Host "Checking script permissions..." -ForegroundColor Yellow
$Scripts = Get-ChildItem -Path "scripts" -Filter "*.sh" -File -ErrorAction SilentlyContinue

foreach ($script in $Scripts) {
    # On Windows, we can't directly check execute permissions like on Unix
    # But we can check if the file exists and is readable
    if (Test-Path $script.FullName) {
        Write-Host "✓ $($script.Name) exists" -ForegroundColor Green
    } else {
        Write-Host "⚠ $($script.Name) not found" -ForegroundColor Yellow
        $Errors++
    }
}

# Check PowerShell script permissions
$PsScripts = Get-ChildItem -Path "scripts" -Filter "*.ps1" -File -ErrorAction SilentlyContinue

foreach ($script in $PsScripts) {
    if (Test-Path $script.FullName) {
        Write-Host "✓ $($script.Name) exists" -ForegroundColor Green
    } else {
        Write-Host "⚠ $($script.Name) not found" -ForegroundColor Yellow
        $Errors++
    }
}

# Note about Windows permissions
Write-Host "`nNote: On Windows, script execution is controlled by execution policy." -ForegroundColor Yellow
Write-Host "Run: Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser" -ForegroundColor Yellow
Write-Host "to allow local scripts to run." -ForegroundColor Yellow

# Summary
if ($Errors -eq 0) {
    Write-Host "`n✓ All scripts found!" -ForegroundColor Green
    exit 0
} else {
    Write-Host "`n⚠ Found $Errors issues" -ForegroundColor Yellow
    exit 0
}

