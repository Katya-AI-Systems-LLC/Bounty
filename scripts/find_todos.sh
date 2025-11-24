#!/bin/bash
#
# Script to find TODO, FIXME, HACK, XXX comments in code
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Searching for TODO, FIXME, HACK, XXX comments...${NC}"

# Search patterns
PATTERNS=("TODO" "FIXME" "HACK" "XXX" "NOTE" "BUG")

TOTAL=0

for pattern in "${PATTERNS[@]}"; do
    echo -e "\n${YELLOW}Searching for $pattern:${NC}"

    # Search in Dart files
    if [ -d "apps/bugbounty/lib" ]; then
        COUNT=$(grep -r -n --include="*.dart" "$pattern" apps/bugbounty/lib 2>/dev/null | wc -l || echo "0")
        if [ "$COUNT" -gt 0 ]; then
            echo -e "${BLUE}Found in Dart files:${NC}"
            grep -r -n --include="*.dart" "$pattern" apps/bugbounty/lib 2>/dev/null | head -20
            TOTAL=$((TOTAL + COUNT))
        fi
    fi

    # Search in JavaScript/TypeScript files
    if [ -f "package.json" ] || [ -d "src" ] || [ -d "lib" ]; then
        COUNT=$(grep -r -n --include="*.js" --include="*.ts" --include="*.jsx" --include="*.tsx" "$pattern" . 2>/dev/null | grep -v node_modules | grep -v ".dart_tool" | wc -l || echo "0")
        if [ "$COUNT" -gt 0 ]; then
            echo -e "${BLUE}Found in JS/TS files:${NC}"
            grep -r -n --include="*.js" --include="*.ts" --include="*.jsx" --include="*.tsx" "$pattern" . 2>/dev/null | grep -v node_modules | grep -v ".dart_tool" | head -20
            TOTAL=$((TOTAL + COUNT))
        fi
    fi

    # Search in Python files
    if [ -f "requirements.txt" ] || [ -f "pyproject.toml" ]; then
        COUNT=$(grep -r -n --include="*.py" "$pattern" . 2>/dev/null | grep -v "__pycache__" | wc -l || echo "0")
        if [ "$COUNT" -gt 0 ]; then
            echo -e "${BLUE}Found in Python files:${NC}"
            grep -r -n --include="*.py" "$pattern" . 2>/dev/null | grep -v "__pycache__" | head -20
            TOTAL=$((TOTAL + COUNT))
        fi
    fi

    # Search in all other files
    COUNT=$(grep -r -n "$pattern" . 2>/dev/null | grep -v node_modules | grep -v ".dart_tool" | grep -v ".git" | grep -v "build" | grep -v "__pycache__" | wc -l || echo "0")
    if [ "$COUNT" -gt 0 ]; then
        echo -e "${BLUE}Found in other files:${NC}"
        grep -r -n "$pattern" . 2>/dev/null | grep -v node_modules | grep -v ".dart_tool" | grep -v ".git" | grep -v "build" | grep -v "__pycache__" | head -20
        TOTAL=$((TOTAL + COUNT))
    fi
done

echo -e "\n${BLUE}Total comments found: $TOTAL${NC}"

if [ $TOTAL -eq 0 ]; then
    echo -e "${GREEN}✓ No TODO/FIXME/HACK/XXX comments found!${NC}"
    exit 0
else
    echo -e "${YELLOW}⚠ Found $TOTAL comments. Review and address them.${NC}"
    exit 0
fi

