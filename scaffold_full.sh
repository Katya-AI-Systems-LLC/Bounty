#!/usr/bin/env bash
# scaffold_full.sh - create repo structure and init git (safe, offline)
set -euo pipefail
ROOT_DIR="${PWD}/rechain-multi-platform"
mkdir -p "$ROOT_DIR"
echo "Initializing structure under $ROOT_DIR"
cp -r ./* "$ROOT_DIR" 2>/dev/null || true
cd "$ROOT_DIR"
if [ ! -d .git ]; then
  git init
  git add .
  git commit -m "scaffold: initial commit"
  echo "Git repository initialized and initial commit created."
else
  echo "Git repository already initialized."
fi
