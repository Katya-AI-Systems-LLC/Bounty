#!/bin/bash
# Push to all Git remotes

set -e

echo "Pushing to all Git remotes..."

# International platforms
echo "Pushing to GitHub..."
git push github main || echo "Failed to push to GitHub"

echo "Pushing to GitLab..."
git push gitlab main || echo "Failed to push to GitLab"

echo "Pushing to Bitbucket..."
git push bitbucket main || echo "Failed to push to Bitbucket"

# Russian platforms
echo "Pushing to SourceCraft..."
git push sourcecraft main || echo "Failed to push to SourceCraft"

echo "Pushing to GitFlic..."
git push gitflic main || echo "Failed to push to GitFlic"

echo "Pushing to GitVerse..."
git push gitverse main || echo "Failed to push to GitVerse"

# International (other countries)
echo "Pushing to Gitee..."
git push gitee main || echo "Failed to push to Gitee"

echo "Pushing to Coding..."
git push coding main || echo "Failed to push to Coding"

echo "Pushing to Codeberg Canada..."
git push codeberg-ca main || echo "Failed to push to Codeberg Canada"

echo "Pushing to GitLab Israel..."
git push gitlab-il main || echo "Failed to push to GitLab Israel"

echo "Pushing to GitLab UAE..."
git push gitlab-uae main || echo "Failed to push to GitLab UAE"

echo "All remotes pushed!"

