# PowerShell script to setup development environment

Write-Host "Setting up development environment..." -ForegroundColor Blue

# Check if Flutter is installed
if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
    Write-Host "Error: Flutter is not installed" -ForegroundColor Red
    Write-Host "Please install Flutter from: https://flutter.dev/docs/get-started/install" -ForegroundColor Yellow
    exit 1
}

# Run Flutter doctor
Write-Host "Running Flutter doctor..." -ForegroundColor Yellow
flutter doctor

# Install Flutter dependencies
if (Test-Path "apps/bugbounty/pubspec.yaml") {
    Write-Host "Installing Flutter dependencies..." -ForegroundColor Yellow
    Push-Location apps/bugbounty
    flutter pub get
    flutter pub upgrade
    Pop-Location
}

# Setup VS Code extensions if VS Code is installed
if (Get-Command code -ErrorAction SilentlyContinue) {
    Write-Host "Installing VS Code extensions..." -ForegroundColor Yellow
    if (Test-Path ".vscode/extensions.json") {
        $extensions = Get-Content ".vscode/extensions.json" | ConvertFrom-Json
        foreach ($ext in $extensions.recommendations) {
            code --install-extension $ext 2>$null
        }
    }
}

# Setup Git hooks
Write-Host "Setting up Git hooks..." -ForegroundColor Yellow
.\scripts\install_git_hooks.ps1

# Setup Husky if package.json exists and husky is installed
if ((Test-Path "package.json") -and (Test-Path "node_modules/.bin/husky")) {
    Write-Host "Setting up Husky..." -ForegroundColor Yellow
    npx husky install
}

# Create .env file if it doesn't exist
if (-not (Test-Path ".env")) {
    Write-Host "Creating .env file..." -ForegroundColor Yellow
    @"
# Environment variables
FLUTTER_ENV=development
API_BASE_URL=https://api.example.com
DEBUG=true
"@ | Out-File ".env" -Encoding UTF8
    Write-Host ".env file created" -ForegroundColor Green
}

Write-Host "`nDevelopment environment setup completed!" -ForegroundColor Green

