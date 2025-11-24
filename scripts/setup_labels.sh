#!/bin/bash
#
# Script to setup GitHub labels
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Setting up GitHub labels...${NC}"

# Check if gh CLI is installed
if ! command -v gh >/dev/null 2>&1; then
    echo -e "${RED}Error: GitHub CLI (gh) is not installed${NC}"
    echo -e "${YELLOW}Install it from: https://cli.github.com/${NC}"
    exit 1
fi

# Check if labels file exists
if [ ! -f ".github/labels.json" ]; then
    echo -e "${RED}Error: .github/labels.json not found${NC}"
    exit 1
fi

# Import labels
echo -e "${YELLOW}Importing labels...${NC}"
gh label import .github/labels.json --force

echo -e "${GREEN}Labels setup completed!${NC}"

