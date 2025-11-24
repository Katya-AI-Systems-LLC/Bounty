#!/bin/bash
#
# Script to migrate repository to a new Git system
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Migrating repository to a new Git system...${NC}"

# List available remotes
echo -e "${YELLOW}Available remotes:${NC}"
git remote -v

# Get source remote
read -p "Enter source remote name (or press Enter for 'origin'): " SOURCE_REMOTE
SOURCE_REMOTE=${SOURCE_REMOTE:-origin}

# Get destination remote
read -p "Enter destination remote name: " DEST_REMOTE

if [ -z "$DEST_REMOTE" ]; then
    echo -e "${RED}Error: Destination remote is required${NC}"
    exit 1
fi

# Get destination URL
read -p "Enter destination remote URL: " DEST_URL

if [ -z "$DEST_URL" ]; then
    echo -e "${RED}Error: Destination URL is required${NC}"
    exit 1
fi

# Add destination remote
echo -e "${YELLOW}Adding destination remote...${NC}"
git remote add "$DEST_REMOTE" "$DEST_URL"

# Fetch from source
echo -e "${YELLOW}Fetching from source...${NC}"
git fetch "$SOURCE_REMOTE"

# Get all branches
BRANCHES=$(git branch -r | grep "$SOURCE_REMOTE" | grep -v HEAD | sed "s/$SOURCE_REMOTE\///")

# Push all branches
echo -e "${YELLOW}Pushing all branches...${NC}"
for branch in $BRANCHES; do
    echo -e "${BLUE}Pushing branch: $branch${NC}"
    git push "$DEST_REMOTE" "$SOURCE_REMOTE/$branch:refs/heads/$branch" || echo -e "${YELLOW}⚠ Failed to push $branch${NC}"
done

# Push all tags
echo -e "${YELLOW}Pushing all tags...${NC}"
git push "$DEST_REMOTE" --tags || echo -e "${YELLOW}⚠ Failed to push tags${NC}"

# Set default remote
read -p "Set $DEST_REMOTE as default remote? (y/n): " SET_DEFAULT
if [ "$SET_DEFAULT" = "y" ] || [ "$SET_DEFAULT" = "Y" ]; then
    git remote set-url origin "$DEST_URL"
    echo -e "${GREEN}✓ Default remote updated${NC}"
fi

echo -e "\n${GREEN}Migration completed!${NC}"
echo -e "${BLUE}New remote: $DEST_REMOTE${NC}"
echo -e "${BLUE}URL: $DEST_URL${NC}"

