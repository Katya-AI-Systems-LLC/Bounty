#!/bin/bash
# Aurora OS Build Script

set -e

echo "Building Aurora OS app..."

# Create build directory
mkdir -p build
cd build

# Configure
qmake ../BugBountyHunter.pro CONFIG+=release

# Build
make -j$(nproc)

# Create RPM package
cd ..
if command -v rpmbuild &> /dev/null; then
    echo "Creating RPM package..."
    # TODO: Add RPM packaging
fi

echo "Build complete!"

