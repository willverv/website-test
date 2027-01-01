#!/usr/bin/env bash
# ------------------------------------------------------------------
# Script:  deploy.sh (ή migrate.sh)
# Purpose: Build και/ή μεταφορά του site oc.phys.uoa.gr στο GitHub
# Usage:   ./deploy.sh
# ------------------------------------------------------------------
set -euo pipefail
#

rm -rf .git
git init
git add .
git commit -m "Clean Hugo site commit"
git branch -M main
git remote add origin https://github.com/willverv/website-test.git
git pull origin main --allow-unrelated-histories --no-edit
git push -u origin main

