#!/bin/bash
#
# Simple one-command push to GitHub
# Usage: ./simple_push.sh YOUR_NEW_TOKEN
#

if [ -z "$1" ]; then
    echo "❌ Error: No token provided"
    echo ""
    echo "Usage: ./simple_push.sh YOUR_NEW_TOKEN"
    echo ""
    echo "1. First create repository: https://github.com/new"
    echo "   Name: usp-zephyr-training"
    echo ""
    echo "2. Create NEW token: https://github.com/settings/tokens/new"
    echo "   Scope: repo"
    echo ""
    echo "3. Run: ./simple_push.sh YOUR_NEW_TOKEN"
    exit 1
fi

TOKEN="$1"
GITHUB_USER="dromarabdelmalek-beep"
REPO_NAME="usp-zephyr-training"

echo "🚀 Pushing USP Training Package to GitHub..."
echo ""

# Add remote
git remote remove github 2>/dev/null || true
git remote add github "https://${TOKEN}@github.com/${GITHUB_USER}/${REPO_NAME}.git"

# Create main branch
git checkout -b main 2>/dev/null || git checkout main

# Push
echo "Pushing all commits..."
if git push -u github main; then
    echo ""
    echo "✅ SUCCESS!"
    echo ""
    echo "Your training package is now live at:"
    echo "https://github.com/${GITHUB_USER}/${REPO_NAME}"
    echo ""
    echo "Package includes:"
    echo "  ✓ 6 Course Presentations"
    echo "  ✓ 23 Lab Documents"
    echo "  ✓ Complete Solutions"
    echo "  ✓ All Documentation"
    echo ""
else
    echo ""
    echo "❌ Push failed"
    echo "Make sure you created the repository first:"
    echo "https://github.com/new"
    exit 1
fi

# Clean up token from git config
git remote remove github
git remote add github "https://github.com/${GITHUB_USER}/${REPO_NAME}.git"

echo "✓ Token cleaned from git config"
echo ""
echo "Done!"
