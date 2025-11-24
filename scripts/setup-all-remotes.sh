#!/bin/bash
# Setup all Git remotes

set -e

echo "Setting up all Git remotes..."

# International platforms
echo "Adding GitHub..."
git remote add github https://github.com/username/bugbounty-hunter.git 2>/dev/null || echo "GitHub already exists"

echo "Adding GitLab..."
git remote add gitlab https://gitlab.com/username/bugbounty-hunter.git 2>/dev/null || echo "GitLab already exists"

echo "Adding Bitbucket..."
git remote add bitbucket https://bitbucket.org/username/bugbounty-hunter.git 2>/dev/null || echo "Bitbucket already exists"

# Russian platforms
echo "Adding SourceCraft..."
git remote add sourcecraft https://sourcecraft.ru/username/bugbounty-hunter.git 2>/dev/null || echo "SourceCraft already exists"

echo "Adding GitFlic..."
git remote add gitflic https://gitflic.ru/username/bugbounty-hunter.git 2>/dev/null || echo "GitFlic already exists"

echo "Adding GitVerse..."
git remote add gitverse https://gitverse.ru/username/bugbounty-hunter.git 2>/dev/null || echo "GitVerse already exists"

# International (other countries)
echo "Adding Gitee..."
git remote add gitee https://gitee.com/username/bugbounty-hunter.git 2>/dev/null || echo "Gitee already exists"

echo "Adding Coding..."
git remote add coding https://coding.net/username/bugbounty-hunter.git 2>/dev/null || echo "Coding already exists"

echo "Adding Codeberg Canada..."
git remote add codeberg-ca https://codeberg.ca/username/bugbounty-hunter.git 2>/dev/null || echo "Codeberg Canada already exists"

echo "Adding GitLab Israel..."
git remote add gitlab-il https://gitlab.co.il/username/bugbounty-hunter.git 2>/dev/null || echo "GitLab Israel already exists"

echo "Adding GitLab UAE..."
git remote add gitlab-uae https://gitlab.ae/username/bugbounty-hunter.git 2>/dev/null || echo "GitLab UAE already exists"

echo "All remotes set up!"
echo ""
echo "Current remotes:"
git remote -v

