#!/bin/bash
#
# Script to generate changelog from git commits
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Generating changelog from git commits...${NC}"

# Get version
read -p "Enter version (e.g., 1.0.0): " VERSION

if [ -z "$VERSION" ]; then
    echo -e "${RED}Error: Version is required${NC}"
    exit 1
fi

# Get date
DATE=$(date +%Y-%m-%d)

# Get last tag
LAST_TAG=$(git describe --tags --abbrev=0 2>/dev/null || echo "")

# Generate changelog
CHANGELOG="## [$VERSION] - $DATE\n\n"

if [ -n "$LAST_TAG" ]; then
    echo -e "${YELLOW}Getting changes since $LAST_TAG...${NC}"
    COMMITS=$(git log $LAST_TAG..HEAD --pretty=format:"- %s (%h)" --no-merges)
else
    echo -e "${YELLOW}Getting all commits...${NC}"
    COMMITS=$(git log --pretty=format:"- %s (%h)" --no-merges)
fi

CHANGELOG+="$COMMITS\n"

# Append to CHANGELOG.md
if [ -f "CHANGELOG.md" ]; then
    # Insert at the top after ## [Unreleased]
    sed -i "2a\\$CHANGELOG" CHANGELOG.md
    echo -e "${GREEN}Changelog updated!${NC}"
else
    echo -e "${YELLOW}CHANGELOG.md not found, creating new one...${NC}"
    echo -e "# Changelog\n\n$CHANGELOG" > CHANGELOG.md
    echo -e "${GREEN}Changelog created!${NC}"
fi

