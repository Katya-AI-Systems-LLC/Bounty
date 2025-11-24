# PowerShell script to setup GitHub labels

Write-Host "Setting up GitHub labels..." -ForegroundColor Blue

# Check if gh CLI is installed
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    Write-Host "Error: GitHub CLI (gh) is not installed" -ForegroundColor Red
    Write-Host "Install it from: https://cli.github.com/" -ForegroundColor Yellow
    exit 1
}

# Check if labels file exists
if (-not (Test-Path ".github/labels.json")) {
    Write-Host "Error: .github/labels.json not found" -ForegroundColor Red
    exit 1
}

# Import labels
Write-Host "Importing labels..." -ForegroundColor Yellow
gh label import .github/labels.json --force

Write-Host "Labels setup completed!" -ForegroundColor Green

