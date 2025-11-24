#!/bin/bash
#
# Script to setup Git remotes for multiple Git hosting services
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Setting up Git remotes for multiple hosting services...${NC}"

# Function to add remote
add_remote() {
    local name=$1
    local url=$2
    local config_file=".git/config.$name"
    
    if [ -f "$config_file" ]; then
        echo -e "${YELLOW}Adding remote: $name${NC}"
        git remote add "$name" "$url" 2>/dev/null || git remote set-url "$name" "$url"
        echo -e "${GREEN}✓ Remote '$name' configured${NC}"
    else
        echo -e "${RED}✗ Config file not found: $config_file${NC}"
    fi
}

# Read username and project name
read -p "Enter your Git username: " GIT_USERNAME
read -p "Enter project name [bugbounty-hunter]: " PROJECT_NAME
PROJECT_NAME=${PROJECT_NAME:-bugbounty-hunter}

# Setup remotes
echo -e "\n${BLUE}Setting up remotes...${NC}"

# GitHub
add_remote "github" "https://github.com/$GIT_USERNAME/$PROJECT_NAME.git"

# GitLab
add_remote "gitlab" "https://gitlab.com/$GIT_USERNAME/$PROJECT_NAME.git"

# Bitbucket
add_remote "bitbucket" "https://bitbucket.org/$GIT_USERNAME/$PROJECT_NAME.git"

# Gitea
add_remote "gitea" "https://gitea.com/$GIT_USERNAME/$PROJECT_NAME.git"

# Codeberg
add_remote "codeberg" "https://codeberg.org/$GIT_USERNAME/$PROJECT_NAME.git"

# Forgejo
add_remote "forgejo" "https://forgejo.org/$GIT_USERNAME/$PROJECT_NAME.git"

# SourceHut
add_remote "sourcehut" "https://git.sr.ht/~$GIT_USERNAME/$PROJECT_NAME"

# NotABug
add_remote "notabug" "https://notabug.org/$GIT_USERNAME/$PROJECT_NAME.git"

# GitVerse (Russian)
read -p "Enter GitVerse username (or press Enter to skip): " GITVERSE_USERNAME
if [ -n "$GITVERSE_USERNAME" ]; then
    add_remote "gitverse" "https://gitverse.ru/$GITVERSE_USERNAME/$PROJECT_NAME.git"
fi

# GitFlic (Russian)
read -p "Enter GitFlic username (or press Enter to skip): " GITFLIC_USERNAME
if [ -n "$GITFLIC_USERNAME" ]; then
    add_remote "gitflic" "https://gitflic.ru/project/$GITFLIC_USERNAME/$PROJECT_NAME.git"
fi

# SourceCraft (Russian)
read -p "Enter SourceCraft username (or press Enter to skip): " SOURCECRAFT_USERNAME
if [ -n "$SOURCECRAFT_USERNAME" ]; then
    add_remote "sourcecraft" "https://sourcecraft.ru/$SOURCECRAFT_USERNAME/$PROJECT_NAME.git"
fi

# Self-hosted
read -p "Enter self-hosted Git URL (or press Enter to skip): " SELFHOSTED_URL
if [ -n "$SELFHOSTED_URL" ]; then
    add_remote "selfhosted" "$SELFHOSTED_URL"
fi

echo -e "\n${GREEN}All remotes configured!${NC}"
echo -e "${BLUE}List of configured remotes:${NC}"
git remote -v

echo -e "\n${YELLOW}To push to all remotes, use:${NC}"
echo -e "${BLUE}  git push --all --all${NC}"
echo -e "\n${YELLOW}Or push to specific remote:${NC}"
echo -e "${BLUE}  git push github main${NC}"
echo -e "${BLUE}  git push gitlab main${NC}"
echo -e "${BLUE}  git push gitverse main${NC}"
