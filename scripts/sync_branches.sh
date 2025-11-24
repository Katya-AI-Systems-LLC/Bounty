#!/bin/bash
#
# Script to sync branches across all remotes
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Syncing branches across all remotes...${NC}"

# Get all remotes
REMOTES=$(git remote)

if [ -z "$REMOTES" ]; then
    echo -e "${RED}Error: No remotes configured${NC}"
    exit 1
fi

# Get current branch
CURRENT_BRANCH=$(git branch --show-current)

echo -e "${YELLOW}Current branch: $CURRENT_BRANCH${NC}"

# Get all branches
BRANCHES=$(git branch | sed 's/^\*\? *//')

# For each remote
for remote in $REMOTES; do
    echo -e "\n${BLUE}Syncing with $remote...${NC}"

    # Fetch from remote
    echo -e "${YELLOW}Fetching from $remote...${NC}"
    git fetch "$remote" || echo -e "${YELLOW}⚠ Failed to fetch from $remote${NC}"

    # Push all branches
    for branch in $BRANCHES; do
        echo -e "${YELLOW}Pushing branch $branch to $remote...${NC}"
        git push "$remote" "$branch" || echo -e "${YELLOW}⚠ Failed to push $branch to $remote${NC}"
    done

    # Push all tags
    echo -e "${YELLOW}Pushing tags to $remote...${NC}"
    git push "$remote" --tags || echo -e "${YELLOW}⚠ Failed to push tags to $remote${NC}"
done

echo -e "\n${GREEN}Branch sync completed!${NC}"

