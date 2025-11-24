#!/bin/bash
#
# Script to check code quality
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Checking code quality...${NC}"

ERRORS=0

# Check Flutter
if [ -f "apps/bugbounty/pubspec.yaml" ]; then
    echo -e "${YELLOW}Running Flutter analyze...${NC}"
    cd apps/bugbounty
    if flutter analyze; then
        echo -e "${GREEN}✓ Flutter analyze passed${NC}"
    else
        echo -e "${RED}✗ Flutter analyze failed${NC}"
        ERRORS=$((ERRORS + 1))
    fi
    cd ../..
fi

# Check for TODO/FIXME
echo -e "${YELLOW}Checking for TODO/FIXME comments...${NC}"
TODO_COUNT=$(find apps/bugbounty/lib -name "*.dart" -exec grep -l "TODO\|FIXME" {} \; | wc -l)
if [ "$TODO_COUNT" -gt 0 ]; then
    echo -e "${YELLOW}⚠ Found $TODO_COUNT files with TODO/FIXME comments${NC}"
else
    echo -e "${GREEN}✓ No TODO/FIXME comments found${NC}"
fi

# Check for debug statements
echo -e "${YELLOW}Checking for debug statements...${NC}"
DEBUG_COUNT=$(find apps/bugbounty/lib -name "*.dart" -exec grep -l "print(\|debugger\|console.log" {} \; 2>/dev/null | wc -l)
if [ "$DEBUG_COUNT" -gt 0 ]; then
    echo -e "${YELLOW}⚠ Found $DEBUG_COUNT files with debug statements${NC}"
else
    echo -e "${GREEN}✓ No debug statements found${NC}"
fi

# Summary
if [ $ERRORS -eq 0 ]; then
    echo -e "\n${GREEN}✓ Code quality check passed!${NC}"
    exit 0
else
    echo -e "\n${RED}✗ Code quality check failed with $ERRORS errors${NC}"
    exit 1
fi

