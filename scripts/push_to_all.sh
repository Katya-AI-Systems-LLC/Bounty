#!/bin/bash
#
# Script to push to all configured Git remotes
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Pushing to all configured Git remotes...${NC}"

# Get current branch
CURRENT_BRANCH=$(git branch --show-current)

if [ -z "$CURRENT_BRANCH" ]; then
    echo -e "${RED}Error: Not on any branch${NC}"
    exit 1
fi

echo -e "${YELLOW}Current branch: $CURRENT_BRANCH${NC}"

# Get all remotes
REMOTES=$(git remote)

if [ -z "$REMOTES" ]; then
    echo -e "${RED}Error: No remotes configured${NC}"
    exit 1
fi

# Push to each remote
for remote in $REMOTES; do
    echo -e "\n${BLUE}Pushing to $remote...${NC}"
    if git push "$remote" "$CURRENT_BRANCH"; then
        echo -e "${GREEN}✓ Successfully pushed to $remote${NC}"
    else
        echo -e "${RED}✗ Failed to push to $remote${NC}"
    fi
done

echo -e "\n${GREEN}Push to all remotes completed!${NC}"

