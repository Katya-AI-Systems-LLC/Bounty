# Windows Platform

## Overview
Native Windows application for Quantum Mesh Network.

## Requirements
- Visual Studio 2022
- Windows SDK 10.0.22621.0+
- C++20 compiler
- CMake 3.20+

## Build Instructions

### Using Visual Studio
```bash
cd platforms/win
cmake -B build -S . -G "Visual Studio 17 2022"
cmake --build build --config Release
```

### Using MSBuild
```bash
msbuild platforms/win/QuantumMesh.sln /p:Configuration=Release /p:Platform=x64
```

## Architecture
- WinUI 3 for modern UI
- C++/WinRT for Windows Runtime
- Windows.Devices.Bluetooth for mesh networking
- Windows.Networking for quantum protocols

## Features
- Modern Fluent Design UI
- System tray integration
- Windows notifications
- Background tasks support

