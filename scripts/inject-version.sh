#!/usr/bin/env bash
set -euo pipefail

VERSION="$1"

# Stamp the release into every module .tf file that declares upwind_version. Matching the assignment
# rather than a placeholder keeps this idempotent: after the first release the value is "TF-x.y.z".
while IFS= read -r file; do
  tmp="$(mktemp)"
  sed -E "s/(upwind_version[[:space:]]*=[[:space:]]*)\"[^\"]*\"/\1\"TF-${VERSION}\"/" "$file" > "$tmp"
  mv "$tmp" "$file"
done < <(grep -rl --include='*.tf' --exclude-dir='.terraform' 'upwind_version[[:space:]]*=[[:space:]]*"' modules)
