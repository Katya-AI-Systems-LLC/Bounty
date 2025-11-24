# PowerShell script to create a new branch with proper naming

Write-Host "Creating a new branch..." -ForegroundColor Blue

# Get branch type
Write-Host "Select branch type:" -ForegroundColor Yellow
Write-Host "1) feature"
Write-Host "2) bugfix"
Write-Host "3) hotfix"
Write-Host "4) release"
Write-Host "5) chore"
$BranchType = Read-Host "Enter choice (1-5, default: 1)"
if ([string]::IsNullOrWhiteSpace($BranchType)) {
    $BranchType = "1"
}

switch ($BranchType) {
    "1" { $Type = "feature" }
    "2" { $Type = "bugfix" }
    "3" { $Type = "hotfix" }
    "4" { $Type = "release" }
    "5" { $Type = "chore" }
    default { $Type = "feature" }
}

# Get branch name
$BranchName = Read-Host "Enter branch name (e.g., add-login-page)"

if ([string]::IsNullOrWhiteSpace($BranchName)) {
    Write-Host "Error: Branch name is required" -ForegroundColor Red
    exit 1
}

# Create full branch name
$FullBranchName = "$Type/$BranchName"

# Get base branch
$BaseBranch = Read-Host "Enter base branch (default: main)"
if ([string]::IsNullOrWhiteSpace($BaseBranch)) {
    $BaseBranch = "main"
}

# Checkout base branch
Write-Host "Checking out $BaseBranch..." -ForegroundColor Yellow
git checkout $BaseBranch
git pull

# Create new branch
Write-Host "Creating branch $FullBranchName..." -ForegroundColor Yellow
git checkout -b $FullBranchName

Write-Host "✓ Branch $FullBranchName created!" -ForegroundColor Green

