#!/bin/bash
# Create DMG installer for macOS

set -e

VERSION=${1:-1.0.0}
APP_NAME="QuantumMesh"
DMG_NAME="${APP_NAME}-${VERSION}.dmg"

echo "Creating DMG installer..."

# Create DMG
hdiutil create -volname "$APP_NAME" -srcfolder "build/Release/$APP_NAME.app" -ov -format UDZO "$DMG_NAME"

echo "DMG created: $DMG_NAME"

