#!/bin/bash
# Build script for all platforms

set -e

echo "Building Quantum Mesh Network for all platforms..."

# Build Core
echo "Building Core..."
cd ai_quantum_mesh/core
mkdir -p build && cd build
cmake .. -DCMAKE_BUILD_TYPE=Release
make -j$(nproc)
cd ../../..

# Build iOS
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "Building iOS..."
    cd platforms/ios
    pod install
    xcodebuild -workspace QuantumMesh.xcworkspace -scheme QuantumMesh -configuration Release
    cd ../..
fi

# Build macOS
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "Building macOS..."
    cd platforms/mac
    xcodebuild -project QuantumMesh.xcodeproj -scheme QuantumMesh -configuration Release
    cd ../..
fi

# Build Windows
if command -v cmake &> /dev/null; then
    echo "Building Windows..."
    cd platforms/win
    mkdir -p build && cd build
    cmake .. -DCMAKE_BUILD_TYPE=Release
    cmake --build . --config Release
    cd ../..
fi

# Build Linux
if command -v cmake &> /dev/null; then
    echo "Building Linux..."
    cd platforms/linux
    mkdir -p build && cd build
    cmake .. -DCMAKE_BUILD_TYPE=Release
    make -j$(nproc)
    cd ../..
fi

# Build Web
if command -v npm &> /dev/null; then
    echo "Building Web..."
    cd platforms/web
    npm install
    npm run build
    cd ../..
fi

echo "All builds completed!"

