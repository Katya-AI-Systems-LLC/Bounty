#!/bin/bash
#
# Script to update all dependencies
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Updating dependencies...${NC}"

# Update Flutter dependencies
if [ -f "apps/bugbounty/pubspec.yaml" ]; then
    echo -e "${YELLOW}Updating Flutter dependencies...${NC}"
    cd apps/bugbounty
    flutter pub upgrade
    flutter pub get
    cd ../..
    echo -e "${GREEN}✓ Flutter dependencies updated${NC}"
fi

# Update Git submodules if any
if [ -f ".gitmodules" ]; then
    echo -e "${YELLOW}Updating Git submodules...${NC}"
    git submodule update --remote --recursive
    echo -e "${GREEN}✓ Git submodules updated${NC}"
fi

echo -e "\n${GREEN}All dependencies updated!${NC}"

