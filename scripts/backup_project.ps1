# PowerShell script to backup the project

Write-Host "Creating project backup..." -ForegroundColor Blue

# Create backup directory
$BackupDir = "backups/$(Get-Date -Format 'yyyyMMdd_HHmmss')"
New-Item -ItemType Directory -Path $BackupDir -Force | Out-Null

# Get project name
$ProjectName = Split-Path -Leaf (Get-Location)

# Create archive
$ArchiveName = "${ProjectName}_backup_$(Get-Date -Format 'yyyyMMdd_HHmmss').zip"

Write-Host "Creating archive: $ArchiveName" -ForegroundColor Yellow

# Exclude unnecessary files
$ExcludePatterns = @(
    ".git",
    "build",
    ".dart_tool",
    "coverage",
    "node_modules",
    "backups",
    "*.log",
    ".DS_Store",
    "Thumbs.db"
)

# Create archive
Compress-Archive -Path * -DestinationPath "$BackupDir/$ArchiveName" -Exclude $ExcludePatterns -Force

Write-Host "Backup created: $BackupDir/$ArchiveName" -ForegroundColor Green

# Show backup size
$BackupSize = (Get-Item "$BackupDir/$ArchiveName").Length / 1MB
Write-Host "Backup size: $([math]::Round($BackupSize, 2)) MB" -ForegroundColor Blue

