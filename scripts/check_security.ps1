# PowerShell script to check for security issues

Write-Host "Checking for security issues..." -ForegroundColor Blue

$Errors = 0
$Warnings = 0

# Check for hardcoded secrets
Write-Host "Checking for hardcoded secrets..." -ForegroundColor Yellow
$SecretPatterns = @("password", "secret", "api_key", "apikey", "access_token", "private_key", "PRIVATE_KEY")

foreach ($pattern in $SecretPatterns) {
    $Files = Get-ChildItem -Path . -Include *.dart,*.js,*.ts,*.py -Recurse -ErrorAction SilentlyContinue |
        Where-Object { $_.FullName -notmatch "node_modules|\.dart_tool|\.git|test|example" } |
        Select-String -Pattern $pattern -CaseSensitive:$false
    if ($Files) {
        Write-Host "⚠ Found potential hardcoded $pattern (count: $($Files.Count))" -ForegroundColor Red
        $Warnings++
    }
}

# Check for .env files in git
$EnvFiles = git ls-files | Select-String "\.env$"
if ($EnvFiles) {
    Write-Host "✗ .env file is tracked in git" -ForegroundColor Red
    Write-Host "  Consider adding .env to .gitignore" -ForegroundColor Yellow
    $Errors++
}

# Check for API keys in code
$ApiKeys = Get-ChildItem -Path . -Include *.dart,*.js,*.ts -Recurse -ErrorAction SilentlyContinue |
    Where-Object { $_.FullName -notmatch "node_modules|\.dart_tool|\.git|test" } |
    Select-String -Pattern "api[_-]key|apikey" -CaseSensitive:$false
if ($ApiKeys) {
    Write-Host "⚠ Potential API keys found in code" -ForegroundColor Yellow
    $Warnings++
}

# Check for SQL injection vulnerabilities
Write-Host "Checking for SQL injection vulnerabilities..." -ForegroundColor Yellow
$SqlInjection = Get-ChildItem -Path . -Include *.dart,*.js,*.ts,*.py -Recurse -ErrorAction SilentlyContinue |
    Where-Object { $_.FullName -notmatch "node_modules|\.dart_tool|\.git|test" } |
    Select-String -Pattern "execute.*\+.*|query.*\+.*" -CaseSensitive:$false
if ($SqlInjection) {
    Write-Host "⚠ Potential SQL injection vulnerabilities found" -ForegroundColor Yellow
    $Warnings++
}

# Check for XSS vulnerabilities
Write-Host "Checking for XSS vulnerabilities..." -ForegroundColor Yellow
$Xss = Get-ChildItem -Path . -Include *.dart,*.js,*.ts -Recurse -ErrorAction SilentlyContinue |
    Where-Object { $_.FullName -notmatch "node_modules|\.dart_tool|\.git|test" } |
    Select-String -Pattern "innerHTML|dangerouslySetInnerHTML" -CaseSensitive:$false
if ($Xss) {
    Write-Host "⚠ Potential XSS vulnerabilities found" -ForegroundColor Yellow
    $Warnings++
}

# Check for debug statements
Write-Host "Checking for debug statements..." -ForegroundColor Yellow
$DebugStatements = Get-ChildItem -Path . -Include *.dart,*.js,*.ts -Recurse -ErrorAction SilentlyContinue |
    Where-Object { $_.FullName -notmatch "node_modules|\.dart_tool|\.git|test" } |
    Select-String -Pattern "print\(|console\.log|debugger"
$DebugCount = $DebugStatements.Count
if ($DebugCount -gt 0) {
    Write-Host "⚠ Found $DebugCount debug statements" -ForegroundColor Yellow
    $Warnings++
}

# Summary
Write-Host "`nSecurity Check Summary:" -ForegroundColor Blue
if ($Warnings -gt 0) {
    Write-Host "  ⚠ Warnings: $Warnings" -ForegroundColor Yellow
}
if ($Errors -gt 0) {
    Write-Host "  ✗ Errors: $Errors" -ForegroundColor Red
    exit 1
}

if ($Warnings -eq 0 -and $Errors -eq 0) {
    Write-Host "✓ No security issues found!" -ForegroundColor Green
    exit 0
} else {
    Write-Host "⚠ Security check completed with warnings" -ForegroundColor Yellow
    exit 0
}

