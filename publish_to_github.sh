#!/usr/bin/env bash
set -euo pipefail

# Non-destructive publish script for bsdkijc-dev/cecep-mustafa-website
# Run from an authenticated workstation with `gh` and `git` configured.

REPO_OWNER="bsdkijc-dev"
REPO_NAME="cecep-mustafa-website"

if ! command -v gh >/dev/null 2>&1; then
  echo "Error: GitHub CLI (gh) is required." >&2
  exit 1
fi

git init -b main
git add -A
git commit -m "feat: initial Jekyll academic website for Cecep Mustafa, Ph.D."

if gh repo view "${REPO_OWNER}/${REPO_NAME}" >/dev/null 2>&1; then
  echo "Repository ${REPO_OWNER}/${REPO_NAME} already exists; pushing to branch feat/academic-site..."
  git checkout -b feat/academic-site
  git remote add origin "https://github.com/${REPO_OWNER}/${REPO_NAME}.git" 2>/dev/null || true
  git push -u origin feat/academic-site
else
  gh repo create "${REPO_OWNER}/${REPO_NAME}" --public \
    --description "Academic and professional website for Cecep Mustafa, Ph.D. (Judicial Policy Analyst & Legal Researcher)" \
    --source=. --remote=origin --push
fi

echo "Next: Enable GitHub Pages (Source: GitHub Actions) in Repository Settings -> Pages."
