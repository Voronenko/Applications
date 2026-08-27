#!/usr/bin/env bash
APP_NAME="Obsidian"
FILE_PATTERN="Obsidian-*.AppImage"
REPO="obsidianmd/obsidian-releases"

extract_version() {
    basename "$1" | sed -E 's/Obsidian-([0-9.]+)\.AppImage/\1/'
}

get_latest_version() {
    github_latest_with_asset "$REPO" "^Obsidian-[0-9.]+\\.AppImage$" 3
}

get_download_url() {
    github_download_url "$REPO" "$1" "^Obsidian-[0-9.]+\\.AppImage$"
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../lib/common.sh"
run_updater
