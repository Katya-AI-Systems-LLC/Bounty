# Linux Platform

## Overview
Native Linux application for Quantum Mesh Network.

## Requirements
- GCC 11+ or Clang 14+
- CMake 3.20+
- pkg-config
- BlueZ development libraries
- GTK4 or Qt6

## Build Instructions

### Dependencies (Ubuntu/Debian)
```bash
sudo apt-get update
sudo apt-get install -y build-essential cmake pkg-config \
    libbluetooth-dev libgtk-4-dev libadwaita-1-dev
```

### Build
```bash
cd platforms/linux
mkdir build && cd build
cmake .. -DCMAKE_BUILD_TYPE=Release
make -j$(nproc)
```

### Install
```bash
sudo make install
```

### Create Package (Debian/Ubuntu)
```bash
cpack -G DEB
```

## Architecture
- GTK4/Adwaita for modern UI
- BlueZ for Bluetooth mesh
- NetworkManager for network integration
- systemd for service management

## Features
- Native Linux desktop integration
- System tray support
- Desktop notifications
- AppIndicator support

