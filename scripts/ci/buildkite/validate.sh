#!/usr/bin/env bash
set -euo pipefail

echo "Validating repository structure for GitHub Pages..."

if [ ! -f "CNAME" ]; then
  echo "ERROR: CNAME file is missing."
  exit 1
fi

if [ ! -f "README.md" ]; then
  echo "ERROR: README.md is missing."
  exit 1
fi

CNAME_VALUE="$(tr -d '[:space:]' < CNAME)"
if [ -z "$CNAME_VALUE" ]; then
  echo "ERROR: CNAME file is empty."
  exit 1
fi

if ! [[ "$CNAME_VALUE" =~ ^[A-Za-z0-9.-]+$ ]]; then
  echo "ERROR: CNAME contains invalid characters: $CNAME_VALUE"
  exit 1
fi

echo "CNAME: $CNAME_VALUE"
echo "Validation passed."
