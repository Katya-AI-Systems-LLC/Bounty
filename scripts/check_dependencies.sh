#!/bin/bash
#
# Script to check if all dependencies are installed
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Checking dependencies...${NC}"

# Check Flutter
if command -v flutter >/dev/null 2>&1; then
    FLUTTER_VERSION=$(flutter --version | head -n 1)
    echo -e "${GREEN}✓ Flutter: $FLUTTER_VERSION${NC}"
else
    echo -e "${RED}✗ Flutter not found${NC}"
fi

# Check Dart
if command -v dart >/dev/null 2>&1; then
    DART_VERSION=$(dart --version)
    echo -e "${GREEN}✓ Dart: $DART_VERSION${NC}"
else
    echo -e "${RED}✗ Dart not found${NC}"
fi

# Check Git
if command -v git >/dev/null 2>&1; then
    GIT_VERSION=$(git --version)
    echo -e "${GREEN}✓ Git: $GIT_VERSION${NC}"
else
    echo -e "${RED}✗ Git not found${NC}"
fi

# Check Docker (optional)
if command -v docker >/dev/null 2>&1; then
    DOCKER_VERSION=$(docker --version)
    echo -e "${GREEN}✓ Docker: $DOCKER_VERSION${NC}"
else
    echo -e "${YELLOW}⚠ Docker not found (optional)${NC}"
fi

# Check Make (optional)
if command -v make >/dev/null 2>&1; then
    MAKE_VERSION=$(make --version | head -n 1)
    echo -e "${GREEN}✓ Make: $MAKE_VERSION${NC}"
else
    echo -e "${YELLOW}⚠ Make not found (optional)${NC}"
fi

echo -e "\n${BLUE}Dependency check completed!${NC}"

