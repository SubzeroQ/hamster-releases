#!/bin/bash
# Installs Hamster into /Applications from the latest release in this repo.
#
#   curl -fsSL https://raw.githubusercontent.com/SubzeroQ/hamster-releases/main/install.sh | bash
#
# What it does: checks the Mac, downloads Hamster.dmg, checks the app's signature, copies hamster.app
# to /Applications and opens it. Nothing else is changed. Your notes, tasks and clipboard history live
# in the app's own container, not in the app, so they stay when you reinstall.

set -euo pipefail

DMG_URL="https://github.com/SubzeroQ/hamster-releases/releases/latest/download/Hamster.dmg"
APP="/Applications/hamster.app"

say() { printf '🐹 %s\n' "$*"; }
fail() { printf '🐹 %s\n' "$*" >&2; exit 1; }

main() {
  [[ $(uname -s) == Darwin ]] || fail "Hamster runs on macOS only."
  [[ $(uname -m) == arm64 ]] || fail "Hamster needs a Mac with Apple silicon (M1 or later)."
  local version major
  version=$(sw_vers -productVersion)
  major=${version%%.*}
  (( major >= 15 )) || fail "Hamster needs macOS 15 or later; this Mac has $version."
  [[ -w /Applications ]] || fail "Can't write to /Applications. Sign in as an administrator and run this again."
  if pgrep -xq hamster; then
    fail "Hamster is running. Quit it first (paw in the menu bar → Quit Hamster) and run this again."
  fi

  local tmp
  tmp=$(mktemp -d)
  trap 'hdiutil detach -quiet "'"$tmp"'/mnt" 2>/dev/null || true; rm -rf "'"$tmp"'"' EXIT

  say "Downloading the latest Hamster…"
  curl -fL --progress-bar -o "$tmp/Hamster.dmg" "$DMG_URL"
  hdiutil attach -quiet -nobrowse -readonly -mountpoint "$tmp/mnt" "$tmp/Hamster.dmg"
  [[ -d "$tmp/mnt/hamster.app" ]] || fail "The download doesn't contain hamster.app. Nothing was installed."
  codesign --verify --deep --strict "$tmp/mnt/hamster.app" 2>/dev/null \
    || fail "The app's signature doesn't check out. Nothing was installed."

  say "Installing to /Applications…"
  rm -rf "$APP"
  ditto "$tmp/mnt/hamster.app" "$APP"

  open "$APP"
  say "Done! Hamster $(defaults read "$APP/Contents/Info.plist" CFBundleShortVersionString) is in the menu bar: look for the paw."
}

# Everything runs from here, so a half-downloaded script does nothing.
main "$@"
