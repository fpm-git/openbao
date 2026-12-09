#!/usr/bin/env bash
set -euo pipefail

plugin_dir="${1:-plugins}"

if [ ! -d "$plugin_dir" ]; then
  echo "Plugin directory not found: $plugin_dir" >&2
  exit 1
fi

if [ ! -s "$plugin_dir/SHA256SUMS" ]; then
  echo "Missing plugin checksum manifest: $plugin_dir/SHA256SUMS" >&2
  exit 1
fi

(
  cd "$plugin_dir"
  sha256sum --check --strict SHA256SUMS
)

while IFS= read -r -d '' plugin; do
  if [ ! -x "$plugin" ]; then
    echo "Plugin is not executable: $plugin" >&2
    exit 1
  fi
done < <(find "$plugin_dir" -maxdepth 1 -type f ! -name SHA256SUMS -print0)

plugin_count="$(find "$plugin_dir" -maxdepth 1 -type f ! -name SHA256SUMS | wc -l)"
if [ "$plugin_count" -eq 0 ]; then
  echo "No plugin binaries found in $plugin_dir" >&2
  exit 1
fi

echo "Verified $plugin_count OpenBao plugin binaries"
