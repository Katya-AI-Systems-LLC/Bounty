#!/bin/bash
#
# Script to create a new release
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Creating a new release...${NC}"

# Get version
read -p "Enter version (e.g., 1.0.0): " VERSION

if [ -z "$VERSION" ]; then
    echo -e "${RED}Error: Version is required${NC}"
    exit 1
fi

# Get release notes
read -p "Enter release notes (or press Enter to skip): " NOTES

# Create tag
echo -e "${YELLOW}Creating tag v$VERSION...${NC}"
git tag -a "v$VERSION" -m "Release v$VERSION

$NOTES"

# Push tag
read -p "Push tag to remote? (y/n): " PUSH_TAG
if [ "$PUSH_TAG" = "y" ] || [ "$PUSH_TAG" = "Y" ]; then
    echo -e "${YELLOW}Pushing tag...${NC}"
    git push origin "v$VERSION"

    # Push to all remotes if configured
    read -p "Push to all remotes? (y/n): " PUSH_ALL
    if [ "$PUSH_ALL" = "y" ] || [ "$PUSH_ALL" = "Y" ]; then
        ./scripts/push_to_all.sh
    fi
fi

echo -e "${GREEN}Release v$VERSION created!${NC}"

