#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
readonly DEPLOY_HOST="${UW_NETID:-kahuja}@attu.cs.washington.edu"
readonly DEPLOY_PATH="/cse/web/courses/cse447/27wi/"

JEKYLL_ENV=production bundle exec jekyll build
rsync -rltvO --exclude='.DS_Store' --exclude='deploy.sh' _site/ "${DEPLOY_HOST}:${DEPLOY_PATH}"

printf 'Published to https://courses.cs.washington.edu/courses/cse447/27wi/\n'
