# Windows UWP Platform

## Overview
Universal Windows Platform application for Quantum Mesh Network.

## Requirements
- Visual Studio 2022 with UWP workload
- Windows SDK 10.0.22621.0+
- Windows 10/11

## Build Instructions

### Using Visual Studio
1. Open `QuantumMesh.UWP.sln`
2. Select target platform (x64, ARM64)
3. Build solution (F7)

### Using MSBuild
```bash
msbuild platforms/winuwp/QuantumMesh.UWP.sln /p:Configuration=Release /p:Platform=x64
```

## Architecture
- XAML for UI
- C#/C++ for backend
- Windows.Devices.Bluetooth for mesh
- Windows.Networking for protocols

## Features
- Universal Windows Platform
- Adaptive UI for all screen sizes
- Windows Store distribution
- Background tasks
- Live tiles support

