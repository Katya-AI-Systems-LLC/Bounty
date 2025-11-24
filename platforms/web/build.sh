#!/bin/bash
# Web Build Script

set -e

echo "Building Web app..."

# Install dependencies
if [ ! -d "node_modules" ]; then
    npm install
fi

# Build Flutter Web
cd ../../apps/bugbounty
flutter build web --release

# Build Next.js (if using)
if [ -f "package.json" ]; then
    cd ../../platforms/web
    npm run build
fi

echo "Build complete!"

