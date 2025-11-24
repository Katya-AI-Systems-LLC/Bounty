#!/bin/bash
#
# Script to update version across all files
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Updating version...${NC}"

# Get current version
CURRENT_VERSION=$(grep -E "^version:" apps/bugbounty/pubspec.yaml | sed 's/version: //' | tr -d ' ')

if [ -z "$CURRENT_VERSION" ]; then
    echo -e "${RED}Error: Could not find current version${NC}"
    exit 1
fi

echo -e "${YELLOW}Current version: $CURRENT_VERSION${NC}"

# Get new version
read -p "Enter new version (current: $CURRENT_VERSION): " NEW_VERSION

if [ -z "$NEW_VERSION" ]; then
    echo -e "${RED}Error: Version is required${NC}"
    exit 1
fi

# Update pubspec.yaml
if [ -f "apps/bugbounty/pubspec.yaml" ]; then
    echo -e "${YELLOW}Updating apps/bugbounty/pubspec.yaml...${NC}"
    sed -i.bak "s/^version: .*/version: $NEW_VERSION/" apps/bugbounty/pubspec.yaml
    rm -f apps/bugbounty/pubspec.yaml.bak
fi

# Update package.json if exists
if [ -f "package.json" ]; then
    echo -e "${YELLOW}Updating package.json...${NC}"
    sed -i.bak "s/\"version\": \".*\"/\"version\": \"$NEW_VERSION\"/" package.json
    rm -f package.json.bak
fi

# Update Cargo.toml if exists
if [ -f "Cargo.toml" ]; then
    echo -e "${YELLOW}Updating Cargo.toml...${NC}"
    sed -i.bak "s/^version = \".*\"/version = \"$NEW_VERSION\"/" Cargo.toml
    rm -f Cargo.toml.bak
fi

# Update go.mod if exists
if [ -f "go.mod" ]; then
    echo -e "${YELLOW}Updating go.mod...${NC}"
    sed -i.bak "s/^module .* v.*/module bugbounty-hunter v$NEW_VERSION/" go.mod
    rm -f go.mod.bak
fi

# Update pyproject.toml if exists
if [ -f "pyproject.toml" ]; then
    echo -e "${YELLOW}Updating pyproject.toml...${NC}"
    sed -i.bak "s/^version = \".*\"/version = \"$NEW_VERSION\"/" pyproject.toml
    rm -f pyproject.toml.bak
fi

# Update composer.json if exists
if [ -f "composer.json" ]; then
    echo -e "${YELLOW}Updating composer.json...${NC}"
    # Composer doesn't have version field by default, skip
fi

echo -e "${GREEN}Version updated to $NEW_VERSION!${NC}"

