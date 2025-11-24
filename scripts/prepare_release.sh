#!/bin/bash
#
# Script to prepare a new release
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Preparing release...${NC}"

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

# Get release type
echo -e "${YELLOW}Select release type:${NC}"
echo "1) Major (x.0.0)"
echo "2) Minor (0.x.0)"
echo "3) Patch (0.0.x)"
read -p "Enter choice (1-3, default: 3): " RELEASE_TYPE
RELEASE_TYPE=${RELEASE_TYPE:-3}

# Update version
echo -e "${YELLOW}Updating version...${NC}"
./scripts/update_version.sh <<< "$NEW_VERSION"

# Run tests
echo -e "${YELLOW}Running tests...${NC}"
./scripts/run_all_tests.sh

# Check code quality
echo -e "${YELLOW}Checking code quality...${NC}"
./scripts/check_code_quality.sh

# Check security
echo -e "${YELLOW}Checking security...${NC}"
./scripts/check_security.sh

# Generate changelog
echo -e "${YELLOW}Generating changelog...${NC}"
./scripts/generate_changelog.sh <<< "$NEW_VERSION"

# Build for all platforms
read -p "Build for all platforms? (y/n): " BUILD_ALL
if [ "$BUILD_ALL" = "y" ] || [ "$BUILD_ALL" = "Y" ]; then
    echo -e "${YELLOW}Building for all platforms...${NC}"
    ./scripts/build_all_platforms.sh
fi

# Create git tag
read -p "Create git tag? (y/n): " CREATE_TAG
if [ "$CREATE_TAG" = "y" ] || [ "$CREATE_TAG" = "Y" ]; then
    echo -e "${YELLOW}Creating git tag...${NC}"
    git tag -a "v$NEW_VERSION" -m "Release v$NEW_VERSION"
fi

echo -e "\n${GREEN}Release preparation completed!${NC}"
echo -e "${BLUE}Next steps:${NC}"
echo -e "  1. Review changes"
echo -e "  2. Commit changes: git add . && git commit -m 'chore: release v$NEW_VERSION'"
if [ "$CREATE_TAG" = "y" ] || [ "$CREATE_TAG" = "Y" ]; then
    echo -e "  3. Push tag: git push origin v$NEW_VERSION"
fi
echo -e "  4. Push changes: git push"

