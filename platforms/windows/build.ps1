# Windows Build Script

$ErrorActionPreference = "Stop"

Write-Host "Building Windows app..."

# Create build directory
New-Item -ItemType Directory -Force -Path build | Out-Null

# Configure
cmake -B build -S . -DCMAKE_BUILD_TYPE=Release

# Build
cmake --build build --config Release

# Create installer
Write-Host "Creating installer..."
# TODO: Add NSIS or WiX installer script

Write-Host "Build complete!"

