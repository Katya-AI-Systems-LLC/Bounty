#!/bin/bash
# Build WebAssembly module for Quantum Mesh Core

set -e

echo "Building WebAssembly module..."

# Check if Emscripten is installed
if ! command -v emcc &> /dev/null; then
    echo "Emscripten not found. Please install Emscripten SDK."
    exit 1
fi

# Build directory
BUILD_DIR="build/wasm"
mkdir -p $BUILD_DIR

# Build with Emscripten
cd ../../ai_quantum_mesh/core
mkdir -p build/wasm && cd build/wasm

emcmake cmake ../.. \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_TOOLCHAIN_FILE=$EMSDK/upstream/emscripten/cmake/Modules/Platform/Emscripten.cmake

emmake make -j$(nproc)

# Copy to web platform
cp libquantum_mesh_core.js ../../../../platforms/web/public/
cp libquantum_mesh_core.wasm ../../../../platforms/web/public/

echo "WebAssembly build complete!"

