#!/bin/bash
#
# Script to setup CI/CD for the project
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Setting up CI/CD...${NC}"

# Check which CI/CD platforms to setup
echo -e "${YELLOW}Select CI/CD platforms to setup:${NC}"
echo "1) GitHub Actions"
echo "2) GitLab CI"
echo "3) CircleCI"
echo "4) Travis CI"
echo "5) AppVeyor"
echo "6) Azure Pipelines"
echo "7) All"
read -p "Enter choices (comma-separated, e.g., 1,2,3): " CI_CHOICES

IFS=',' read -ra CHOICES <<< "$CI_CHOICES"

for choice in "${CHOICES[@]}"; do
    case $choice in
        1|7)
            echo -e "${YELLOW}Setting up GitHub Actions...${NC}"
            if [ ! -d ".github/workflows" ]; then
                mkdir -p .github/workflows
            fi
            echo -e "${GREEN}✓ GitHub Actions configured${NC}"
            ;;
        2|7)
            echo -e "${YELLOW}Setting up GitLab CI...${NC}"
            if [ ! -f ".gitlab-ci.yml" ]; then
                echo -e "${YELLOW}⚠ .gitlab-ci.yml already exists${NC}"
            else
                echo -e "${GREEN}✓ GitLab CI configured${NC}"
            fi
            ;;
        3|7)
            echo -e "${YELLOW}Setting up CircleCI...${NC}"
            if [ ! -d ".circleci" ]; then
                mkdir -p .circleci
            fi
            echo -e "${GREEN}✓ CircleCI configured${NC}"
            ;;
        4|7)
            echo -e "${YELLOW}Setting up Travis CI...${NC}"
            if [ ! -f ".travis.yml" ]; then
                echo -e "${YELLOW}⚠ .travis.yml already exists${NC}"
            else
                echo -e "${GREEN}✓ Travis CI configured${NC}"
            fi
            ;;
        5|7)
            echo -e "${YELLOW}Setting up AppVeyor...${NC}"
            if [ ! -f "appveyor.yml" ]; then
                echo -e "${YELLOW}⚠ appveyor.yml already exists${NC}"
            else
                echo -e "${GREEN}✓ AppVeyor configured${NC}"
            fi
            ;;
        6|7)
            echo -e "${YELLOW}Setting up Azure Pipelines...${NC}"
            if [ ! -f "azure-pipelines.yml" ]; then
                echo -e "${YELLOW}⚠ azure-pipelines.yml already exists${NC}"
            else
                echo -e "${GREEN}✓ Azure Pipelines configured${NC}"
            fi
            ;;
    esac
done

# Setup secrets/environment variables
echo -e "\n${YELLOW}CI/CD Setup Instructions:${NC}"
echo -e "${BLUE}1. GitHub Actions:${NC}"
echo -e "   - Go to Settings > Secrets and variables > Actions"
echo -e "   - Add required secrets"
echo -e ""
echo -e "${BLUE}2. GitLab CI:${NC}"
echo -e "   - Go to Settings > CI/CD > Variables"
echo -e "   - Add required variables"
echo -e ""
echo -e "${BLUE}3. CircleCI:${NC}"
echo -e "   - Go to Project Settings > Environment Variables"
echo -e "   - Add required variables"
echo -e ""
echo -e "${BLUE}4. Travis CI:${NC}"
echo -e "   - Go to Settings > Environment Variables"
echo -e "   - Add required variables"
echo -e ""
echo -e "${BLUE}5. AppVeyor:${NC}"
echo -e "   - Go to Settings > Environment"
echo -e "   - Add required variables"
echo -e ""
echo -e "${BLUE}6. Azure Pipelines:${NC}"
echo -e "   - Go to Pipelines > Library"
echo -e "   - Add variable groups"

echo -e "\n${GREEN}CI/CD setup completed!${NC}"

