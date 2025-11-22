#!/bin/bash
#
# Secure GitHub Repository Setup Script
# This script helps you safely create a repository and push your training package
#

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}================================================================"
echo -e "USP Training Package - GitHub Repository Setup"
echo -e "================================================================${NC}\n"

# Repository details
GITHUB_USER="dromarabdelmalek-beep"
REPO_NAME="usp-zephyr-training"
REPO_URL="https://github.com/${GITHUB_USER}/${REPO_NAME}"
BRANCH_NAME="main"

echo -e "${GREEN}This script will help you:${NC}"
echo "  1. Create a new GitHub repository: ${REPO_NAME}"
echo "  2. Push your complete training package to GitHub"
echo "  3. Set up everything securely"
echo ""

# Check if repository already exists locally
if git remote | grep -q "github-new"; then
    echo -e "${YELLOW}Remote 'github-new' already exists${NC}"
    echo -e "${YELLOW}Removing old remote...${NC}"
    git remote remove github-new
fi

echo -e "\n${BLUE}Step 1: Repository Creation${NC}"
echo -e "${YELLOW}================================================================${NC}"
echo ""
echo "Please create the repository on GitHub:"
echo ""
echo -e "${GREEN}1. Open this URL in your browser:${NC}"
echo "   https://github.com/new"
echo ""
echo -e "${GREEN}2. Fill in these details:${NC}"
echo "   Repository name: ${REPO_NAME}"
echo "   Description: Professional USP LoRaWAN Training Package - 6 Courses, 23 Labs, Complete Solutions"
echo "   Visibility: Public (recommended) or Private"
echo "   ❌ DO NOT initialize with README (we have our own)"
echo ""
echo -e "${GREEN}3. Click 'Create repository'${NC}"
echo ""
read -p "Press Enter when you've created the repository on GitHub..."

echo -e "\n${BLUE}Step 2: Authentication Setup${NC}"
echo -e "${YELLOW}================================================================${NC}"
echo ""
echo "Choose your authentication method:"
echo ""
echo "  1) Personal Access Token (PAT)"
echo "  2) SSH Key (recommended for regular use)"
echo ""
read -p "Enter your choice (1 or 2): " auth_choice

if [ "$auth_choice" = "2" ]; then
    # SSH Key setup
    echo -e "\n${GREEN}Setting up SSH authentication...${NC}"

    if [ ! -f ~/.ssh/id_ed25519 ]; then
        echo -e "${YELLOW}Generating new SSH key...${NC}"
        ssh-keygen -t ed25519 -C "usp-training-${GITHUB_USER}" -f ~/.ssh/id_ed25519 -N ""
        echo -e "${GREEN}✓ SSH key generated${NC}"
    else
        echo -e "${GREEN}✓ SSH key already exists${NC}"
    fi

    echo ""
    echo -e "${YELLOW}Copy this public key and add it to GitHub:${NC}"
    echo -e "${BLUE}================================================================${NC}"
    cat ~/.ssh/id_ed25519.pub
    echo -e "${BLUE}================================================================${NC}"
    echo ""
    echo -e "${GREEN}To add this key to GitHub:${NC}"
    echo "  1. Go to: https://github.com/settings/ssh/new"
    echo "  2. Title: USP Training Development"
    echo "  3. Paste the key above"
    echo "  4. Click 'Add SSH key'"
    echo ""
    read -p "Press Enter after you've added the SSH key to GitHub..."

    # Test SSH connection
    echo -e "\n${YELLOW}Testing SSH connection...${NC}"
    if ssh -T git@github.com 2>&1 | grep -q "successfully authenticated"; then
        echo -e "${GREEN}✓ SSH authentication successful${NC}"
    else
        echo -e "${YELLOW}SSH test completed (authentication may still work)${NC}"
    fi

    # Use SSH URL
    REMOTE_URL="git@github.com:${GITHUB_USER}/${REPO_NAME}.git"

else
    # PAT setup
    echo -e "\n${GREEN}Setting up Personal Access Token authentication...${NC}"
    echo ""
    echo -e "${YELLOW}Please create a NEW token (keep it private!):${NC}"
    echo "  1. Go to: https://github.com/settings/tokens/new"
    echo "  2. Note: USP Training Repository"
    echo "  3. Expiration: 90 days"
    echo "  4. Select scope: 'repo' (full control)"
    echo "  5. Click 'Generate token'"
    echo "  6. COPY the token (shown only once)"
    echo ""
    read -sp "Paste your NEW token here (hidden): " github_token
    echo ""

    if [ -z "$github_token" ]; then
        echo -e "${RED}Error: No token provided${NC}"
        exit 1
    fi

    # Use HTTPS URL with token
    REMOTE_URL="https://${github_token}@github.com/${GITHUB_USER}/${REPO_NAME}.git"
fi

echo -e "\n${BLUE}Step 3: Configuring Git Remote${NC}"
echo -e "${YELLOW}================================================================${NC}"

# Add remote
git remote add github-new "${REMOTE_URL}"
echo -e "${GREEN}✓ Remote 'github-new' added${NC}"

# Show current branch
CURRENT_BRANCH=$(git branch --show-current)
echo -e "${BLUE}Current branch: ${CURRENT_BRANCH}${NC}"

echo -e "\n${BLUE}Step 4: Pushing to GitHub${NC}"
echo -e "${YELLOW}================================================================${NC}"

# Create main branch if needed
if [ "$CURRENT_BRANCH" != "main" ]; then
    echo -e "${YELLOW}Creating 'main' branch from current branch...${NC}"
    git checkout -b main 2>/dev/null || git checkout main
fi

# Push to GitHub
echo -e "${GREEN}Pushing to GitHub repository...${NC}"
echo ""

if git push -u github-new main; then
    echo ""
    echo -e "${GREEN}================================================================"
    echo -e "✓ SUCCESS! Repository created and pushed!"
    echo -e "================================================================${NC}"
    echo ""
    echo -e "${BLUE}Your training package is now available at:${NC}"
    echo -e "${GREEN}${REPO_URL}${NC}"
    echo ""
    echo -e "${BLUE}Package contents:${NC}"
    echo "  ✓ 6 Course Presentations (LaTeX Beamer)"
    echo "  ✓ 23 Lab Documents (LaTeX)"
    echo "  ✓ Complete Solutions (Lab_Solutions.md - 3,588 lines)"
    echo "  ✓ Training Guides (330+ pages)"
    echo "  ✓ Build System (macOS + Linux)"
    echo "  ✓ Complete Documentation"
    echo ""
    echo -e "${BLUE}Total: 40+ files, 12,000+ lines, production-ready${NC}"
    echo ""
    echo -e "${GREEN}Next steps:${NC}"
    echo "  1. Visit: ${REPO_URL}"
    echo "  2. Add a description and topics"
    echo "  3. Share with your team!"
    echo ""
else
    echo ""
    echo -e "${RED}Push failed. Common issues:${NC}"
    echo "  - Repository doesn't exist (create it first)"
    echo "  - Wrong token or expired token"
    echo "  - SSH key not added to GitHub"
    echo "  - Network connection issue"
    echo ""
    exit 1
fi

# Clean up sensitive data from git config if using PAT
if [ "$auth_choice" = "1" ]; then
    echo -e "${YELLOW}Cleaning up token from git config...${NC}"
    git remote remove github-new
    git remote add github-new "https://github.com/${GITHUB_USER}/${REPO_NAME}.git"
    echo -e "${GREEN}✓ Token removed from git config (use it again for future pushes)${NC}"
fi

echo -e "${BLUE}================================================================${NC}"
echo -e "${GREEN}Setup Complete!${NC}"
echo -e "${BLUE}================================================================${NC}"
