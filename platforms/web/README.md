# Web Platform

## Overview
Web application for Quantum Mesh Network using WebAssembly and modern web technologies.

## Requirements
- Node.js 18+
- npm or yarn
- Emscripten SDK (for C++ compilation)

## Build Instructions

### Install Dependencies
```bash
cd platforms/web
npm install
```

### Development Server
```bash
npm run dev
```

### Build for Production
```bash
npm run build
```

### Build WebAssembly Module
```bash
./scripts/build_wasm.sh
```

## Architecture
- React/Next.js for UI
- WebAssembly for core quantum mesh logic
- Web Bluetooth API for device communication
- WebRTC for peer-to-peer connections
- Service Workers for offline support

## Features
- Progressive Web App (PWA)
- Web Bluetooth integration
- WebAssembly performance
- Responsive design
- Offline support

