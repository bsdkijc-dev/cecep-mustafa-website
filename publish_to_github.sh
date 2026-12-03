#!/usr/bin/env bash
set -euo pipefail

# Automated, non-destructive GitHub + GitHub Pages publisher for Linux (Crostini / Debian / Ubuntu)
REPO_OWNER="bsdkijc-dev"
REPO_NAME="cecep-mustafa-website"

# 1. Ensure git and gh are installed
if ! command -v git >/dev/null 2>&1 || ! command -v gh >/dev/null 2>&1; then
  echo "Installing git and GitHub CLI (gh)..."
  sudo apt-get update -qq && sudo apt-get install -y git gh
fi

# 2. Ensure GitHub CLI is authenticated
if ! gh auth status >/dev/null 2>&1; then
  echo "Please authenticate GitHub CLI for account ${REPO_OWNER}:"
  gh auth login -h github.com -p https -w
fi

# 3. Initialize and commit locally if not already committed
if [ ! -d .git ]; then
  git init -b main
fi
git add -A
if ! git diff --cached --quiet; then
  git commit -m "feat: initial Jekyll academic website for Cecep Mustafa, Ph.D."
fi

# 4. Create repo or push to non-destructive branch
if gh repo view "${REPO_OWNER}/${REPO_NAME}" >/dev/null 2>&1; then
  echo "Repository ${REPO_OWNER}/${REPO_NAME} already exists; pushing to feat/academic-site..."
  git checkout -B feat/academic-site
  git remote add origin "https://github.com/${REPO_OWNER}/${REPO_NAME}.git" 2>/dev/null || true
  git push -u origin feat/academic-site
else
  gh repo create "${REPO_OWNER}/${REPO_NAME}" --public \
    --description "Academic and professional website for Cecep Mustafa, Ph.D. (Judicial Policy Analyst & Legal Researcher)" \
    --source=. --remote=origin --push
fi

# 5. Enable GitHub Pages (GitHub Actions workflow mode)
echo "Enabling GitHub Pages via GitHub Actions..."
gh api -X POST "repos/${REPO_OWNER}/${REPO_NAME}/pages" -f build_type="workflow" 2>/dev/null \
  || gh api -X PUT "repos/${REPO_OWNER}/${REPO_NAME}/pages" -f build_type="workflow" 2>/dev/null \
  || echo "Note: If Pages is already enabled or requires manual toggle, check Settings -> Pages."

# 6. Trigger workflow if needed and show URL
gh workflow run pages.yml -R "${REPO_OWNER}/${REPO_NAME}" 2>/dev/null || true
echo ""
echo "Done! Repository: https://github.com/${REPO_OWNER}/${REPO_NAME}"
echo "Published URL (once workflow finishes ~1 min): https://${REPO_OWNER}.github.io/${REPO_NAME}/"
