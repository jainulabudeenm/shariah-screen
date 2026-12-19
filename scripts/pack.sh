#!/usr/bin/env bash
# Rebuild the .skill bundles from the skills/ folders.
# The folders are the source of truth, and npx installs the folders. The .skill zips are for upload to claude.ai.
# Run this after editing anything under skills/.
set -euo pipefail

cd "$(dirname "$0")/.."

for name in shariah-screen; do
  rm -f "skills/$name.skill"
  (cd skills && zip -qrD "$name.skill" "$name" -x '.*' -x '*/.*')
  echo "packed skills/$name.skill"
  unzip -Z1 "skills/$name.skill" | sed 's/^/  /'
done
