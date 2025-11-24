# Aurora OS Platform

## Overview
Native application for Aurora OS (Russian mobile OS).

## Requirements
- Sailfish SDK
- Qt Creator
- Aurora OS SDK

## Build Instructions

### Setup Environment
```bash
export AURORA_SDK=/path/to/aurora-sdk
source $AURORA_SDK/environment-setup.sh
```

### Build
```bash
cd platforms/aurora
mkdir build && cd build
qmake ../QuantumMesh.pro
make
```

### Package
```bash
rpmbuild -ba quantum-mesh.spec
```

## Architecture
- Qt/QML for UI
- C++ for core logic
- Aurora-specific APIs
- Sailfish OS integration

## Features
- Native Aurora OS integration
- Qt Quick UI
- Sailfish OS gestures
- Aurora Store distribution

