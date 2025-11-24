#!/bin/bash
#
# Script to build for all platforms
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Building for all platforms...${NC}"

if [ ! -f "apps/bugbounty/pubspec.yaml" ]; then
    echo -e "${RED}Error: Flutter project not found${NC}"
    exit 1
fi

cd apps/bugbounty

# Build Android APK
echo -e "${YELLOW}Building Android APK...${NC}"
if flutter build apk --release; then
    echo -e "${GREEN}✓ Android APK built successfully${NC}"
else
    echo -e "${RED}✗ Android APK build failed${NC}"
fi

# Build Android App Bundle
echo -e "${YELLOW}Building Android App Bundle...${NC}"
if flutter build appbundle --release; then
    echo -e "${GREEN}✓ Android App Bundle built successfully${NC}"
else
    echo -e "${RED}✗ Android App Bundle build failed${NC}"
fi

# Build iOS (requires macOS)
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo -e "${YELLOW}Building iOS...${NC}"
    if flutter build ios --release --no-codesign; then
        echo -e "${GREEN}✓ iOS built successfully${NC}"
    else
        echo -e "${RED}✗ iOS build failed${NC}"
    fi
else
    echo -e "${YELLOW}⚠ Skipping iOS build (requires macOS)${NC}"
fi

# Build Web
echo -e "${YELLOW}Building Web...${NC}"
if flutter build web --release; then
    echo -e "${GREEN}✓ Web built successfully${NC}"
else
    echo -e "${RED}✗ Web build failed${NC}"
fi

# Build Linux (requires Linux)
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo -e "${YELLOW}Building Linux...${NC}"
    if flutter build linux --release; then
        echo -e "${GREEN}✓ Linux built successfully${NC}"
    else
        echo -e "${RED}✗ Linux build failed${NC}"
    fi
else
    echo -e "${YELLOW}⚠ Skipping Linux build (requires Linux)${NC}"
fi

# Build Windows (requires Windows)
if [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "win32" ]]; then
    echo -e "${YELLOW}Building Windows...${NC}"
    if flutter build windows --release; then
        echo -e "${GREEN}✓ Windows built successfully${NC}"
    else
        echo -e "${RED}✗ Windows build failed${NC}"
    fi
else
    echo -e "${YELLOW}⚠ Skipping Windows build (requires Windows)${NC}"
fi

# Build macOS (requires macOS)
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo -e "${YELLOW}Building macOS...${NC}"
    if flutter build macos --release; then
        echo -e "${GREEN}✓ macOS built successfully${NC}"
    else
        echo -e "${RED}✗ macOS build failed${NC}"
    fi
else
    echo -e "${YELLOW}⚠ Skipping macOS build (requires macOS)${NC}"
fi

cd ../..

echo -e "\n${GREEN}Build process completed!${NC}"

