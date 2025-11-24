#!/bin/bash
#
# Script to initialize the project
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Initializing project...${NC}"

# Check dependencies
echo -e "${YELLOW}Checking dependencies...${NC}"
./scripts/check_dependencies.sh

# Setup Git remotes
echo -e "${YELLOW}Setting up Git remotes...${NC}"
./scripts/setup_git_remotes.sh

# Install Git hooks
echo -e "${YELLOW}Installing Git hooks...${NC}"
./scripts/install_git_hooks.sh

# Install Flutter dependencies
if [ -f "apps/bugbounty/pubspec.yaml" ]; then
    echo -e "${YELLOW}Installing Flutter dependencies...${NC}"
    cd apps/bugbounty
    flutter pub get
    cd ../..
fi

# Install Node.js dependencies if package.json exists
if [ -f "package.json" ]; then
    echo -e "${YELLOW}Installing Node.js dependencies...${NC}"
    if command -v npm >/dev/null 2>&1; then
        npm install
    elif command -v yarn >/dev/null 2>&1; then
        yarn install
    fi
fi

# Setup GitHub labels if gh CLI is available
if command -v gh >/dev/null 2>&1; then
    read -p "Setup GitHub labels? (y/n): " SETUP_LABELS
    if [ "$SETUP_LABELS" = "y" ] || [ "$SETUP_LABELS" = "Y" ]; then
        ./scripts/setup_labels.sh
    fi
fi

# Validate project
echo -e "${YELLOW}Validating project...${NC}"
./scripts/validate_project.sh

echo -e "\n${GREEN}Project initialization completed!${NC}"

