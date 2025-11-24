#!/bin/bash
#
# Script to generate documentation
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Generating documentation...${NC}"

# Create docs directory if it doesn't exist
mkdir -p docs/generated

# Generate API documentation
if command -v dart >/dev/null 2>&1; then
    echo -e "${YELLOW}Generating Dart API documentation...${NC}"
    dart doc --output docs/generated/api || echo -e "${RED}Failed to generate API docs${NC}"
fi

# Generate code statistics
echo -e "${YELLOW}Generating code statistics...${NC}"
{
    echo "# Code Statistics"
    echo ""
    echo "Generated: $(date)"
    echo ""
    echo "## Lines of Code"
    echo ""
    echo "\`\`\`"
    find apps/bugbounty/lib -name "*.dart" | xargs wc -l | tail -1
    echo "\`\`\`"
    echo ""
    echo "## Files by Type"
    echo ""
    echo "\`\`\`"
    find apps/bugbounty/lib -type f | sed 's/.*\.//' | sort | uniq -c | sort -rn
    echo "\`\`\`"
} > docs/generated/statistics.md

echo -e "${GREEN}Documentation generated!${NC}"

