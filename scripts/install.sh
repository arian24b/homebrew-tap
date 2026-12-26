#!/usr/bin/env bash
set -euo pipefail

tap="$(brew --repository)/Library/Taps/arian24b/homebrew-tap"
mkdir -p "$(dirname "$tap")"
# Test this checkout, never a fresh clone of the published tap.
test ! -e "$tap"
cp -R "$GITHUB_WORKSPACE" "$tap"
if brew command trust >/dev/null 2>&1; then brew trust arian24b/tap; fi
for name in "$@"; do
  if [[ "$name" == cornerblack ]]; then
    brew install --cask arian24b/tap/cornerblack
    codesign --verify --deep --strict /Applications/CornerBlack.app
    /Applications/CornerBlack.app/Contents/MacOS/CornerBlack --test
  else
    brew install "arian24b/tap/$name"
    brew test "arian24b/tap/$name"
  fi
done
