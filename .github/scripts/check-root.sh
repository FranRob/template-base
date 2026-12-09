#!/usr/bin/env bash
# Checks the repository root against the CriticalDevs folder standard
# (vault: 05-Estandares-Tecnicos/Estructura-de-Carpetas.md, section 1).
# Only tracked files count: generated folders are fine locally as long as git ignores them.
set -euo pipefail

fail=0
tracked_root="$(git ls-files | cut -d/ -f1 | sort -u)"

has() { grep -qxF "$1" <<<"$tracked_root"; }

# 1. Required entries.
for entry in README.md CHANGELOG.md AGENTS.md .env.example docs .github; do
  if ! has "$entry"; then
    echo "MISSING: '$entry' is required at the root."
    fail=1
  fi
done

# 2. Markdown at the root: only the allowed files. Loose notes belong in docs/.
allowed_md="README.md CHANGELOG.md AGENTS.md CLAUDE.md PRODUCT.md DESIGN.md"
while IFS= read -r entry; do
  [[ "$entry" == *.md ]] || continue
  if [[ " $allowed_md " != *" $entry "* ]]; then
    echo "NOT ALLOWED: '$entry' is a loose note. Move it to docs/."
    fail=1
  fi
done <<<"$tracked_root"

# 3. Images and tool output never live at the root.
while IFS= read -r entry; do
  case "$entry" in
    *.png|*.jpg|*.jpeg|*.gif|*.webp)
      echo "NOT ALLOWED: image '$entry' at the root. Move it to docs/ or public/."
      fail=1 ;;
    coverage|.metrics|target|.playwright-mcp|playwright-report|test-results|*.tsbuildinfo)
      echo "NOT ALLOWED: '$entry' is tool output. Add it to .gitignore and untrack it (git rm -r --cached)."
      fail=1 ;;
  esac
done <<<"$tracked_root"

if [[ $fail -eq 0 ]]; then
  echo "Root structure OK."
fi
exit $fail
