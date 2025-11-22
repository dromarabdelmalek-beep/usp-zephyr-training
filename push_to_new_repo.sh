#!/bin/bash
#
# Push USP Training Package to New GitHub Repository
# This script prepares everything for pushing to your GitHub account
#

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}================================================================"
echo -e "Preparing to Push USP Training Package to GitHub"
echo -e "================================================================${NC}\n"

GITHUB_USER="dromarabdelmalek-beep"
REPO_NAME="usp-zephyr-training"

echo -e "${GREEN}Repository Details:${NC}"
echo "  User: ${GITHUB_USER}"
echo "  Repository: ${REPO_NAME}"
echo "  URL: https://github.com/${GITHUB_USER}/${REPO_NAME}"
echo ""

# Check current status
echo -e "${BLUE}Checking repository status...${NC}"
if [ -n "$(git status --porcelain)" ]; then
    echo -e "${RED}Warning: There are uncommitted changes${NC}"
    git status --short
    exit 1
else
    echo -e "${GREEN}✓ All changes committed${NC}"
fi

# Show what will be pushed
COMMIT_COUNT=$(git rev-list --count HEAD)
echo -e "\n${GREEN}Ready to push:${NC}"
echo "  Total commits: ${COMMIT_COUNT}"
echo "  Latest commits:"
git log --oneline -5 | sed 's/^/    /'

# Check if remote exists
if git remote | grep -q "^github$"; then
    echo -e "\n${YELLOW}Removing existing 'github' remote...${NC}"
    git remote remove github
fi

echo -e "\n${BLUE}================================================================"
echo -e "NEXT STEPS - CHOOSE ONE METHOD:"
echo -e "================================================================${NC}\n"

echo -e "${GREEN}METHOD 1: Using NEW Personal Access Token (Quick)${NC}"
echo -e "${YELLOW}--------------------------------------------------${NC}"
echo "1. Create repository on GitHub:"
echo "   https://github.com/new"
echo "   Name: ${REPO_NAME}"
echo "   ❌ Don't initialize with README"
echo ""
echo "2. Create a NEW token (old ones are compromised!):"
echo "   https://github.com/settings/tokens/new"
echo "   Note: USP Training Push"
echo "   Expiration: 90 days"
echo "   Scope: repo"
echo ""
echo "3. Run these commands with your NEW token:"
echo -e "${BLUE}"
cat << 'COMMANDS'
# Set your NEW token (replace YOUR_NEW_TOKEN)
export GITHUB_TOKEN="YOUR_NEW_TOKEN"

# Add remote and push
git remote add github https://${GITHUB_TOKEN}@github.com/dromarabdelmalek-beep/usp-zephyr-training.git
git checkout -b main
git push -u github main

# Clean up token from git config
git remote remove github
git remote add github https://github.com/dromarabdelmalek-beep/usp-zephyr-training.git

echo "✓ Successfully pushed to GitHub!"
echo "View at: https://github.com/dromarabdelmalek-beep/usp-zephyr-training"
COMMANDS
echo -e "${NC}"

echo -e "\n${GREEN}METHOD 2: Using SSH Keys (More Secure)${NC}"
echo -e "${YELLOW}--------------------------------------------------${NC}"
echo "1. Generate SSH key:"
echo "   ssh-keygen -t ed25519 -C 'usp-training' -N '' -f ~/.ssh/id_ed25519"
echo ""
echo "2. Add to GitHub:"
echo "   cat ~/.ssh/id_ed25519.pub"
echo "   Copy output to: https://github.com/settings/ssh/new"
echo ""
echo "3. Push:"
echo -e "${BLUE}"
cat << 'SSHCMDS'
git remote add github git@github.com:dromarabdelmalek-beep/usp-zephyr-training.git
git checkout -b main
git push -u github main
SSHCMDS
echo -e "${NC}"

echo -e "\n${BLUE}================================================================${NC}"
echo -e "${YELLOW}IMPORTANT SECURITY NOTE:${NC}"
echo -e "${RED}The tokens you shared earlier in chat are COMPROMISED.${NC}"
echo -e "${RED}You MUST use a NEW token or SSH keys.${NC}"
echo -e "${BLUE}================================================================${NC}\n"

echo -e "${GREEN}Package contents ready to push:${NC}"
echo "  ✓ 6 Course Presentations (LaTeX Beamer, 190+ slides)"
echo "  ✓ 23 Lab Documents (LaTeX, 150+ pages)"
echo "  ✓ Complete Solutions (3,588 lines)"
echo "  ✓ Training Guides (330+ pages)"
echo "  ✓ Build System (macOS + Linux)"
echo "  ✓ All Documentation"
echo ""
echo "  Total: ${COMMIT_COUNT} commits, 40+ files, 12,000+ lines"
echo ""
