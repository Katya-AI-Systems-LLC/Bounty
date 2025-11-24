#!/bin/bash
#
# Script to validate project structure and files
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Validating project structure...${NC}"

ERRORS=0

# Check required files
REQUIRED_FILES=(
    "README.md"
    "LICENSE"
    "CONTRIBUTING.md"
    "CHANGELOG.md"
    ".gitignore"
    "apps/bugbounty/pubspec.yaml"
    "apps/bugbounty/lib/main.dart"
)

for file in "${REQUIRED_FILES[@]}"; do
    if [ -f "$file" ]; then
        echo -e "${GREEN}✓ $file${NC}"
    else
        echo -e "${RED}✗ $file not found${NC}"
        ERRORS=$((ERRORS + 1))
    fi
done

# Check required directories
REQUIRED_DIRS=(
    "apps/bugbounty/lib"
    "apps/bugbounty/test"
    "docs"
    "scripts"
)

for dir in "${REQUIRED_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        echo -e "${GREEN}✓ $dir/${NC}"
    else
        echo -e "${RED}✗ $dir/ not found${NC}"
        ERRORS=$((ERRORS + 1))
    fi
done

# Check Flutter project
if [ -f "apps/bugbounty/pubspec.yaml" ]; then
    echo -e "${YELLOW}Checking Flutter project...${NC}"
    cd apps/bugbounty
    if flutter pub get >/dev/null 2>&1; then
        echo -e "${GREEN}✓ Flutter dependencies resolved${NC}"
    else
        echo -e "${RED}✗ Flutter dependencies failed${NC}"
        ERRORS=$((ERRORS + 1))
    fi
    cd ../..
fi

# Summary
if [ $ERRORS -eq 0 ]; then
    echo -e "\n${GREEN}✓ Project validation passed!${NC}"
    exit 0
else
    echo -e "\n${RED}✗ Project validation failed with $ERRORS errors${NC}"
    exit 1
fi

