#!/bin/bash
# iOS Build Script

set -e

echo "Building iOS app..."

# Clean
xcodebuild clean -workspace BugBountyHunter.xcworkspace -scheme BugBountyHunter

# Build
xcodebuild build \
  -workspace BugBountyHunter.xcworkspace \
  -scheme BugBountyHunter \
  -configuration Release \
  -sdk iphoneos \
  -archivePath build/BugBountyHunter.xcarchive \
  archive

# Export IPA
xcodebuild -exportArchive \
  -archivePath build/BugBountyHunter.xcarchive \
  -exportPath build/ipa \
  -exportOptionsPlist ExportOptions.plist

echo "Build complete!"

