#!/bin/bash
#
# Script to cleanup old merged branches
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Cleaning up old merged branches...${NC}"

# Get main branch
read -p "Enter main branch name (default: main): " MAIN_BRANCH
MAIN_BRANCH=${MAIN_BRANCH:-main}

# Checkout main branch
echo -e "${YELLOW}Checking out $MAIN_BRANCH...${NC}"
git checkout "$MAIN_BRANCH"
git pull

# Get merged branches
MERGED_BRANCHES=$(git branch --merged | grep -v "$MAIN_BRANCH" | grep -v "^\*" | sed 's/^[ ]*//')

if [ -z "$MERGED_BRANCHES" ]; then
    echo -e "${GREEN}✓ No merged branches to cleanup${NC}"
    exit 0
fi

echo -e "${YELLOW}Found merged branches:${NC}"
echo "$MERGED_BRANCHES"

# Confirm deletion
read -p "Delete these branches? (y/n): " CONFIRM

if [ "$CONFIRM" != "y" ] && [ "$CONFIRM" != "Y" ]; then
    echo -e "${YELLOW}Cancelled${NC}"
    exit 0
fi

# Delete merged branches
DELETED=0
for branch in $MERGED_BRANCHES; do
    echo -e "${YELLOW}Deleting branch: $branch${NC}"
    if git branch -d "$branch"; then
        DELETED=$((DELETED + 1))
    else
        echo -e "${YELLOW}⚠ Failed to delete $branch (may need -D flag)${NC}"
    fi
done

echo -e "\n${GREEN}Cleanup completed!${NC}"
echo -e "${BLUE}Deleted $DELETED branches${NC}"

