#!/bin/bash
#
# Script to check for security issues
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Checking for security issues...${NC}"

ERRORS=0
WARNINGS=0

# Check for hardcoded secrets
echo -e "${YELLOW}Checking for hardcoded secrets...${NC}"
SECRET_PATTERNS=("password" "secret" "api_key" "apikey" "access_token" "private_key" "PRIVATE_KEY")

for pattern in "${SECRET_PATTERNS[@]}"; do
    COUNT=$(grep -r -i --include="*.dart" --include="*.js" --include="*.ts" --include="*.py" "$pattern" . 2>/dev/null | grep -v node_modules | grep -v ".dart_tool" | grep -v ".git" | grep -v "test" | grep -v "example" | wc -l || echo "0")
    if [ "$COUNT" -gt 0 ]; then
        echo -e "${RED}⚠ Found potential hardcoded $pattern (count: $COUNT)${NC}"
        WARNINGS=$((WARNINGS + 1))
    fi
done

# Check for .env files in git
if git ls-files | grep -q "\.env$"; then
    echo -e "${RED}✗ .env file is tracked in git${NC}"
    echo -e "${YELLOW}  Consider adding .env to .gitignore${NC}"
    ERRORS=$((ERRORS + 1))
fi

# Check for API keys in code
if grep -r -i "api[_-]key\|apikey" . --include="*.dart" --include="*.js" --include="*.ts" 2>/dev/null | grep -v node_modules | grep -v ".dart_tool" | grep -v ".git" | grep -v "test" | grep -q .; then
    echo -e "${YELLOW}⚠ Potential API keys found in code${NC}"
    WARNINGS=$((WARNINGS + 1))
fi

# Check for SQL injection vulnerabilities
echo -e "${YELLOW}Checking for SQL injection vulnerabilities...${NC}"
if grep -r -i "execute.*\+.*\|query.*\+.*" . --include="*.dart" --include="*.js" --include="*.ts" --include="*.py" 2>/dev/null | grep -v node_modules | grep -v ".dart_tool" | grep -v ".git" | grep -v "test" | grep -q .; then
    echo -e "${YELLOW}⚠ Potential SQL injection vulnerabilities found${NC}"
    WARNINGS=$((WARNINGS + 1))
fi

# Check for XSS vulnerabilities
echo -e "${YELLOW}Checking for XSS vulnerabilities...${NC}"
if grep -r -i "innerHTML\|dangerouslySetInnerHTML" . --include="*.dart" --include="*.js" --include="*.ts" 2>/dev/null | grep -v node_modules | grep -v ".dart_tool" | grep -v ".git" | grep -v "test" | grep -q .; then
    echo -e "${YELLOW}⚠ Potential XSS vulnerabilities found${NC}"
    WARNINGS=$((WARNINGS + 1))
fi

# Check for debug statements in production code
echo -e "${YELLOW}Checking for debug statements...${NC}"
DEBUG_COUNT=$(grep -r "print(\|console.log\|debugger" . --include="*.dart" --include="*.js" --include="*.ts" 2>/dev/null | grep -v node_modules | grep -v ".dart_tool" | grep -v ".git" | grep -v "test" | wc -l || echo "0")
if [ "$DEBUG_COUNT" -gt 0 ]; then
    echo -e "${YELLOW}⚠ Found $DEBUG_COUNT debug statements${NC}"
    WARNINGS=$((WARNINGS + 1))
fi

# Summary
echo -e "\n${BLUE}Security Check Summary:${NC}"
if [ $WARNINGS -gt 0 ]; then
    echo -e "  ${YELLOW}⚠ Warnings: $WARNINGS${NC}"
fi
if [ $ERRORS -gt 0 ]; then
    echo -e "  ${RED}✗ Errors: $ERRORS${NC}"
    exit 1
fi

if [ $WARNINGS -eq 0 ] && [ $ERRORS -eq 0 ]; then
    echo -e "${GREEN}✓ No security issues found!${NC}"
    exit 0
else
    echo -e "${YELLOW}⚠ Security check completed with warnings${NC}"
    exit 0
fi

