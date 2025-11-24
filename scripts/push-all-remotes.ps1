# Push to all Git remotes (PowerShell)

$ErrorActionPreference = "Continue"

Write-Host "Pushing to all Git remotes..."

# International platforms
Write-Host "Pushing to GitHub..."
git push github main 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "Failed to push to GitHub" }

Write-Host "Pushing to GitLab..."
git push gitlab main 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "Failed to push to GitLab" }

Write-Host "Pushing to Bitbucket..."
git push bitbucket main 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "Failed to push to Bitbucket" }

# Russian platforms
Write-Host "Pushing to SourceCraft..."
git push sourcecraft main 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "Failed to push to SourceCraft" }

Write-Host "Pushing to GitFlic..."
git push gitflic main 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "Failed to push to GitFlic" }

Write-Host "Pushing to GitVerse..."
git push gitverse main 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "Failed to push to GitVerse" }

# International (other countries)
Write-Host "Pushing to Gitee..."
git push gitee main 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "Failed to push to Gitee" }

Write-Host "Pushing to Coding..."
git push coding main 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "Failed to push to Coding" }

Write-Host "All remotes pushed!"

