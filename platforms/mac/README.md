# macOS Platform

## Overview
Native macOS application for Quantum Mesh Network.

## Requirements
- Xcode 15.0+
- macOS 12.0+
- Swift 5.9+

## Build Instructions

### Build
```bash
cd platforms/mac
xcodebuild -project QuantumMesh.xcodeproj -scheme QuantumMesh -configuration Release
```

### Create DMG
```bash
./scripts/create_dmg.sh
```

## Architecture
- SwiftUI for UI
- AppKit for native macOS features
- Network framework for mesh networking
- Core Bluetooth for device discovery

## Features
- Menu bar integration
- System tray support
- Native macOS notifications
- File system integration

