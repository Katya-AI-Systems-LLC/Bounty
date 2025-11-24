#!/bin/bash
#
# Script to check file permissions
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Checking file permissions...${NC}"

ERRORS=0

# Check script permissions
echo -e "${YELLOW}Checking script permissions...${NC}"
SCRIPTS=$(find scripts -name "*.sh" -type f 2>/dev/null)

for script in $SCRIPTS; do
    if [ ! -x "$script" ]; then
        echo -e "${YELLOW}⚠ $script is not executable${NC}"
        read -p "Make it executable? (y/n): " MAKE_EXEC
        if [ "$MAKE_EXEC" = "y" ] || [ "$MAKE_EXEC" = "Y" ]; then
            chmod +x "$script"
            echo -e "${GREEN}✓ Made $script executable${NC}"
        else
            ERRORS=$((ERRORS + 1))
        fi
    else
        echo -e "${GREEN}✓ $script is executable${NC}"
    fi
done

# Check Git hooks permissions
echo -e "\n${YELLOW}Checking Git hooks permissions...${NC}"
HOOKS=$(find .git/hooks -type f -name "*" ! -name "*.sample" 2>/dev/null)

for hook in $HOOKS; do
    if [ ! -x "$hook" ]; then
        echo -e "${YELLOW}⚠ $hook is not executable${NC}"
        read -p "Make it executable? (y/n): " MAKE_EXEC
        if [ "$MAKE_EXEC" = "y" ] || [ "$MAKE_EXEC" = "Y" ]; then
            chmod +x "$hook"
            echo -e "${GREEN}✓ Made $hook executable${NC}"
        else
            ERRORS=$((ERRORS + 1))
        fi
    else
        echo -e "${GREEN}✓ $hook is executable${NC}"
    fi
done

# Summary
if [ $ERRORS -eq 0 ]; then
    echo -e "\n${GREEN}✓ All permissions are correct!${NC}"
    exit 0
else
    echo -e "\n${YELLOW}⚠ Found $ERRORS permission issues${NC}"
    exit 0
fi

