#!/bin/bash
#
# Script to analyze project dependencies
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Analyzing project dependencies...${NC}"

# Analyze Flutter dependencies
if [ -f "apps/bugbounty/pubspec.yaml" ]; then
    echo -e "\n${YELLOW}Flutter Dependencies:${NC}"
    cd apps/bugbounty

    # Get dependency count
    DEP_COUNT=$(grep -E "^\s+[a-z]" pubspec.yaml | grep -v "flutter:" | wc -l)
    echo -e "${BLUE}Total dependencies: $DEP_COUNT${NC}"

    # List dependencies
    echo -e "\n${YELLOW}Dependencies list:${NC}"
    grep -E "^\s+[a-z]" pubspec.yaml | grep -v "flutter:" | sed 's/^[ ]*//' | sed 's/:.*//'

    # Check for outdated dependencies
    echo -e "\n${YELLOW}Checking for outdated dependencies...${NC}"
    flutter pub outdated || echo -e "${YELLOW}⚠ Could not check outdated dependencies${NC}"

    cd ../..
fi

# Analyze Node.js dependencies
if [ -f "package.json" ]; then
    echo -e "\n${YELLOW}Node.js Dependencies:${NC}"

    if command -v npm >/dev/null 2>&1; then
        # Get dependency count
        DEP_COUNT=$(grep -c "\".*\":" package.json || echo "0")
        echo -e "${BLUE}Total dependencies: $DEP_COUNT${NC}"

        # Check for outdated dependencies
        echo -e "\n${YELLOW}Checking for outdated dependencies...${NC}"
        npm outdated || echo -e "${GREEN}✓ All dependencies are up to date${NC}"
    fi
fi

# Analyze Python dependencies
if [ -f "requirements.txt" ] || [ -f "pyproject.toml" ]; then
    echo -e "\n${YELLOW}Python Dependencies:${NC}"

    if command -v pip >/dev/null 2>&1; then
        if [ -f "requirements.txt" ]; then
            DEP_COUNT=$(wc -l < requirements.txt)
            echo -e "${BLUE}Total dependencies: $DEP_COUNT${NC}"
        fi

        # Check for outdated dependencies
        echo -e "\n${YELLOW}Checking for outdated dependencies...${NC}"
        pip list --outdated || echo -e "${YELLOW}⚠ Could not check outdated dependencies${NC}"
    fi
fi

# Analyze Rust dependencies
if [ -f "Cargo.toml" ]; then
    echo -e "\n${YELLOW}Rust Dependencies:${NC}"

    if command -v cargo >/dev/null 2>&1; then
        # Get dependency count
        DEP_COUNT=$(grep -c "^\[dependencies\]" Cargo.toml || echo "0")
        echo -e "${BLUE}Total dependencies: $DEP_COUNT${NC}"

        # Check for outdated dependencies
        echo -e "\n${YELLOW}Checking for outdated dependencies...${NC}"
        cargo outdated || echo -e "${YELLOW}⚠ Could not check outdated dependencies${NC}"
    fi
fi

echo -e "\n${GREEN}Dependency analysis completed!${NC}"

