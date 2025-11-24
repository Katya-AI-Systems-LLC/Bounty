# PowerShell script to run all tests

Write-Host "Running all tests..." -ForegroundColor Blue

$Errors = 0

# Run Flutter tests
if (Test-Path "apps/bugbounty/pubspec.yaml") {
    Write-Host "Running Flutter tests..." -ForegroundColor Yellow
    Push-Location apps/bugbounty
    flutter test
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Flutter tests passed" -ForegroundColor Green
    } else {
        Write-Host "✗ Flutter tests failed" -ForegroundColor Red
        $Errors++
    }
    Pop-Location
}

# Run Node.js tests if package.json exists
if (Test-Path "package.json") {
    $packageJson = Get-Content "package.json" | ConvertFrom-Json
    if ($packageJson.scripts.test) {
        Write-Host "Running Node.js tests..." -ForegroundColor Yellow
        npm test
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✓ Node.js tests passed" -ForegroundColor Green
        } else {
            Write-Host "✗ Node.js tests failed" -ForegroundColor Red
            $Errors++
        }
    }
}

# Run Python tests if pytest is available
if (Get-Command pytest -ErrorAction SilentlyContinue) {
    Write-Host "Running Python tests..." -ForegroundColor Yellow
    pytest
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Python tests passed" -ForegroundColor Green
    } else {
        Write-Host "✗ Python tests failed" -ForegroundColor Red
        $Errors++
    }
}

# Summary
if ($Errors -eq 0) {
    Write-Host "`n✓ All tests passed!" -ForegroundColor Green
    exit 0
} else {
    Write-Host "`n✗ Tests failed with $Errors errors" -ForegroundColor Red
    exit 1
}

