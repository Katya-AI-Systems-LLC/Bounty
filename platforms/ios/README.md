# iOS Platform

## Overview
Native iOS application for Quantum Mesh Network.

## Requirements
- Xcode 15.0+
- iOS 15.0+
- Swift 5.9+
- CocoaPods (for dependencies)

## Build Instructions

### Setup
```bash
cd platforms/ios
pod install
```

### Build
```bash
xcodebuild -workspace QuantumMesh.xcworkspace -scheme QuantumMesh -configuration Release
```

### Run Tests
```bash
xcodebuild test -workspace QuantumMesh.xcworkspace -scheme QuantumMesh -destination 'platform=iOS Simulator,name=iPhone 15'
```

## Architecture
- SwiftUI for UI
- Combine for reactive programming
- Core Bluetooth for mesh networking
- Network framework for quantum protocols

## Dependencies
- QuantumMeshCore (native C++ bridge)
- SwiftUI
- Combine

