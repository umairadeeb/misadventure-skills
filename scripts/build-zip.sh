#!/usr/bin/env bash
# Builds dist/<skill>.zip for upload to claude.ai. Usage: build-zip.sh [skill-name]
# Includes only the public skill. Excludes any private voice/ folder and evals.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
name="${1:-misadventure-writer}"
skills="$(echo "$root"/plugins/*/skills/"$name")"
[ -d "$skills" ] || { echo "ERROR: no skill named $name" >&2; exit 1; }
out="$root/dist"

mkdir -p "$out"
rm -f "$out/$name.zip"

cd "$skills/.."
zip -r "$out/$name.zip" "$name" \
  -x "$name/voice/*" \
  -x "$name/evals/*" \
  -x "*.DS_Store"

echo "Built $out/$name.zip"
echo "Contents check (should list no voice/ files):"
unzip -l "$out/$name.zip" | grep -E "/voice/" && { echo "ERROR: private voice files in zip" >&2; exit 1; } || echo "OK: no voice/ files."
