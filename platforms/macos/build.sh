#!/bin/bash
# macOS Build Script

set -e

echo "Building macOS app..."

# Clean
xcodebuild clean -workspace BugBountyHunter.xcworkspace -scheme BugBountyHunter

# Build
xcodebuild build \
  -workspace BugBountyHunter.xcworkspace \
  -scheme BugBountyHunter \
  -configuration Release \
  -arch x86_64 \
  -arch arm64

# Create DMG
hdiutil create -volname "Bug Bounty Hunter" \
  -srcfolder build/Release/BugBountyHunter.app \
  -ov -format UDZO \
  build/BugBountyHunter.dmg

echo "Build complete!"

