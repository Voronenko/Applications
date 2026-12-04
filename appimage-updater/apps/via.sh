#!/usr/bin/env bash
APP_NAME="VIA"
FILE_PATTERN="via-*.AppImage"
REPO="the-via/releases"

# The installed file may carry a hash suffix (via-3.0.0-linux_<hash>.AppImage)
# while upstream assets are plain via-X.Y.Z-linux.AppImage -- accept both.
extract_version() {
    basename "$1" | sed -E 's/via-([0-9.]+)-linux(_[a-f0-9]+)?\.AppImage/\1/'
}

get_latest_version() {
    github_latest_with_asset "$REPO" "^via-[0-9.]+-linux\\.AppImage$" 3
}

get_download_url() {
    github_download_url "$REPO" "$1" "^via-[0-9.]+-linux\\.AppImage$"
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../lib/common.sh"
run_updater
