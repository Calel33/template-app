#!/bin/bash

# VCS CLI Tools Verification Script
# Ensures GitHub CLI and Git are properly installed and authenticated

set -e

echo "=== VCS CLI Tools Verification ==="
echo ""

# Check GitHub CLI
if ! command -v gh &> /dev/null; then
  echo "✗ GitHub CLI (gh) not found"
  exit 1
fi
echo "✓ GitHub CLI: $(gh --version)"

# Check Git
if ! command -v git &> /dev/null; then
  echo "✗ Git not found"
  exit 1
fi
echo "✓ Git: $(git --version)"

# Check GitHub CLI authentication
echo ""
echo "Verifying GitHub CLI authentication..."
if ! gh auth status &> /dev/null; then
  echo "✗ GitHub CLI not authenticated"
  echo "  Run: gh auth login"
  exit 1
fi
echo "✓ GitHub CLI authenticated"

# Verify API access
echo ""
echo "Verifying GitHub API access..."
if ! API_USER=$(gh api user -q '.login' 2>/dev/null); then
  echo "✗ GitHub API not accessible"
  exit 1
fi
echo "✓ GitHub API accessible (user: $API_USER)"

# Check Git configuration
echo ""
echo "Verifying Git configuration..."
GIT_USER=$(git config --global user.name 2>/dev/null || echo "")
GIT_EMAIL=$(git config --global user.email 2>/dev/null || echo "")

if [ -z "$GIT_USER" ] || [ -z "$GIT_EMAIL" ]; then
  echo "✗ Git user configuration incomplete"
  echo "  Run: git config --global user.name 'Your Name'"
  echo "  Run: git config --global user.email 'your.email@example.com'"
  exit 1
fi
echo "✓ Git user: $GIT_USER <$GIT_EMAIL>"

# Verify repository accessibility
echo ""
echo "Verifying repository accessibility..."
if ! REPO=$(gh repo view --json nameWithOwner -q '.nameWithOwner' 2>/dev/null); then
  echo "✗ Repository not accessible"
  exit 1
fi
echo "✓ Repository accessible: $REPO"

echo ""
echo "=== All VCS CLI Tools Verified Successfully ==="
exit 0
