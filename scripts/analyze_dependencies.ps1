# PowerShell script to analyze project dependencies

Write-Host "Analyzing project dependencies..." -ForegroundColor Blue

# Analyze Flutter dependencies
if (Test-Path "apps/bugbounty/pubspec.yaml") {
    Write-Host "`nFlutter Dependencies:" -ForegroundColor Yellow
    Push-Location apps/bugbounty

    # Get dependency count
    $DepCount = (Select-String -Path "pubspec.yaml" -Pattern "^\s+[a-z]" | Where-Object { $_.Line -notmatch "flutter:" }).Count
    Write-Host "Total dependencies: $DepCount" -ForegroundColor Blue

    # List dependencies
    Write-Host "`nDependencies list:" -ForegroundColor Yellow
    Select-String -Path "pubspec.yaml" -Pattern "^\s+[a-z]" | Where-Object { $_.Line -notmatch "flutter:" } | ForEach-Object {
        $_.Line -replace "^\s+", "" -replace ":.*", ""
    }

    # Check for outdated dependencies
    Write-Host "`nChecking for outdated dependencies..." -ForegroundColor Yellow
    flutter pub outdated
    if ($LASTEXITCODE -ne 0) {
        Write-Host "⚠ Could not check outdated dependencies" -ForegroundColor Yellow
    }

    Pop-Location
}

# Analyze Node.js dependencies
if (Test-Path "package.json") {
    Write-Host "`nNode.js Dependencies:" -ForegroundColor Yellow

    if (Get-Command npm -ErrorAction SilentlyContinue) {
        # Get dependency count
        $PackageJson = Get-Content "package.json" | ConvertFrom-Json
        $DepCount = ($PackageJson.dependencies.PSObject.Properties.Count) + ($PackageJson.devDependencies.PSObject.Properties.Count)
        Write-Host "Total dependencies: $DepCount" -ForegroundColor Blue

        # Check for outdated dependencies
        Write-Host "`nChecking for outdated dependencies..." -ForegroundColor Yellow
        npm outdated
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✓ All dependencies are up to date" -ForegroundColor Green
        }
    }
}

# Analyze Python dependencies
if ((Test-Path "requirements.txt") -or (Test-Path "pyproject.toml")) {
    Write-Host "`nPython Dependencies:" -ForegroundColor Yellow

    if (Get-Command pip -ErrorAction SilentlyContinue) {
        if (Test-Path "requirements.txt") {
            $DepCount = (Get-Content "requirements.txt" | Measure-Object -Line).Lines
            Write-Host "Total dependencies: $DepCount" -ForegroundColor Blue
        }

        # Check for outdated dependencies
        Write-Host "`nChecking for outdated dependencies..." -ForegroundColor Yellow
        pip list --outdated
        if ($LASTEXITCODE -ne 0) {
            Write-Host "⚠ Could not check outdated dependencies" -ForegroundColor Yellow
        }
    }
}

# Analyze Rust dependencies
if (Test-Path "Cargo.toml") {
    Write-Host "`nRust Dependencies:" -ForegroundColor Yellow

    if (Get-Command cargo -ErrorAction SilentlyContinue) {
        # Get dependency count
        $DepCount = (Select-String -Path "Cargo.toml" -Pattern "^\[dependencies\]").Count
        Write-Host "Total dependencies: $DepCount" -ForegroundColor Blue

        # Check for outdated dependencies
        Write-Host "`nChecking for outdated dependencies..." -ForegroundColor Yellow
        cargo outdated
        if ($LASTEXITCODE -ne 0) {
            Write-Host "⚠ Could not check outdated dependencies" -ForegroundColor Yellow
        }
    }
}

Write-Host "`nDependency analysis completed!" -ForegroundColor Green

