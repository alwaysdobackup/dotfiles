#!/usr/bin/env bash

set -euo pipefail

declare -a packages=(
  "org.mozilla.firefox"
  "org.telegram.desktop"
  "com.spotify.Client"
)

flatpak install flathub "${packages[@]}" -y
