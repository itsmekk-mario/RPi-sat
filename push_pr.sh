#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/SE3C/RPi-sat.git"
BRANCH="add-cubesat-software-team-code"

cd "$(dirname "$0")"

git remote add origin "$REPO_URL" 2>/dev/null || git remote set-url origin "$REPO_URL"
git checkout "$BRANCH"
git push -u origin "$BRANCH"

cat <<EOF

Push complete.

Open this URL to create the PR:
https://github.com/SE3C/RPi-sat/compare/main...${BRANCH}?expand=1

Use PR_DESCRIPTION.md as the pull request body.
EOF
