#!/bin/bash
#
# Script to run all tests
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Running all tests...${NC}"

ERRORS=0

# Run Flutter tests
if [ -f "apps/bugbounty/pubspec.yaml" ]; then
    echo -e "${YELLOW}Running Flutter tests...${NC}"
    cd apps/bugbounty
    if flutter test; then
        echo -e "${GREEN}✓ Flutter tests passed${NC}"
    else
        echo -e "${RED}✗ Flutter tests failed${NC}"
        ERRORS=$((ERRORS + 1))
    fi
    cd ../..
fi

# Run Node.js tests if package.json exists
if [ -f "package.json" ]; then
    if grep -q "\"test\"" package.json; then
        echo -e "${YELLOW}Running Node.js tests...${NC}"
        if npm test; then
            echo -e "${GREEN}✓ Node.js tests passed${NC}"
        else
            echo -e "${RED}✗ Node.js tests failed${NC}"
            ERRORS=$((ERRORS + 1))
        fi
    fi
fi

# Run Python tests if pytest is available
if command -v pytest >/dev/null 2>&1; then
    echo -e "${YELLOW}Running Python tests...${NC}"
    if pytest; then
        echo -e "${GREEN}✓ Python tests passed${NC}"
    else
        echo -e "${RED}✗ Python tests failed${NC}"
        ERRORS=$((ERRORS + 1))
    fi
fi

# Summary
if [ $ERRORS -eq 0 ]; then
    echo -e "\n${GREEN}✓ All tests passed!${NC}"
    exit 0
else
    echo -e "\n${RED}✗ Tests failed with $ERRORS errors${NC}"
    exit 1
fi

