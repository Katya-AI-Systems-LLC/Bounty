#!/bin/bash
#
# Script to backup the project
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Creating project backup...${NC}"

# Create backup directory
BACKUP_DIR="backups/$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

# Get project name
PROJECT_NAME=$(basename "$(pwd)")

# Create archive
ARCHIVE_NAME="${PROJECT_NAME}_backup_$(date +%Y%m%d_%H%M%S).tar.gz"

echo -e "${YELLOW}Creating archive: $ARCHIVE_NAME${NC}"

# Exclude unnecessary files
tar --exclude='.git' \
    --exclude='build' \
    --exclude='.dart_tool' \
    --exclude='coverage' \
    --exclude='node_modules' \
    --exclude='backups' \
    --exclude='*.log' \
    --exclude='.DS_Store' \
    --exclude='Thumbs.db' \
    -czf "$BACKUP_DIR/$ARCHIVE_NAME" .

echo -e "${GREEN}Backup created: $BACKUP_DIR/$ARCHIVE_NAME${NC}"

# Show backup size
BACKUP_SIZE=$(du -h "$BACKUP_DIR/$ARCHIVE_NAME" | cut -f1)
echo -e "${BLUE}Backup size: $BACKUP_SIZE${NC}"

