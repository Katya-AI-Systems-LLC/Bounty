# PowerShell script to install Git hooks

Write-Host "Installing Git hooks..." -ForegroundColor Blue

# Check if .git directory exists
if (-not (Test-Path ".git")) {
    Write-Host "Error: Not a Git repository" -ForegroundColor Red
    exit 1
}

# Create hooks directory if it doesn't exist
if (-not (Test-Path ".git/hooks")) {
    New-Item -ItemType Directory -Path ".git/hooks" -Force | Out-Null
}

# List of hooks to install
$Hooks = @(
    "pre-commit",
    "pre-push",
    "commit-msg",
    "post-merge",
    "post-checkout",
    "post-rewrite",
    "prepare-commit-msg",
    "update",
    "applypatch-msg",
    "pre-applypatch",
    "post-applypatch",
    "pre-rebase",
    "post-receive",
    "pre-receive",
    "update-server-info",
    "pre-auto-gc",
    "post-update",
    "push-to-checkout",
    "sendemail-validate",
    "fsmonitor-watchman",
    "p4-changelist",
    "p4-prepare-changelist",
    "p4-post-changelist",
    "p4-pre-submit",
    "post-index-change"
)

# Install hooks
foreach ($hook in $Hooks) {
    $hookPath = ".git/hooks/$hook"
    if (Test-Path $hookPath) {
        Write-Host "✓ Hook '$hook' already installed" -ForegroundColor Green
    } else {
        Write-Host "Installing hook '$hook'..." -ForegroundColor Yellow
        $samplePath = ".git/hooks/$hook.sample"
        if (Test-Path $samplePath) {
            Copy-Item $samplePath $hookPath
            Write-Host "✓ Hook '$hook' installed" -ForegroundColor Green
        } else {
            Write-Host "⚠ Hook '$hook' template not found" -ForegroundColor Yellow
        }
    }
}

Write-Host "`nGit hooks installation completed!" -ForegroundColor Green

