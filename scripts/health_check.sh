#!/bin/bash
#
# Script to perform health check of the project
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Performing health check...${NC}"

ERRORS=0
WARNINGS=0

# Check Flutter installation
if command -v flutter >/dev/null 2>&1; then
    echo -e "${GREEN}✓ Flutter is installed${NC}"
    FLUTTER_VERSION=$(flutter --version | head -n 1)
    echo -e "  ${BLUE}Version: $FLUTTER_VERSION${NC}"
else
    echo -e "${RED}✗ Flutter is not installed${NC}"
    ERRORS=$((ERRORS + 1))
fi

# Check Dart installation
if command -v dart >/dev/null 2>&1; then
    echo -e "${GREEN}✓ Dart is installed${NC}"
    DART_VERSION=$(dart --version)
    echo -e "  ${BLUE}Version: $DART_VERSION${NC}"
else
    echo -e "${RED}✗ Dart is not installed${NC}"
    ERRORS=$((ERRORS + 1))
fi

# Check Git installation
if command -v git >/dev/null 2>&1; then
    echo -e "${GREEN}✓ Git is installed${NC}"
    GIT_VERSION=$(git --version)
    echo -e "  ${BLUE}Version: $GIT_VERSION${NC}"
else
    echo -e "${RED}✗ Git is not installed${NC}"
    ERRORS=$((ERRORS + 1))
fi

# Check Flutter project
if [ -f "apps/bugbounty/pubspec.yaml" ]; then
    echo -e "${GREEN}✓ Flutter project found${NC}"

    # Check dependencies
    cd apps/bugbounty
    if flutter pub get >/dev/null 2>&1; then
        echo -e "${GREEN}✓ Flutter dependencies resolved${NC}"
    else
        echo -e "${YELLOW}⚠ Flutter dependencies need attention${NC}"
        WARNINGS=$((WARNINGS + 1))
    fi
    cd ../..
else
    echo -e "${YELLOW}⚠ Flutter project not found${NC}"
    WARNINGS=$((WARNINGS + 1))
fi

# Check Git remotes
REMOTE_COUNT=$(git remote | wc -l)
if [ "$REMOTE_COUNT" -gt 0 ]; then
    echo -e "${GREEN}✓ Git remotes configured ($REMOTE_COUNT remotes)${NC}"
else
    echo -e "${YELLOW}⚠ No Git remotes configured${NC}"
    WARNINGS=$((WARNINGS + 1))
fi

# Check Git hooks
HOOK_COUNT=$(find .git/hooks -type f -executable 2>/dev/null | wc -l)
if [ "$HOOK_COUNT" -gt 0 ]; then
    echo -e "${GREEN}✓ Git hooks installed ($HOOK_COUNT hooks)${NC}"
else
    echo -e "${YELLOW}⚠ No Git hooks installed${NC}"
    WARNINGS=$((WARNINGS + 1))
fi

# Check required files
REQUIRED_FILES=("README.md" "LICENSE" ".gitignore")
for file in "${REQUIRED_FILES[@]}"; do
    if [ -f "$file" ]; then
        echo -e "${GREEN}✓ $file exists${NC}"
    else
        echo -e "${YELLOW}⚠ $file not found${NC}"
        WARNINGS=$((WARNINGS + 1))
    fi
done

# Check disk space
DISK_USAGE=$(df -h . | awk 'NR==2 {print $5}' | sed 's/%//')
if [ "$DISK_USAGE" -lt 90 ]; then
    echo -e "${GREEN}✓ Disk space available (${DISK_USAGE}% used)${NC}"
else
    echo -e "${YELLOW}⚠ Disk space low (${DISK_USAGE}% used)${NC}"
    WARNINGS=$((WARNINGS + 1))
fi

# Summary
echo -e "\n${BLUE}Health Check Summary:${NC}"
echo -e "  ${GREEN}✓ Passed checks${NC}"
if [ $WARNINGS -gt 0 ]; then
    echo -e "  ${YELLOW}⚠ Warnings: $WARNINGS${NC}"
fi
if [ $ERRORS -gt 0 ]; then
    echo -e "  ${RED}✗ Errors: $ERRORS${NC}"
    exit 1
fi

if [ $WARNINGS -eq 0 ] && [ $ERRORS -eq 0 ]; then
    echo -e "\n${GREEN}✓ All health checks passed!${NC}"
    exit 0
else
    echo -e "\n${YELLOW}⚠ Health check completed with warnings${NC}"
    exit 0
fi

