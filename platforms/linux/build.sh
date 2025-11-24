#!/bin/bash
# Linux Build Script

set -e

echo "Building Linux app..."

# Create build directory
mkdir -p build
cd build

# Configure
cmake .. -DCMAKE_BUILD_TYPE=Release

# Build
cmake --build . --config Release

# Create packages
echo "Creating packages..."

# DEB package
if command -v dpkg-deb &> /dev/null; then
    echo "Creating DEB package..."
    cd ..
    ./packaging/build-deb.sh
fi

# RPM package
if command -v rpmbuild &> /dev/null; then
    echo "Creating RPM package..."
    ./packaging/build-rpm.sh
fi

# AppImage
if command -v appimagetool &> /dev/null; then
    echo "Creating AppImage..."
    ./packaging/build-appimage.sh
fi

echo "Build complete!"

