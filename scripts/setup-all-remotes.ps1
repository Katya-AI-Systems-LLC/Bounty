# Setup all Git remotes (PowerShell)

$ErrorActionPreference = "Continue"

Write-Host "Setting up all Git remotes..."

# International platforms
Write-Host "Adding GitHub..."
git remote add github https://github.com/username/bugbounty-hunter.git 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "GitHub already exists" }

Write-Host "Adding GitLab..."
git remote add gitlab https://gitlab.com/username/bugbounty-hunter.git 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "GitLab already exists" }

Write-Host "Adding Bitbucket..."
git remote add bitbucket https://bitbucket.org/username/bugbounty-hunter.git 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "Bitbucket already exists" }

# Russian platforms
Write-Host "Adding SourceCraft..."
git remote add sourcecraft https://sourcecraft.ru/username/bugbounty-hunter.git 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "SourceCraft already exists" }

Write-Host "Adding GitFlic..."
git remote add gitflic https://gitflic.ru/username/bugbounty-hunter.git 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "GitFlic already exists" }

Write-Host "Adding GitVerse..."
git remote add gitverse https://gitverse.ru/username/bugbounty-hunter.git 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "GitVerse already exists" }

# International (other countries)
Write-Host "Adding Gitee..."
git remote add gitee https://gitee.com/username/bugbounty-hunter.git 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "Gitee already exists" }

Write-Host "Adding Coding..."
git remote add coding https://coding.net/username/bugbounty-hunter.git 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "Coding already exists" }

Write-Host "All remotes set up!"
Write-Host ""
Write-Host "Current remotes:"
git remote -v

