#!/bin/bash
#
# Script to create a new branch with proper naming
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Creating a new branch...${NC}"

# Get branch type
echo -e "${YELLOW}Select branch type:${NC}"
echo "1) feature"
echo "2) bugfix"
echo "3) hotfix"
echo "4) release"
echo "5) chore"
read -p "Enter choice (1-5, default: 1): " BRANCH_TYPE
BRANCH_TYPE=${BRANCH_TYPE:-1}

case $BRANCH_TYPE in
    1) TYPE="feature" ;;
    2) TYPE="bugfix" ;;
    3) TYPE="hotfix" ;;
    4) TYPE="release" ;;
    5) TYPE="chore" ;;
    *) TYPE="feature" ;;
esac

# Get branch name
read -p "Enter branch name (e.g., add-login-page): " BRANCH_NAME

if [ -z "$BRANCH_NAME" ]; then
    echo -e "${RED}Error: Branch name is required${NC}"
    exit 1
fi

# Create full branch name
FULL_BRANCH_NAME="$TYPE/$BRANCH_NAME"

# Get base branch
read -p "Enter base branch (default: main): " BASE_BRANCH
BASE_BRANCH=${BASE_BRANCH:-main}

# Checkout base branch
echo -e "${YELLOW}Checking out $BASE_BRANCH...${NC}"
git checkout "$BASE_BRANCH"
git pull

# Create new branch
echo -e "${YELLOW}Creating branch $FULL_BRANCH_NAME...${NC}"
git checkout -b "$FULL_BRANCH_NAME"

echo -e "${GREEN}✓ Branch $FULL_BRANCH_NAME created!${NC}"

