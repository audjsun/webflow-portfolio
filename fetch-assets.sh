#!/usr/bin/env bash
# One-time: copies images, fonts and the resume from the Webflow CDN into ./assets
# so the GitHub site doesn't depend on Webflow. Run from this folder:  bash fetch-assets.sh
set -euo pipefail
cd "$(dirname "$0")"
while read -r path url; do
  [ -z "$path" ] && continue
  mkdir -p "$(dirname "$path")"
  echo "↓ $path"
  curl -fsSL "$url" -o "$path"
done < assets-manifest.txt
echo "Done — all assets saved."
