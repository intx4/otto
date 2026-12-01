#!/usr/bin/env bash
# Builds dist/otto-<version>.zip with only the files Chrome loads.
set -euo pipefail
cd "$(dirname "$0")/.."
version=$(node -p "require('./manifest.json').version")
out="dist/otto-$version.zip"
rm -rf dist && mkdir -p dist
zip -qrX "$out" manifest.json LICENSE PRIVACY.md src popup options styles fonts icons -x 'icons/source.png' -x '*.DS_Store'
echo "$out"
