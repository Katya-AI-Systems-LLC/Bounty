# PowerShell script to initialize the project

Write-Host "Initializing project..." -ForegroundColor Blue

# Check dependencies
Write-Host "Checking dependencies..." -ForegroundColor Yellow
.\scripts\check_dependencies.ps1

# Setup Git remotes
Write-Host "Setting up Git remotes..." -ForegroundColor Yellow
.\scripts\setup_git_remotes.ps1

# Install Git hooks
Write-Host "Installing Git hooks..." -ForegroundColor Yellow
.\scripts\install_git_hooks.ps1

# Install Flutter dependencies
if (Test-Path "apps/bugbounty/pubspec.yaml") {
    Write-Host "Installing Flutter dependencies..." -ForegroundColor Yellow
    Push-Location apps/bugbounty
    flutter pub get
    Pop-Location
}

# Install Node.js dependencies if package.json exists
if (Test-Path "package.json") {
    Write-Host "Installing Node.js dependencies..." -ForegroundColor Yellow
    if (Get-Command npm -ErrorAction SilentlyContinue) {
        npm install
    } elseif (Get-Command yarn -ErrorAction SilentlyContinue) {
        yarn install
    }
}

# Setup GitHub labels if gh CLI is available
if (Get-Command gh -ErrorAction SilentlyContinue) {
    $SetupLabels = Read-Host "Setup GitHub labels? (y/n)"
    if ($SetupLabels -eq "y" -or $SetupLabels -eq "Y") {
        .\scripts\setup_labels.ps1
    }
}

# Validate project
Write-Host "Validating project..." -ForegroundColor Yellow
.\scripts\validate_project.ps1

Write-Host "`nProject initialization completed!" -ForegroundColor Green

