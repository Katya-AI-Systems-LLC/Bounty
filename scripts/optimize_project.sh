#!/bin/bash
#
# Script to optimize project files
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Optimizing project...${NC}"

# Clean build artifacts
echo -e "${YELLOW}Cleaning build artifacts...${NC}"
./scripts/clean_all.sh

# Remove unused dependencies
echo -e "${YELLOW}Checking for unused dependencies...${NC}"

# Flutter
if [ -f "apps/bugbounty/pubspec.yaml" ]; then
    cd apps/bugbounty
    echo -e "${BLUE}Analyzing Flutter dependencies...${NC}"
    flutter pub get
    flutter pub outdated
    cd ../..
fi

# Node.js
if [ -f "package.json" ] && command -v npm >/dev/null 2>&1; then
    echo -e "${BLUE}Analyzing Node.js dependencies...${NC}"
    npm outdated || true
fi

# Optimize images (if imagemagick is available)
if command -v convert >/dev/null 2>&1; then
    echo -e "${YELLOW}Optimizing images...${NC}"
    find . -type f \( -name "*.png" -o -name "*.jpg" -o -name "*.jpeg" \) -exec convert {} -strip -quality 85 {} \; 2>/dev/null || echo -e "${YELLOW}⚠ Image optimization skipped${NC}"
fi

# Remove duplicate files
echo -e "${YELLOW}Checking for duplicate files...${NC}"
# This is a simple check - you might want to use fdupes or similar
find . -type f -name "*.dart" -exec md5sum {} \; 2>/dev/null | sort | uniq -d -w 32 | head -5 || echo -e "${GREEN}✓ No obvious duplicates found${NC}"

# Optimize Git repository
echo -e "${YELLOW}Optimizing Git repository...${NC}"
git gc --aggressive --prune=now || echo -e "${YELLOW}⚠ Git optimization skipped${NC}"

# Remove empty directories
echo -e "${YELLOW}Removing empty directories...${NC}"
find . -type d -empty -delete 2>/dev/null || true

echo -e "\n${GREEN}Project optimization completed!${NC}"

