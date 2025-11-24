#!/bin/bash
#
# Script to clean all build artifacts and temporary files
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Cleaning all build artifacts and temporary files...${NC}"

# Clean Flutter
if command -v flutter >/dev/null 2>&1; then
    echo -e "${YELLOW}Cleaning Flutter...${NC}"
    flutter clean
fi

# Remove build directories
echo -e "${YELLOW}Removing build directories...${NC}"
rm -rf build/
rm -rf apps/bugbounty/build/
rm -rf .dart_tool/
rm -rf apps/bugbounty/.dart_tool/

# Remove coverage
echo -e "${YELLOW}Removing coverage...${NC}"
rm -rf coverage/
rm -rf apps/bugbounty/coverage/

# Remove temporary files
echo -e "${YELLOW}Removing temporary files...${NC}"
find . -type f -name "*.tmp" -delete
find . -type f -name "*.temp" -delete
find . -type f -name "*.log" -delete
find . -type d -name "tmp" -exec rm -rf {} + 2>/dev/null || true
find . -type d -name "temp" -exec rm -rf {} + 2>/dev/null || true

# Remove OS-specific files
echo -e "${YELLOW}Removing OS-specific files...${NC}"
find . -type f -name ".DS_Store" -delete
find . -type f -name "Thumbs.db" -delete
find . -type f -name "*.swp" -delete
find . -type f -name "*.swo" -delete
find . -type f -name "*~" -delete

echo -e "${GREEN}Clean completed!${NC}"

