# PowerShell script to setup Git remotes for multiple Git hosting services

Write-Host "Setting up Git remotes for multiple hosting services..." -ForegroundColor Blue

# Function to add remote
function Add-Remote {
    param(
        [string]$Name,
        [string]$Url,
        [string]$ConfigFile
    )
    
    if (Test-Path $ConfigFile) {
        Write-Host "Adding remote: $Name" -ForegroundColor Yellow
        git remote add $Name $Url 2>$null
        if ($LASTEXITCODE -ne 0) {
            git remote set-url $Name $Url
        }
        Write-Host "✓ Remote '$Name' configured" -ForegroundColor Green
    } else {
        Write-Host "✗ Config file not found: $ConfigFile" -ForegroundColor Red
    }
}

# Read username and project name
$GitUsername = Read-Host "Enter your Git username"
$ProjectName = Read-Host "Enter project name [bugbounty-hunter]"
if ([string]::IsNullOrWhiteSpace($ProjectName)) {
    $ProjectName = "bugbounty-hunter"
}

# Setup remotes
Write-Host "`nSetting up remotes..." -ForegroundColor Blue

# GitHub
Add-Remote -Name "github" -Url "https://github.com/$GitUsername/$ProjectName.git" -ConfigFile ".git/config.github"

# GitLab
Add-Remote -Name "gitlab" -Url "https://gitlab.com/$GitUsername/$ProjectName.git" -ConfigFile ".git/config.gitlab"

# Bitbucket
Add-Remote -Name "bitbucket" -Url "https://bitbucket.org/$GitUsername/$ProjectName.git" -ConfigFile ".git/config.bitbucket"

# Gitea
Add-Remote -Name "gitea" -Url "https://gitea.com/$GitUsername/$ProjectName.git" -ConfigFile ".git/config.gitea"

# Codeberg
Add-Remote -Name "codeberg" -Url "https://codeberg.org/$GitUsername/$ProjectName.git" -ConfigFile ".git/config.codeberg"

# Forgejo
Add-Remote -Name "forgejo" -Url "https://forgejo.org/$GitUsername/$ProjectName.git" -ConfigFile ".git/config.forgejo"

# SourceHut
Add-Remote -Name "sourcehut" -Url "https://git.sr.ht/~$GitUsername/$ProjectName" -ConfigFile ".git/config.sourcehut"

# NotABug
Add-Remote -Name "notabug" -Url "https://notabug.org/$GitUsername/$ProjectName.git" -ConfigFile ".git/config.notabug"

# GitVerse (Russian)
$GitVerseUsername = Read-Host "Enter GitVerse username (or press Enter to skip)"
if (-not [string]::IsNullOrWhiteSpace($GitVerseUsername)) {
    Add-Remote -Name "gitverse" -Url "https://gitverse.ru/$GitVerseUsername/$ProjectName.git" -ConfigFile ".git/config.gitverse"
}

# GitFlic (Russian)
$GitFlicUsername = Read-Host "Enter GitFlic username (or press Enter to skip)"
if (-not [string]::IsNullOrWhiteSpace($GitFlicUsername)) {
    Add-Remote -Name "gitflic" -Url "https://gitflic.ru/project/$GitFlicUsername/$ProjectName.git" -ConfigFile ".git/config.gitflic"
}

# SourceCraft (Russian)
$SourceCraftUsername = Read-Host "Enter SourceCraft username (or press Enter to skip)"
if (-not [string]::IsNullOrWhiteSpace($SourceCraftUsername)) {
    Add-Remote -Name "sourcecraft" -Url "https://sourcecraft.ru/$SourceCraftUsername/$ProjectName.git" -ConfigFile ".git/config.sourcecraft"
}

# Self-hosted
$SelfHostedUrl = Read-Host "Enter self-hosted Git URL (or press Enter to skip)"
if (-not [string]::IsNullOrWhiteSpace($SelfHostedUrl)) {
    Add-Remote -Name "selfhosted" -Url $SelfHostedUrl -ConfigFile ".git/config.selfhosted"
}

Write-Host "`nAll remotes configured!" -ForegroundColor Green
Write-Host "List of configured remotes:" -ForegroundColor Blue
git remote -v

Write-Host "`nTo push to all remotes, use:" -ForegroundColor Yellow
Write-Host "  git push --all --all" -ForegroundColor Blue
Write-Host "`nOr push to specific remote:" -ForegroundColor Yellow
Write-Host "  git push github main" -ForegroundColor Blue
Write-Host "  git push gitlab main" -ForegroundColor Blue
Write-Host "  git push gitverse main" -ForegroundColor Blue

