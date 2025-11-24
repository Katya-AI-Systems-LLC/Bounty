# Windows UWP Build Script

$ErrorActionPreference = "Stop"

Write-Host "Building Windows UWP app..."

# Restore packages
dotnet restore

# Build
dotnet build -c Release

# Create package
Write-Host "Creating package..."
msbuild BugBountyHunter.csproj /t:CreateAppxPackage /p:Configuration=Release /p:AppxBundle=Always

Write-Host "Build complete!"

