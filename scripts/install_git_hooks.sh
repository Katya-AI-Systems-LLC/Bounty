#!/bin/bash
#
# Script to install Git hooks
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Installing Git hooks...${NC}"

# Check if .git directory exists
if [ ! -d ".git" ]; then
    echo -e "${RED}Error: Not a Git repository${NC}"
    exit 1
fi

# Create hooks directory if it doesn't exist
mkdir -p .git/hooks

# Make hooks executable
echo -e "${YELLOW}Making hooks executable...${NC}"
chmod +x .git/hooks/* 2>/dev/null || true

# List of hooks to install
HOOKS=(
    "pre-commit"
    "pre-push"
    "commit-msg"
    "post-merge"
    "post-checkout"
    "post-rewrite"
    "prepare-commit-msg"
    "update"
    "applypatch-msg"
    "pre-applypatch"
    "post-applypatch"
    "pre-rebase"
    "post-receive"
    "pre-receive"
    "update-server-info"
    "pre-auto-gc"
    "post-update"
    "push-to-checkout"
    "sendemail-validate"
    "fsmonitor-watchman"
    "p4-changelist"
    "p4-prepare-changelist"
    "p4-post-changelist"
    "p4-pre-submit"
    "post-index-change"
)

# Install hooks
for hook in "${HOOKS[@]}"; do
    if [ -f ".git/hooks/$hook" ]; then
        echo -e "${GREEN}✓ Hook '$hook' already installed${NC}"
    else
        echo -e "${YELLOW}Installing hook '$hook'...${NC}"
        # Create a symlink or copy the hook file
        if [ -f ".git/hooks/$hook.sample" ]; then
            cp ".git/hooks/$hook.sample" ".git/hooks/$hook"
            chmod +x ".git/hooks/$hook"
            echo -e "${GREEN}✓ Hook '$hook' installed${NC}"
        else
            echo -e "${YELLOW}⚠ Hook '$hook' template not found${NC}"
        fi
    fi
done

echo -e "\n${GREEN}Git hooks installation completed!${NC}"

