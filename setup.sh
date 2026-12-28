#!/usr/bin/env bash
# Publishes this folder as a GitHub Pages site. Run from inside the folder.
# Needs: git and the GitHub CLI (gh), signed in with: gh auth login
set -euo pipefail
REPO="${1:-whiskerlog-legal}"
OWNER="$(gh api user --jq .login)"
git init -q -b main
git add .
git commit -q -m "Add legal and support pages"
gh repo create "$REPO" --public --source=. --remote=origin --push
gh api -X POST "repos/$OWNER/$REPO/pages" -f "source[branch]=main" -f "source[path]=/" >/dev/null
echo "Pages is building. Your URLs (live in 1-3 minutes):"
for p in legal support; do echo "  https://$OWNER.github.io/$REPO/$p/"; done
