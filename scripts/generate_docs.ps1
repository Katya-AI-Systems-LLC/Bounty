# PowerShell script to generate documentation

Write-Host "Generating documentation..." -ForegroundColor Blue

# Create docs directory if it doesn't exist
if (-not (Test-Path "docs/generated")) {
    New-Item -ItemType Directory -Path "docs/generated" -Force | Out-Null
}

# Generate API documentation
if (Get-Command dart -ErrorAction SilentlyContinue) {
    Write-Host "Generating Dart API documentation..." -ForegroundColor Yellow
    dart doc --output docs/generated/api
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Failed to generate API docs" -ForegroundColor Red
    }
}

# Generate code statistics
Write-Host "Generating code statistics..." -ForegroundColor Yellow
$stats = @"
# Code Statistics

Generated: $(Get-Date)

## Lines of Code

``````
$(Get-ChildItem -Path apps/bugbounty/lib -Filter *.dart -Recurse | Get-Content | Measure-Object -Line)
``````

## Files by Type

``````
$(Get-ChildItem -Path apps/bugbounty/lib -Recurse -File | Group-Object Extension | Sort-Object Count -Descending | Format-Table -AutoSize)
``````
"@

$stats | Out-File -FilePath "docs/generated/statistics.md" -Encoding UTF8

Write-Host "Documentation generated!" -ForegroundColor Green

