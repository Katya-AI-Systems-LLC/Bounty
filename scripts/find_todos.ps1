# PowerShell script to find TODO, FIXME, HACK, XXX comments in code

Write-Host "Searching for TODO, FIXME, HACK, XXX comments..." -ForegroundColor Blue

# Search patterns
$Patterns = @("TODO", "FIXME", "HACK", "XXX", "NOTE", "BUG")

$Total = 0

foreach ($pattern in $Patterns) {
    Write-Host "`nSearching for $pattern:" -ForegroundColor Yellow

    # Search in Dart files
    if (Test-Path "apps/bugbounty/lib") {
        $DartFiles = Get-ChildItem -Path "apps/bugbounty/lib" -Filter *.dart -Recurse | Select-String -Pattern $pattern
        if ($DartFiles) {
            Write-Host "Found in Dart files:" -ForegroundColor Blue
            $DartFiles | Select-Object -First 20 | ForEach-Object { Write-Host "$($_.Path):$($_.LineNumber): $($_.Line)" }
            $Total += $DartFiles.Count
        }
    }

    # Search in JavaScript/TypeScript files
    $JsFiles = Get-ChildItem -Path . -Include *.js,*.ts,*.jsx,*.tsx -Recurse -ErrorAction SilentlyContinue |
        Where-Object { $_.FullName -notmatch "node_modules|\.dart_tool" } |
        Select-String -Pattern $pattern
    if ($JsFiles) {
        Write-Host "Found in JS/TS files:" -ForegroundColor Blue
        $JsFiles | Select-Object -First 20 | ForEach-Object { Write-Host "$($_.Path):$($_.LineNumber): $($_.Line)" }
        $Total += $JsFiles.Count
    }

    # Search in Python files
    $PyFiles = Get-ChildItem -Path . -Filter *.py -Recurse -ErrorAction SilentlyContinue |
        Where-Object { $_.FullName -notmatch "__pycache__" } |
        Select-String -Pattern $pattern
    if ($PyFiles) {
        Write-Host "Found in Python files:" -ForegroundColor Blue
        $PyFiles | Select-Object -First 20 | ForEach-Object { Write-Host "$($_.Path):$($_.LineNumber): $($_.Line)" }
        $Total += $PyFiles.Count
    }

    # Search in all other files
    $OtherFiles = Get-ChildItem -Path . -Recurse -File -ErrorAction SilentlyContinue |
        Where-Object { $_.FullName -notmatch "node_modules|\.dart_tool|\.git|build|__pycache__" } |
        Select-String -Pattern $pattern
    if ($OtherFiles) {
        Write-Host "Found in other files:" -ForegroundColor Blue
        $OtherFiles | Select-Object -First 20 | ForEach-Object { Write-Host "$($_.Path):$($_.LineNumber): $($_.Line)" }
        $Total += $OtherFiles.Count
    }
}

Write-Host "`nTotal comments found: $Total" -ForegroundColor Blue

if ($Total -eq 0) {
    Write-Host "✓ No TODO/FIXME/HACK/XXX comments found!" -ForegroundColor Green
    exit 0
} else {
    Write-Host "⚠ Found $Total comments. Review and address them." -ForegroundColor Yellow
    exit 0
}

