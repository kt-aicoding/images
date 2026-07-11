#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

git diff --check

for script in scripts/*.sh; do
  bash -n "$script"
done

if ! command -v xmllint >/dev/null 2>&1; then
  echo "error: xmllint is required to validate SVG assets" >&2
  exit 1
fi

found=0
while IFS= read -r -d '' svg; do
  xmllint --noout "$svg"
  found=1
done < <(find assets -type f -name '*.svg' -print0)

if [ "$found" -eq 0 ]; then
  echo "error: no SVG assets found under assets/" >&2
  exit 1
fi

if [ -n "$(git ls-files tmp)" ]; then
  echo "error: files under tmp/ must not be tracked" >&2
  exit 1
fi

echo "validation passed"
