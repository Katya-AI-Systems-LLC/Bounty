#!/bin/bash
#
# Script to setup development environment
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Setting up development environment...${NC}"

# Check if Flutter is installed
if ! command -v flutter >/dev/null 2>&1; then
    echo -e "${RED}Error: Flutter is not installed${NC}"
    echo -e "${YELLOW}Please install Flutter from: https://flutter.dev/docs/get-started/install${NC}"
    exit 1
fi

# Run Flutter doctor
echo -e "${YELLOW}Running Flutter doctor...${NC}"
flutter doctor

# Install Flutter dependencies
if [ -f "apps/bugbounty/pubspec.yaml" ]; then
    echo -e "${YELLOW}Installing Flutter dependencies...${NC}"
    cd apps/bugbounty
    flutter pub get
    flutter pub upgrade
    cd ../..
fi

# Setup VS Code extensions if VS Code is installed
if command -v code >/dev/null 2>&1; then
    echo -e "${YELLOW}Installing VS Code extensions...${NC}"
    if [ -f ".vscode/extensions.json" ]; then
        # Extract extension IDs from extensions.json
        grep -o '"\([^"]*\)"' .vscode/extensions.json | sed 's/"//g' | while read -r ext; do
            code --install-extension "$ext" 2>/dev/null || true
        done
    fi
fi

# Setup Git hooks
echo -e "${YELLOW}Setting up Git hooks...${NC}"
./scripts/install_git_hooks.sh

# Setup Husky if package.json exists and husky is installed
if [ -f "package.json" ] && [ -d "node_modules/.bin/husky" ]; then
    echo -e "${YELLOW}Setting up Husky...${NC}"
    npx husky install
fi

# Create .env file if it doesn't exist
if [ ! -f ".env" ]; then
    echo -e "${YELLOW}Creating .env file...${NC}"
    cat > .env << EOF
# Environment variables
FLUTTER_ENV=development
API_BASE_URL=https://api.example.com
DEBUG=true
EOF
    echo -e "${GREEN}.env file created${NC}"
fi

echo -e "\n${GREEN}Development environment setup completed!${NC}"

